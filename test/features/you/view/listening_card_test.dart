import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani/features/you/view/widgets/listening_card.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'listening_test_support.dart';

Widget _app(Stream<ListeningStats> Function() stats) => ProviderScope(
  overrides: listeningOverrides(stats: stats),
  child: MaterialApp.router(
    routerConfig: GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(
            body: Padding(padding: EdgeInsets.all(16), child: ListeningCard()),
          ),
          routes: [
            GoRoute(
              path: 'history',
              name: Routes.listeningHistory.name,
              builder: (_, _) => const Text('history page'),
            ),
          ],
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('shows total, this week and streak, and opens the history', (
    tester,
  ) async {
    final stats = weekStats(DateTime.now(), [30, 15]);
    await tester.pumpWidget(_app(() => Stream.value(stats)));
    await tester.pump();

    expect(find.text('300h 45m total'), findsOneWidget);
    expect(find.textContaining('This week 45m'), findsOneWidget);
    expect(find.textContaining('Streak 2 days'), findsOneWidget);
    expect(find.byType(WeekBars), findsOneWidget);

    await tester.tap(find.text('Listening'));
    await tester.pumpAndSettle();
    expect(find.text('history page'), findsOneWidget);
  });

  testWidgets('fits a narrow phone at large text size', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    final stats = weekStats(DateTime.now(), [600, 600, 600]);
    await tester.pumpWidget(_app(() => Stream.value(stats)));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('refreshing keeps the card, not a placeholder', (tester) async {
    var builds = 0;
    final stats = weekStats(DateTime.now(), [30]);
    await tester.pumpWidget(
      _app(
        () => builds++ == 0
            ? Stream.value(stats)
            : StreamController<ListeningStats>().stream,
      ),
    );
    await tester.pump();
    ProviderScope.containerOf(tester.element(find.byType(ListeningCard)))
        .read(listeningStatsViewProvider.notifier)
        .refresh();
    await tester.pump();

    expect(builds, 2);
    expect(find.text('300h 30m total'), findsOneWidget);
  });

  testWidgets('no listening yet', (tester) async {
    await tester.pumpWidget(
      _app(() => Stream.value(const ListeningStats(totalTime: Duration.zero))),
    );
    await tester.pump();

    expect(find.text('No listening yet'), findsOneWidget);
    expect(find.byType(WeekBars), findsNothing);
  });

  testWidgets('a server without stats shows no card', (tester) async {
    await tester.pumpWidget(
      _app(() => Stream.error(const UnsupportedException())),
    );
    await tester.pump();

    expect(find.text('Listening'), findsNothing);
    expect(find.byType(Card), findsNothing);
  });

  testWidgets('failed with nothing cached offers Try again', (tester) async {
    var builds = 0;
    await tester.pumpWidget(
      _app(() {
        builds++;
        return Stream.error(const NetworkException('offline'));
      }),
    );
    await tester.pump();

    expect(find.text("Couldn't load listening stats"), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pump();
    expect(builds, 2);
  });

  testWidgets('week bars name each day for screen readers', (tester) async {
    final monday = DateTime(2026, 12, 7);
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          height: 100,
          child: WeekBars(
            today: monday,
            week: [
              for (var i = 0; i < 7; i++)
                (
                  day: DateTime(2026, 12, 7 + i),
                  time: Duration(minutes: i == 0 ? 90 : 0),
                ),
            ],
          ),
        ),
      ),
    );

    expect(find.bySemanticsLabel('Monday, 1h 30m'), findsOneWidget);
    expect(find.bySemanticsLabel('Sunday, no listening'), findsOneWidget);
  });
}
