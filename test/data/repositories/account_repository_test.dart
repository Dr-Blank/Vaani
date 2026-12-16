import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';

final url = Uri.parse('memory://home');

void main() {
  late VaaniDatabase db;
  late FakeDescriptor descriptor;
  late AccountRepository repo;
  var ids = 0;

  AccountRepository newRepo(VaaniDatabase db) => AccountRepository(
    db,
    BackendRegistry([descriptor]),
    newId: () => 'acc${++ids}',
  );

  setUp(() {
    db = memoryDatabase();
    addTearDown(db.close);
    descriptor = FakeDescriptor();
    repo = newRepo(db);
  });

  Future<Account> signIn({String username = 'ann'}) => repo.signIn(
    BackendKind.memory,
    url,
    username: username,
    password: 'secret',
  );

  test(
    'sign-in stores the account with its credentials and activates it',
    () async {
      final account = await signIn();

      expect(account.userId, 'u1');
      expect(account.username, 'name-u1');
      expect(await repo.active(), account);
      expect(
        await repo.credentials(account.id),
        const Credentials.tokens(
          accessToken: 'access-ann',
          refreshToken: 'refresh-ann',
        ),
      );
      expect(
        descriptor.backends.single.closed,
        true,
        reason: 'the app opens its own backend for the active account',
      );
    },
  );

  test('a refused password stores nothing', () async {
    await expectLater(
      repo.signIn(BackendKind.memory, url, username: 'ann', password: 'no'),
      throwsA(isA<UnauthorizedException>()),
    );
    expect(await repo.watchAll().first, isEmpty);
  });

  test('signing in again as the same user keeps one account', () async {
    final first = await signIn();
    await repo.setActiveLibrary(first.id, const LibraryId('lib'));

    final again = await signIn(username: 'ann2');

    expect(again.id, first.id);
    expect(again.activeLibraryId, const LibraryId('lib'));
    expect(await repo.watchAll().first, hasLength(1));
    expect(
      await repo.credentials(first.id),
      isA<TokenCredentials>().having(
        (c) => c.accessToken,
        'accessToken',
        'access-ann2',
      ),
    );
  });

  test('an API key is stored as the credentials', () async {
    final account = await repo.signInWithApiKey(BackendKind.memory, url, 'k');

    expect(await repo.credentials(account.id), const Credentials.apiKey('k'));
    expect(descriptor.opened.single.credentials, const Credentials.apiKey('k'));
  });

  group('browser sign-in', () {
    final redirectUri = Uri.parse('vaani://callback');

    Future<FakeBrowserSignIn> start() async => await repo.startBrowserSignIn(
      BackendKind.memory,
      url,
      redirectUri: redirectUri,
    ) as FakeBrowserSignIn;

    test('the redirect back stores the account and activates it', () async {
      final signIn = await start();

      final account = await repo.completeBrowserSignIn(
        BackendKind.memory,
        url,
        signIn,
        signIn.success,
      );

      expect(signIn.redirectUri, redirectUri);
      expect(await repo.active(), account);
      expect(
        await repo.credentials(account.id),
        const Credentials.tokens(
          accessToken: 'access-oidc-u1',
          refreshToken: 'refresh-oidc-u1',
        ),
      );
      expect(descriptor.backends.single.closed, true);
    });

    test('a refused redirect stores nothing', () async {
      final signIn = await start();

      await expectLater(
        repo.completeBrowserSignIn(
          BackendKind.memory,
          url,
          signIn,
          redirectUri.replace(queryParameters: {'error': 'access_denied'}),
        ),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(await repo.watchAll().first, isEmpty);
    });
  });

  test('open uses the stored credentials and stores renewed ones', () async {
    final account = await signIn();

    await repo.open(account.id);
    expect(descriptor.opened.single.url, url);
    expect(
      descriptor.opened.single.credentials,
      await repo.credentials(account.id),
    );

    const renewed = Credentials.tokens(accessToken: 'a2', refreshToken: 'r2');
    descriptor.lastOnCredentialsChanged!(renewed);
    await pumpEventQueue();

    expect(await repo.credentials(account.id), renewed);
  });

  test(
    'a backend opened before a new sign-in cannot overwrite its tokens',
    () async {
      final account = await signIn();
      await repo.open(account.id);
      final staleRenewal = descriptor.lastOnCredentialsChanged!;
      await signIn(username: 'ann2');

      staleRenewal(
        const Credentials.tokens(accessToken: 'old', refreshToken: 'old'),
      );
      await pumpEventQueue();

      expect(
        await repo.credentials(account.id),
        isA<TokenCredentials>().having(
          (c) => c.accessToken,
          'accessToken',
          'access-ann2',
        ),
      );
    },
  );

  test('an account without credentials needs a new sign-in', () async {
    final account = await signIn();
    final other = memoryDatabase();
    addTearDown(other.close);
    final restored = newRepo(other);
    await restored.importAccounts(
      AccountsBackup(accounts: [AccountBackup(account: account)]),
    );

    await expectLater(
      restored.open(account.id),
      throwsA(
        isA<SignInRequiredException>().having(
          (e) => e.account.id,
          'account id',
          account.id,
        ),
      ),
    );
  });

  test('remove logs out and forgets the account and its credentials', () async {
    final account = await signIn();
    final backend = descriptor.backends.single;

    await repo.remove(account.id, backend: backend);

    expect(backend.loggedOut, true);
    expect(await repo.watchAll().first, isEmpty);
    expect(await repo.active(), isNull);
    expect(await repo.credentials(account.id), isNull);
  });

  test('a token renewal does not touch the active account stream', () async {
    final account = await signIn();
    final emitted = <Account?>[];
    final sub = repo.watchActive().listen(emitted.add);
    addTearDown(sub.cancel);
    await pumpEventQueue();

    await repo.saveCredentials(
      account.id,
      const Credentials.tokens(accessToken: 'a2', refreshToken: 'r2'),
    );
    await pumpEventQueue();

    expect(emitted, [account]);
  });

  group('backup', () {
    test('without credentials restores accounts that ask to sign in', () async {
      final account = await signIn();
      final backup = await repo.exportAccounts(includeCredentials: false);

      expect(jsonEncode(backup.toJson()), isNot(contains('access-ann')));

      final other = memoryDatabase();
      addTearDown(other.close);
      final restored = newRepo(other);
      await restored.importAccounts(
        AccountsBackup.fromJson(
          jsonDecode(jsonEncode(backup.toJson())) as Map<String, dynamic>,
        ),
      );

      // A restore counts as a new sign-in.
      expect(await restored.active(), account.copyWith(signInGeneration: 2));
      expect(await restored.credentials(account.id), isNull);
    });

    test('with credentials restores accounts that open as before', () async {
      final account = await signIn();
      await repo.setActiveLibrary(account.id, const LibraryId('lib'));
      final backup = await repo.exportAccounts(includeCredentials: true);

      final other = memoryDatabase();
      addTearDown(other.close);
      final restored = newRepo(other);
      await restored.importAccounts(
        AccountsBackup.fromJson(
          jsonDecode(jsonEncode(backup.toJson())) as Map<String, dynamic>,
        ),
      );

      expect(
        await restored.active(),
        account.copyWith(
          activeLibraryId: const LibraryId('lib'),
          signInGeneration: 2,
        ),
      );
      expect(
        await restored.credentials(account.id),
        await repo.credentials(account.id),
      );
    });

    test('restoring an account already here keeps its sign-in and its data '
        'on this device', () async {
      final account = await signIn();
      final signedIn = await repo.credentials(account.id);
      await SettingsRepository(db)
          .saveItem(account.id, const ItemId('li1'), {'speed': 1.5});
      final backup = await repo.exportAccounts(includeCredentials: false);

      await repo.importAccounts(backup);

      expect(await repo.credentials(account.id), signedIn);
      expect(
        await SettingsRepository(db).item(account.id, const ItemId('li1')),
        {'speed': 1.5},
      );
    });

    test('replaces an account of the same user under another id', () async {
      final mine = await signIn();
      final backup = AccountsBackup(
        accounts: [
          AccountBackup(
            account: mine.copyWith(id: const AccountId('elsewhere')),
            credentials: const Credentials.apiKey('k'),
          ),
        ],
      );

      await repo.importAccounts(backup);

      final all = await repo.watchAll().first;
      expect(all.map((a) => a.id), [const AccountId('elsewhere')]);
    });
  });
}
