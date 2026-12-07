import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/features/onboarding/view/onboarding_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

ServerInfo _server(Uri url, Set<AuthMethod> methods) => ServerInfo(
  backendKind: BackendKind.audiobookshelf,
  url: url,
  version: '2.38.0',
  authMethods: methods,
);

void main() {
  Future<void> pumpPage(
    WidgetTester tester,
    Future<ServerInfo?> Function(Uri url) probe, {
    String? server,
  }) => tester.pumpWidget(
    ProviderScope(
      overrides: [serverProbeProvider.overrideWith((ref, url) => probe(url))],
      child: MaterialApp(home: OnboardingPage(server: server)),
    ),
  );

  /// Types [address], connects, and answers the probe with [probe].
  Future<void> connect(
    WidgetTester tester,
    String address,
    Future<ServerInfo?> Function(Uri url) probe,
  ) async {
    await pumpPage(tester, probe);
    await tester.enterText(find.byType(TextField), address);
    await tester.tap(find.byTooltip('Connect'));
    await tester.pumpAndSettle();
  }

  group('while typing', () {
    testWidgets('a pause checks the address and shows its sign-in', (
      tester,
    ) async {
      await pumpPage(
        tester,
        (url) async => _server(url, {AuthMethod.password}),
      );

      await tester.enterText(find.byType(TextField), 'abs.example.com');
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Username'), findsNothing);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Server found'), findsOneWidget);
      expect(find.text('Username'), findsOneWidget);
    });

    testWidgets('only the address typed last is checked', (tester) async {
      final probed = <Uri>[];
      await pumpPage(tester, (url) async {
        probed.add(url);
        return _server(url, {AuthMethod.password});
      });

      for (final text in ['abs', 'abs.exa', 'abs.example.com']) {
        await tester.enterText(find.byType(TextField), text);
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(probed, [Uri.parse('https://abs.example.com')]);
    });

    testWidgets('an address nothing answers at shows the server as missing', (
      tester,
    ) async {
      await pumpPage(tester, (url) async => null);

      await tester.enterText(find.byType(TextField), 'example.com');
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.byTooltip('No server found'), findsOneWidget);
      expect(find.text('Username'), findsNothing);
    });

    testWidgets('text that is no address yet is not flagged', (tester) async {
      await pumpPage(tester, (url) async => null);

      await tester.enterText(find.byType(TextField), 'ftp://');
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.text('Not a server address'), findsNothing);
    });
  });

  testWidgets('while checking, only the address field spins', (tester) async {
    await pumpPage(tester, (url) => Completer<ServerInfo?>().future);

    await tester.enterText(find.byType(TextField), 'abs.example.com');
    await tester.tap(find.byTooltip('Connect'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(TextField),
        matching: find.byType(CircularProgressIndicator),
      ),
      findsOneWidget,
    );
  });

  group('without a typed scheme', () {
    testWidgets('https is used when the server answers there', (tester) async {
      final probed = <Uri>[];
      await connect(tester, 'abs.example.com', (url) async {
        probed.add(url);
        return _server(url, {AuthMethod.password});
      });

      expect(probed, [Uri.parse('https://abs.example.com')]);
      expect(find.text('This connection is not encrypted'), findsNothing);
    });

    for (final (why, https) in [
      ('nothing answers over https', () async => null),
      (
        'https is refused',
        () async => throw const ConnectionRefusedException('refused'),
      ),
    ]) {
      testWidgets('plain http is tried when $why, with the warning', (
        tester,
      ) async {
        final probed = <Uri>[];
        await connect(tester, '192.168.1.5:13378', (url) async {
          probed.add(url);
          return url.isScheme('https')
              ? await https()
              : _server(url, {AuthMethod.password});
        });

        expect(probed, [
          Uri.parse('https://192.168.1.5:13378'),
          Uri.parse('http://192.168.1.5:13378'),
        ]);
        expect(find.byTooltip('Server found'), findsOneWidget);
        expect(find.text('Username'), findsOneWidget);
        expect(find.text('This connection is not encrypted'), findsOneWidget);
      });
    }

    for (final (why, failure) in [
      (
        'the secure connection fails',
        const NetworkException('secure connection failed'),
      ),
      ('https times out', const NetworkException('timed out')),
    ]) {
      testWidgets('plain http is not tried when $why', (tester) async {
        final probed = <Uri>[];
        await connect(tester, 'abs.example.com', (url) async {
          probed.add(url);
          if (url.isScheme('https')) throw failure;
          return _server(url, {AuthMethod.password});
        });

        expect(probed.map((u) => u.scheme), ['https']);
        expect(find.text('Username'), findsNothing);
        expect(find.text('Try again'), findsOneWidget);
      });
    }

    testWidgets('a server too old over https is not retried over http', (
      tester,
    ) async {
      final probed = <Uri>[];
      await connect(tester, 'abs.example.com', (url) async {
        probed.add(url);
        throw const TooOldException(version: '2.20.0', minimum: '2.26.0');
      });

      expect(probed.map((u) => u.scheme), ['https']);
      expect(find.textContaining('2.26.0 or newer'), findsOneWidget);
    });
  });

  testWidgets('a typed https is never swapped for http', (tester) async {
    final probed = <Uri>[];
    await connect(tester, 'https://abs.example.com', (url) async {
      probed.add(url);
      return null;
    });

    expect(probed, [Uri.parse('https://abs.example.com')]);
    expect(
      find.text('No Audiobookshelf server answers at this address.'),
      findsOneWidget,
    );
  });

  group('the password eye', () {
    Future<void> showPasswordForm(WidgetTester tester) => connect(
      tester,
      'abs.example.com',
      (url) async => _server(url, {AuthMethod.password}),
    );

    bool obscured(WidgetTester tester) => tester
        .widget<TextField>(find.widgetWithText(TextField, 'Password'))
        .obscureText;

    double eyeOpen(WidgetTester tester) =>
        tester.widget<Lottie>(find.byType(Lottie)).controller!.value;

    testWidgets('is the animated eye, shut while the password is hidden', (
      tester,
    ) async {
      await showPasswordForm(tester);

      expect(find.byType(Lottie), findsOneWidget);
      expect(obscured(tester), true);
      expect(eyeOpen(tester), 0);
      expect(find.bySemanticsLabel('Show password'), findsOneWidget);
    });

    testWidgets('opens to show the password and shuts to hide it', (
      tester,
    ) async {
      await showPasswordForm(tester);

      await tester.tap(find.bySemanticsLabel('Show password'));
      await tester.pumpAndSettle();
      expect(obscured(tester), false);
      expect(eyeOpen(tester), 1);
      expect(find.bySemanticsLabel('Hide password'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Hide password'));
      await tester.pumpAndSettle();
      expect(obscured(tester), true);
      expect(eyeOpen(tester), 0);
    });
  });

  testWidgets('a given server is checked at once', (tester) async {
    await pumpPage(
      tester,
      (url) async => _server(url, {AuthMethod.password}),
      server: 'https://abs.example.com',
    );
    await tester.pumpAndSettle();

    expect(find.text('https://abs.example.com'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
  });

  testWidgets('an https server shows its sign-in without a warning', (
    tester,
  ) async {
    await connect(
      tester,
      'abs.example.com',
      (url) async => _server(url, {AuthMethod.password}),
    );

    expect(find.text('Username'), findsOneWidget);
    expect(find.text('This connection is not encrypted'), findsNothing);
  });

  testWidgets('plain http to a public host warns but still offers sign-in', (
    tester,
  ) async {
    await connect(
      tester,
      'http://abs.example.com',
      (url) async => _server(url, {AuthMethod.password}),
    );

    expect(find.text('This connection is not encrypted'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
  });

  testWidgets('plain http on the LAN does not warn', (tester) async {
    await connect(
      tester,
      'http://192.168.1.5:13378',
      (url) async => _server(url, {AuthMethod.password}),
    );

    expect(find.text('This connection is not encrypted'), findsNothing);
    expect(find.text('Username'), findsOneWidget);
  });

  testWidgets('a server too old says which version it needs', (tester) async {
    await connect(
      tester,
      'abs.example.com',
      (url) async =>
          throw const TooOldException(version: '2.20.0', minimum: '2.26.0'),
    );

    expect(find.textContaining('2.26.0 or newer'), findsOneWidget);
    expect(find.text('Username'), findsNothing);
  });

  testWidgets('an address nothing answers at says so', (tester) async {
    await connect(tester, 'example.com', (url) async => null);

    expect(
      find.text('No Audiobookshelf server answers at this address.'),
      findsOneWidget,
    );
  });

  testWidgets('text that is no address is flagged before connecting', (
    tester,
  ) async {
    var probed = false;
    await connect(tester, 'ftp://example.com', (url) async {
      probed = true;
      return null;
    });

    expect(find.text('Not a server address'), findsOneWidget);
    expect(probed, false);
  });

  testWidgets('each sign-in the server offers can be chosen', (tester) async {
    await connect(
      tester,
      'abs.example.com',
      (url) async => _server(url, {
        AuthMethod.password,
        AuthMethod.oidc,
        AuthMethod.apiKey,
      }),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'API key'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'API key'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'OpenID'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in with OpenID'), findsOneWidget);
  });

  testWidgets("the OpenID button carries the server's own label", (
    tester,
  ) async {
    await connect(
      tester,
      'abs.example.com',
      (url) async => _server(url, {
        AuthMethod.oidc,
      }).copyWith(oidcButtonText: 'Sign in with Authentik'),
    );

    expect(find.text('Sign in with Authentik'), findsOneWidget);
  });
}
