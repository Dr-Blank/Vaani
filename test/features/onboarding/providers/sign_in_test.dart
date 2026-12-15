import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';

void main() {
  late FakeDescriptor descriptor;
  late ProviderContainer container;
  late LogRedactor redactor;
  final server = ServerInfo(
    backendKind: BackendKind.memory,
    url: Uri.parse('memory://home'),
    version: '1.0.0',
  );

  setUp(() {
    final db = memoryDatabase();
    addTearDown(db.close);
    descriptor = FakeDescriptor();
    redactor = LogRedactor(hideIdentity: true);
    container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        backendRegistryProvider.overrideWithValue(
          BackendRegistry([descriptor]),
        ),
        logRedactorProvider.overrideWithValue(redactor),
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

  test('a failed sign-in or server check is logged with its cause, since the '
      'screen shows only a plain message', () async {
    final records = <LogRecord>[];
    final sub = Logger.root.onRecord.listen(records.add);
    addTearDown(sub.cancel);

    await notifier().withPassword(server, username: 'ann', password: 'wrong');
    descriptor.failProbe = const NetworkException('refused');
    await expectLater(
      container.read(serverProbeProvider(Uri.parse('memory://down')).future),
      throwsA(isA<NetworkException>()),
    );

    expect(records.map((r) => r.error), [
      isA<UnauthorizedException>(),
      isA<NetworkException>(),
    ]);
    expect(records.map((r) => r.level), everyElement(Level.WARNING));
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

    test('a redirect no sign-in waits for says the sign-in expired', () async {
      await notifier().startInBrowser(server);

      final account = await notifier().completeInBrowser(
        browserSignInRedirect.replace(
          queryParameters: {'code': 'ok', 'state': 'unknown'},
        ),
      );

      expect(account, isNull);
      expect(
        container.read(signInProvider).error,
        isA<BrowserSignInLostException>(),
      );
      expect(container.read(pendingBrowserSignInsProvider), hasLength(1));
    });

    test('starting again cancels the sign-in left in the browser', () async {
      await notifier().startInBrowser(server);
      final first =
          container.read(pendingBrowserSignInsProvider).values.single.signIn
              as FakeBrowserSignIn;

      await notifier().startInBrowser(server);

      expect(first.cancelled, true);
      final pending = container.read(pendingBrowserSignInsProvider);
      expect(pending.keys, isNot(contains(first.state)));
      expect(pending, hasLength(1));
    });

    test('the same redirect delivered twice keeps the account', () async {
      await notifier().startInBrowser(server);
      final signIn =
          container.read(pendingBrowserSignInsProvider).values.single.signIn
              as FakeBrowserSignIn;

      final first = await notifier().completeInBrowser(signIn.success);
      final again = await notifier().completeInBrowser(signIn.success);

      expect(first, isNotNull);
      expect(again, first);
      expect(container.read(signInProvider).value, first);
    });
  });

  test('a second tap while signing in sends nothing more', () async {
    final first = notifier().withPassword(
      server,
      username: 'ann',
      password: 'secret',
    );
    final second = await notifier().withPassword(
      server,
      username: 'ann',
      password: 'secret',
    );

    expect(second, isNull);
    expect(await first, isNotNull);
    expect(descriptor.backends, hasLength(1));
  });

  group('when the account never shows as active', () {
    setUp(() {
      final db = memoryDatabase();
      addTearDown(db.close);
      container = ProviderContainer.test(
        overrides: [
          vaaniDatabaseProvider.overrideWithValue(db),
          backendRegistryProvider.overrideWithValue(
            BackendRegistry([descriptor]),
          ),
          activeAccountProvider.overrideWith((ref) => Stream.value(null)),
        ],
      );
      container.listen(signInProvider, (_, _) {});
    });

    test('the sign-in still finishes, after a short wait', () async {
      final watch = Stopwatch()..start();

      final account = await notifier().withPassword(
        server,
        username: 'ann',
        password: 'secret',
      );

      expect(account, isNotNull);
      expect(container.read(signInProvider).value, account);
      expect(watch.elapsed, lessThan(const Duration(seconds: 8)));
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

  test('a server being checked is hidden in logs before any account '
      'exists', () async {
    await container.read(serverAtProvider('typed.example.net').future);

    expect(
      redactor.redact("Failed host lookup: 'typed.example.net'"),
      "Failed host lookup: '<host-1>'",
    );
  });
}
