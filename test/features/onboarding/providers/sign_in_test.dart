import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';

void main() {
  late FakeDescriptor descriptor;
  late ProviderContainer container;
  final server = ServerInfo(
    backendKind: BackendKind.memory,
    url: Uri.parse('memory://home'),
    version: '1.0.0',
  );

  setUp(() {
    final db = memoryDatabase();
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
    container.listen(signInProvider, (_, _) {});
  });

  SignIn notifier() => container.read(signInProvider.notifier);

  test('a password sign-in makes the account active', () async {
    final account = await notifier().withPassword(
      server,
      username: 'ann',
      password: 'secret',
    );

    expect(account, isNotNull);
    expect(container.read(signInProvider).value, account);
    expect(
      (await container.read(accountRepositoryProvider).active())?.id,
      account!.id,
    );
  });

  test('succeeds only once the app sees the account as active', () async {
    container.listen(activeAccountProvider, (_, _) {});
    await pumpEventQueue();

    final account = await notifier().withPassword(
      server,
      username: 'ann',
      password: 'secret',
    );

    expect(container.read(activeAccountProvider).value?.id, account!.id);
  });

  test('a refused password shows why and stores nothing', () async {
    final account = await notifier().withPassword(
      server,
      username: 'ann',
      password: 'wrong',
    );

    expect(account, isNull);
    expect(container.read(signInProvider).error, isA<UnauthorizedException>());
    expect(
      await container.read(accountRepositoryProvider).watchAll().first,
      isEmpty,
    );
  });

  test('an API key is trimmed of the spaces a paste brings', () async {
    final account = await notifier().withApiKey(server, '  key \n');

    expect(
      await container.read(accountRepositoryProvider).credentials(account!.id),
      const Credentials.apiKey('key'),
    );
  });

  group('in the browser', () {
    test(
      'the page to open is returned and the redirect back signs in',
      () async {
        final page = await notifier().startInBrowser(server);
        final pending = container.read(pendingBrowserSignInsProvider);
        final signIn = pending.values.single.signIn as FakeBrowserSignIn;

        expect(page, signIn.authorizeUrl);
        expect(signIn.redirectUri, browserSignInRedirect);

        final account = await notifier().completeInBrowser(signIn.success);

        expect(account, isNotNull);
        expect(container.read(pendingBrowserSignInsProvider), isEmpty);
      },
    );

    test('a redirect no sign-in waits for is refused', () async {
      await notifier().startInBrowser(server);

      final account = await notifier().completeInBrowser(
        browserSignInRedirect.replace(
          queryParameters: {'code': 'ok', 'state': 'unknown'},
        ),
      );

      expect(account, isNull);
      expect(
        container.read(signInProvider).error,
        isA<UnauthorizedException>(),
      );
      expect(container.read(pendingBrowserSignInsProvider), hasLength(1));
    });

    test('the sign-in waits while no screen watches it', () async {
      final page = await notifier().startInBrowser(server);
      final key = Uri.parse(page.toString()).queryParameters['state'];

      // The user is in the browser: the onboarding screen is gone.
      container.invalidate(signInProvider);
      await pumpEventQueue();

      expect(container.read(pendingBrowserSignInsProvider).keys, [key]);
    });
  });
}
