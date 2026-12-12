import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani/features/you/view/listening_history_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'listening_test_support.dart';

ListeningSession _session(String id, DateTime startedAt, {String? device}) =>
    ListeningSession(
      id: SessionId(id),
      itemId: const ItemId('dune'),
      displayTitle: 'Dune $id',
      displayAuthor: 'Frank Herbert',
      duration: const Duration(hours: 21),
      startPosition: const Duration(hours: 2, minutes: 10, seconds: 5),
      currentPosition: const Duration(hours: 2, minutes: 55, seconds: 12),
      timeListening: const Duration(minutes: 45),
      startedAt: startedAt,
      updatedAt: startedAt,
      deviceName: device,
    );

class _CountingSessions extends ListeningSessions {
  _CountingSessions(this._pages, this._onLoadMore);
  final SessionPages _pages;
  final void Function() _onLoadMore;
  @override
  Future<SessionPages> build() async => _pages;
  @override
  Future<void> loadMore({bool retry = false}) async => _onLoadMore();
}

Future<void> _pump(
  WidgetTester tester, {
  required Stream<ListeningStats> Function() stats,
  Future<SessionPages> Function()? sessions,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: listeningOverrides(stats: stats, sessions: sessions),
      child: const MaterialApp(home: ListeningHistoryPage()),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day, 8, 14);

  testWidgets('summary tiles and most listened, longest first', (tester) async {
    final stats = weekStats(now, [30]).copyWith(
      items: const [
        ItemListening(
          itemId: ItemId('a'),
          title: 'Piranesi',
          timeListening: Duration(hours: 9),
        ),
        ItemListening(
          itemId: ItemId('b'),
          title: 'Dune',
          timeListening: Duration(hours: 14),
        ),
      ],
    );
    await _pump(tester, stats: () => Stream.value(stats));

    for (final label in ['Total', 'Days', 'This week', 'Streak']) {
      expect(find.text(label), findsOneWidget);
    }
    Finder tile(String label, String value) => find.descendant(
      of: find.ancestor(of: find.text(label), matching: find.byType(Card)),
      matching: find.text(value),
    );
    expect(tile('Total', '300h 30m'), findsOneWidget);
    expect(tile('Days', '1'), findsOneWidget);
    expect(tile('This week', '30m'), findsOneWidget);
    expect(tile('Streak', '1'), findsOneWidget);
    expect(find.text('Most listened'), findsOneWidget);
    final dune = tester.getTopLeft(find.text('Dune')).dy;
    final piranesi = tester.getTopLeft(find.text('Piranesi')).dy;
    expect(dune, lessThan(piranesi));
  });

  testWidgets('sessions grouped under Today and Yesterday', (tester) async {
    await _pump(
      tester,
      stats: () => Stream.value(weekStats(now, [45])),
      sessions: () async => SessionPages(
        sessions: [
          _session('1', today, device: 'Pixel 8'),
          _session('2', today.subtract(const Duration(minutes: 1))),
          _session('3', DateTime(today.year, today.month, today.day - 1, 20)),
        ],
        hasMore: false,
      ),
    );

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Yesterday'), findsOneWidget);
    expect(
      find.text('Frank Herbert\n45m · 2:10:05 – 2:55:12\nPixel 8 · 08:14'),
      findsOneWidget,
    );
  });

  testWidgets('refreshing keeps the stats and sessions on screen', (
    tester,
  ) async {
    var statsBuilds = 0;
    var sessionBuilds = 0;
    await _pump(
      tester,
      // Later builds never answer: the refresh is still loading.
      stats: () => statsBuilds++ == 0
          ? Stream.value(weekStats(now, [30]))
          : StreamController<ListeningStats>().stream,
      sessions: () => sessionBuilds++ == 0
          ? Future.value(
              SessionPages(sessions: [_session('1', today)], hasMore: false),
            )
          : Completer<SessionPages>().future,
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ListeningHistoryPage)),
    );

    container.read(listeningStatsViewProvider.notifier).refresh();
    container.read(listeningSessionsProvider.notifier).refresh();
    await tester.pump();

    expect(statsBuilds, 2);
    expect(sessionBuilds, 2);
    expect(find.text('Streak'), findsOneWidget);
    expect(find.text('Dune 1'), findsOneWidget);
  });

  testWidgets('scrolling to the end asks for more', (tester) async {
    var asked = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: listeningOverrides(
          stats: () => Stream.value(weekStats(now, [5])),
          sessionsNotifier: () => _CountingSessions(
            SessionPages(
              sessions: [
                for (var i = 0; i < 20; i++)
                  _session('$i', today.subtract(Duration(minutes: i))),
              ],
              hasMore: true,
            ),
            () => asked++,
          ),
        ),
        child: const MaterialApp(home: ListeningHistoryPage()),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(asked, 0);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await tester.pump();

    expect(asked, greaterThan(0));
  });

  testWidgets('no sessions yet', (tester) async {
    await _pump(
      tester,
      stats: () => Stream.value(const ListeningStats(totalTime: Duration.zero)),
    );

    expect(find.text('No listening sessions yet'), findsOneWidget);
    expect(find.text('Streak'), findsNothing, reason: 'no row of zeros');
  });

  testWidgets('offline sessions show the error with Try again', (tester) async {
    await _pump(
      tester,
      stats: () => Stream.value(weekStats(now, [5])),
      sessions: () async => throw const NetworkException('offline'),
    );

    expect(find.text("Can't reach your server"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
