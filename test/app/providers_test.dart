import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../data/fakes.dart';

void main() {
  late VaaniDatabase db;
  late FakeDescriptor descriptor;
  late ProviderContainer container;
  late AccountRepository repo;

  setUp(() {
    db = memoryDatabase();
    addTearDown(db.close);
    descriptor = FakeDescriptor();
    container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        backendRegistryProvider.overrideWithValue(
          BackendRegistry([descriptor]),
        ),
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

  test('signing out closes the backend', () async {
    final account = await signIn('u1');
    await backend();
    final opened = descriptor.backends.last;

    await repo.remove(account.id);

    await expectLater(backend(), throwsA(isA<NoActiveAccountException>()));
    expect(opened.closed, true);
  });
}
