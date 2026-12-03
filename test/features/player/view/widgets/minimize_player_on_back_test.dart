import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/player/view/widgets/minimize_player_on_back.dart';

void main() {
  // Predictive back hands-off to the system is Android only.
  final android = TargetPlatformVariant.only(TargetPlatform.android);
  late List<MethodCall> platformCalls;
  late int minimizeCount;
  late GlobalKey<NavigatorState> rootKey;
  late GoRouter router;

  Future<void> pumpApp(WidgetTester tester, {required bool expanded}) async {
    rootKey = GlobalKey<NavigatorState>();
    router = GoRouter(
      navigatorKey: rootKey,
      routes: [
        ShellRoute(
          builder: (context, state, child) => MinimizePlayerOnBack(
            expanded: expanded,
            onMinimize: () => minimizeCount++,
            child: child,
          ),
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const Text('home'),
              routes: [
                GoRoute(
                  path: 'detail',
                  builder: (context, state) => const Text('detail'),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    // The app only reports back handling to the engine once it is running.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
  }

  bool? frameworkHandlesBack() =>
      platformCalls
              .lastWhere(
                (call) =>
                    call.method == 'SystemNavigator.setFrameworkHandlesBack',
                orElse: () => const MethodCall('none'),
              )
              .arguments
          as bool?;

  bool appExited() =>
      platformCalls.any((call) => call.method == 'SystemNavigator.pop');

  setUp(() {
    platformCalls = [];
    minimizeCount = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          platformCalls.add(call);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  testWidgets('expanded player claims back from the system and minimizes', (
    tester,
  ) async {
    await pumpApp(tester, expanded: true);

    // Without this, Android's predictive back closes the app.
    expect(frameworkHandlesBack(), isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(minimizeCount, 1);
    expect(appExited(), isFalse);
  }, variant: android);

  testWidgets('collapsed player leaves back to the system at root', (
    tester,
  ) async {
    await pumpApp(tester, expanded: false);

    expect(frameworkHandlesBack(), isFalse);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(minimizeCount, 0);
    expect(appExited(), isTrue);
  }, variant: android);

  testWidgets('expanded player minimizes before popping the page under it', (
    tester,
  ) async {
    await pumpApp(tester, expanded: true);
    router.go('/detail');
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(minimizeCount, 1);
    expect(find.text('detail'), findsOneWidget);
  }, variant: android);

  testWidgets('sheet opened over the player closes before minimizing', (
    tester,
  ) async {
    await pumpApp(tester, expanded: true);
    showModalBottomSheet<void>(
      context: rootKey.currentContext!,
      builder: (context) => const Text('sheet'),
    );
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('sheet'), findsNothing);
    expect(minimizeCount, 0);
  }, variant: android);
}
