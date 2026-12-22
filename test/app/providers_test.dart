import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

import '../data/fakes.dart';
import '../data/seed.dart';

void main() {
  late VaaniDatabase db;
  late FakeDescriptor descriptor;
  late ProviderContainer container;
  late AccountRepository repo;
  late Directory downloads;
  late FakeFetcher fetcher;

  setUp(() async {
    fetcher = FakeFetcher();
    db = memoryDatabase();
    addTearDown(db.close);
    descriptor = FakeDescriptor(seed: (userId) => librarySeed(userId: userId));
    downloads = await Directory.systemTemp.createTemp('downloads');
    addTearDown(() => downloads.delete(recursive: true));
    container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        backendRegistryProvider.overrideWithValue(
          BackendRegistry([descriptor]),
        ),
        downloadsDirectoryProvider.overrideWithValue(downloads),
        fileFetcherProvider.overrideWithValue(fetcher),
        storedAppSettingsProvider.overrideWithValue(const model.AppSettings()),
      ],
    );
    repo = container.read(accountRepositoryProvider);
    // Keeps the stream provider listened to, as a screen would.
    container.listen(activeAccountProvider, (_, _) {});
  });

  Future<Account> signIn(String userId, {String? username}) {
    descriptor.userId = userId;
    return repo.signIn(
      BackendKind.memory,
      Uri.parse('memory://$userId'),
      username: username ?? userId,
      password: 'secret',
    );
  }

  Future<MediaBackend> backend() async {
    await pumpEventQueue();
    return container.read(backendProvider.future);
  }

  test('opening is retried only while the server may come back', () {
    expect(retryBackend(0, const NetworkException('offline')), isNotNull);
    expect(retryBackend(10, const NetworkException('offline')), isNull);
    expect(retryBackend(0, const NoActiveAccountException()), isNull);
    expect(retryBackend(0, const UnauthorizedException('expired')), isNull);
  });

  test('signed out, the backend says so', () async {
    await expectLater(backend(), throwsA(isA<NoActiveAccountException>()));
  });

  test('opens the backend of the active account', () async {
    await signIn('u1');

    final opened = await backend();

    expect(opened.auth.currentUser.id, 'u1');
    expect(descriptor.opened.single.url, Uri.parse('memory://u1'));
  });

  test('renewed tokens are stored without reopening the backend', () async {
    final account = await signIn('u1');
    final first = await backend();

    descriptor.lastOnCredentialsChanged!(
      const Credentials.tokens(accessToken: 'a2', refreshToken: 'r2'),
    );

    expect(await backend(), same(first));
    expect(descriptor.opened, hasLength(1));
    expect(
      await repo.credentials(account.id),
      const Credentials.tokens(accessToken: 'a2', refreshToken: 'r2'),
    );
  });

  test('signing in again reopens the backend with the new tokens', () async {
    await signIn('u1');
    final first = await backend();

    await signIn('u1', username: 'again');

    expect(await backend(), isNot(same(first)));
    expect(descriptor.backends.contains(first), true);
    expect((first as TrackedBackend).closed, true);
    expect(
      descriptor.opened.last.credentials,
      const Credentials.tokens(
        accessToken: 'access-again',
        refreshToken: 'refresh-again',
      ),
    );
  });

  test('importing credentials reopens the backend with them', () async {
    final account = await signIn('u1');
    await backend();

    await repo.importAccounts(
      AccountsBackup(
        accounts: [
          AccountBackup(
            account: account,
            credentials: const Credentials.apiKey('restored'),
          ),
        ],
        activeAccountId: account.id,
      ),
    );

    await backend();
    expect(
      descriptor.opened.last.credentials,
      const Credentials.apiKey('restored'),
    );
  });

  test('choosing another library keeps the backend open', () async {
    final account = await signIn('u1');
    final first = await backend();

    await repo.setActiveLibrary(account.id, const LibraryId('lib'));

    expect(await backend(), same(first));
    expect(descriptor.opened, hasLength(1));
    expect(
      container.read(activeAccountProvider).value?.activeLibraryId,
      const LibraryId('lib'),
    );
  });

  test('switching account closes the old backend and opens the new', () async {
    final one = await signIn('u1');
    await backend();
    final oldBackend = descriptor.backends.last;
    await signIn('u2');

    final second = await backend();

    expect(oldBackend.closed, true);
    expect(second.auth.currentUser.id, 'u2');

    await repo.setActive(one.id);
    expect((await backend()).auth.currentUser.id, 'u1');
  });

  group('repositories', () {
    Future<List<Object>> repositories() async => [
      await container.read(libraryRepositoryProvider.future),
      await container.read(itemRepositoryProvider.future),
      await container.read(homeRepositoryProvider.future),
      await container.read(progressRepositoryProvider.future),
      await container.read(downloadRepositoryProvider.future),
      await container.read(playbackRepositoryProvider.future),
    ];

    test('survive renewed tokens and a reopened backend', () async {
      await signIn('u1');
      await backend();
      final before = await repositories();

      descriptor.lastOnCredentialsChanged!(
        const Credentials.tokens(accessToken: 'a2', refreshToken: 'r2'),
      );
      container.invalidate(backendProvider);
      await backend();

      final after = await repositories();
      for (final (i, repository) in before.indexed) {
        expect(after[i], same(repository));
      }
      expect(descriptor.opened, hasLength(2));
    });

    test('are rebuilt for another account', () async {
      await signIn('u1');
      final before = await repositories();

      await signIn('u2');
      await pumpEventQueue();

      final after = await repositories();
      for (final (i, repository) in before.indexed) {
        expect(after[i], isNot(same(repository)));
      }
    });

    test('show cached data while the backend cannot be opened', () async {
      await signIn('u1');
      final libraries = await container.read(libraryRepositoryProvider.future);
      await libraries.refreshAll();

      descriptor.failOpen = const NetworkException('offline');
      container.invalidate(backendProvider);

      expect((await libraries.watchAll().first).map((l) => l.name), [
        'Books',
        'Podcasts',
      ]);
    });

    test('a backend for another account is never used', () async {
      await signIn('u1');
      final progress = await container.read(progressRepositoryProvider.future);
      await signIn('u2');
      await pumpEventQueue();

      await expectLater(
        progress.sync(),
        throwsA(isA<NoActiveAccountException>()),
      );
    });
  });

  group('background sync', () {
    test('once the backend opens, sends what was saved offline', () async {
      await signIn('u1');
      descriptor.failOpen = const NetworkException('offline');
      final progress = await container.read(progressRepositoryProvider.future);
      final change = progressAt(alpha, const Duration(minutes: 7), t0);
      await progress.save(change);
      container.listen(backgroundSyncProvider, (_, _) {});

      descriptor.failOpen = null;
      container.invalidate(backendProvider);
      final opened = await backend();
      await pumpEventQueue();

      expect(await opened.progress.get(alpha), change);
    });

    test('applies progress the server pushes', () async {
      await signIn('u1');
      container.listen(backgroundSyncProvider, (_, _) {});
      final opened = await backend();
      await pumpEventQueue();

      final remote = progressAt(alpha, const Duration(minutes: 30), t0);
      await opened.progress.update(remote);
      await pumpEventQueue();

      final progress = await container.read(progressRepositoryProvider.future);
      expect(await progress.get(alpha), remote);
    });
  });

  test('signing out closes the backend', () async {
    final account = await signIn('u1');
    await backend();
    final opened = descriptor.backends.last;

    await repo.remove(account.id);

    await expectLater(backend(), throwsA(isA<NoActiveAccountException>()));
    expect(opened.closed, true);
  });

  test('a chosen library is kept on the active account', () async {
    await signIn('u1');
    await pumpEventQueue();
    container.listen(activeLibraryProvider, (_, _) {});

    await container
        .read(activeLibraryProvider.notifier)
        .choose(const LibraryId('lib'));
    await pumpEventQueue();

    expect(container.read(activeLibraryProvider), const LibraryId('lib'));
    expect((await repo.active())?.activeLibraryId, const LibraryId('lib'));
  });

  group('signOut', () {
    Future<File> downloadedFile(AccountId account) async {
      final file = File(
        '${DownloadRepository.accountDirectory(downloads, account).path}/a/1.mp3',
      );
      await file.create(recursive: true);
      return file;
    }

    test('of the active account ends its session, deletes its downloads and '
        'switches to another account', () async {
      final other = await signIn('u1');
      final active = await signIn('u2');
      await backend();
      final opened = descriptor.backends.last;
      final file = await downloadedFile(active.id);
      final kept = await downloadedFile(other.id);

      await container.read(accountActionsProvider.notifier).signOut(active.id);
      await pumpEventQueue();

      expect(opened.loggedOut, true);
      expect(await file.exists(), false);
      expect(await kept.exists(), true);
      expect(await repo.watchAll().first, [other]);
      expect(container.read(activeAccountProvider).value?.id, other.id);
    });

    test('of another account offline forgets it and leaves the active one '
        'signed in', () async {
      final other = await signIn('u1');
      final active = await signIn('u2');
      await backend();
      final activeBackend = descriptor.backends.last;
      descriptor.failOpen = const NetworkException('offline');

      await container.read(accountActionsProvider.notifier).signOut(other.id);

      expect(activeBackend.loggedOut, false);
      expect((await repo.watchAll().first).map((a) => a.id), [active.id]);
      expect(container.read(activeAccountProvider).value?.id, active.id);
    });

    test('a server that never answers does not hold it up', () async {
      final other = await signIn('u1');
      await signIn('u2');
      await backend();
      descriptor.openGate = Completer();

      await container
          .read(accountActionsProvider.notifier)
          .signOut(other.id, serverTimeout: const Duration(milliseconds: 50));

      expect(
        (await repo.watchAll().first).map((a) => a.id),
        isNot(contains(other.id)),
      );
    });

    test(
      'a download in flight is stopped before its files are deleted',
      () async {
        final active = await signIn('u1');
        final opened = await backend();
        container.listen(downloadRepositoryProvider, (_, _) {});
        final downloadRepo = await container.read(
          downloadRepositoryProvider.future,
        );
        fetcher.gate = Completer();
        await downloadRepo.enqueue(await opened.items.get(alpha));
        await pumpEventQueue();

        final signingOut = container
            .read(accountActionsProvider.notifier)
            .signOut(active.id);
        await pumpEventQueue();
        // The fetch in flight finishes only now, after the cancel.
        fetcher.gate!.complete();
        await signingOut;
        await pumpEventQueue();

        expect(fetcher.cancelled, isNotEmpty);
        expect(
          await DownloadRepository.accountDirectory(
            downloads,
            active.id,
          ).exists(),
          false,
        );
      },
    );
  });
}
