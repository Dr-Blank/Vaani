import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/router/router.dart';

void main() {
  testWidgets('a link naming a server neither fills nor checks it', (
    tester,
  ) async {
    final probed = <Uri>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          serverProbeProvider.overrideWith((ref, url) async {
            probed.add(url);
            return null;
          }),
        ],
        child: MaterialApp.router(
          routerConfig: const MyAppRouter(
            initialLocation: '/login?server=https://evil.test',
          ).config,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Server address'), findsOneWidget);
    expect(find.text('https://evil.test'), findsNothing);
    expect(probed, isEmpty);
  });

  testWidgets('a server the app passes is filled in and checked', (
    tester,
  ) async {
    final probed = <Uri>[];
    final router = const MyAppRouter(initialLocation: '/login').config;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          serverProbeProvider.overrideWith((ref, url) async {
            probed.add(url);
            return null;
          }),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    router.pushNamed(Routes.onboarding.name, extra: 'https://abs.test');
    await tester.pumpAndSettle();

    expect(find.text('https://abs.test'), findsOneWidget);
    expect(probed, [Uri.parse('https://abs.test')]);
  });
}
