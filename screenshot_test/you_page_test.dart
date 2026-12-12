import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/features/you/core/listening_summary.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani/features/you/view/listening_history_page.dart';
import 'package:vaani/features/you/view/you_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'support/screenshot.dart';

class _Stats extends ListeningStatsView {
  _Stats(this._stats);
  final Stream<ListeningStats> Function() _stats;
  @override
  Stream<ListeningStats> build() => _stats();
}

class _Sessions extends ListeningSessions {
  _Sessions(this._pages);
  final Future<SessionPages> Function() _pages;
  @override
  Future<SessionPages> build() => _pages();
}

class _Libraries extends Libraries {
  @override
  Stream<List<Library>> build() => Stream.value(const [
    Library(
      id: LibraryId('lib'),
      name: 'Audiobooks',
      mediaKind: MediaKind.book,
    ),
  ]);
}

class _Covers extends CoverImage {
  _Covers(this._covers);
  final Map<String, Uint8List> _covers;
  @override
  Stream<Uint8List> build(ItemId id) =>
      Stream.value(_covers[id.value] ?? Uint8List(0));
}

final _account = Account(
  id: const AccountId('a1'),
  kind: BackendKind.audiobookshelf,
  serverUrl: Uri.parse('https://abs.example.com'),
  userId: 'u1',
  username: 'ann',
  activeLibraryId: const LibraryId('lib'),
);

final _now = DateTime.now();
final _today = DateTime(_now.year, _now.month, _now.day);

ListeningStats _stats() {
  final minutes = [25, 70, 0, 40, 95, 30, 55];
  return ListeningStats(
    totalTime: const Duration(hours: 312, minutes: 40),
    days: {
      for (var i = 0; i < minutes.length; i++)
        ListeningSummary.dayKey(
          DateTime(_today.year, _today.month, _today.day - i),
        ): Duration(
          minutes: minutes[i],
        ),
      '2026-01-04': const Duration(hours: 2),
    },
    items: const [
      ItemListening(
        itemId: ItemId('dune'),
        title: 'Dune',
        timeListening: Duration(hours: 14, minutes: 2),
      ),
      ItemListening(
        itemId: ItemId('piranesi'),
        title: 'Piranesi',
        timeListening: Duration(hours: 9, minutes: 40),
      ),
      ItemListening(
        itemId: ItemId('kindred'),
        title: 'Kindred',
        timeListening: Duration(hours: 6, minutes: 5),
      ),
    ],
  );
}

ListeningSession _session(
  String id,
  String item,
  String title,
  String author,
  DateTime startedAt,
  int startMinutes,
  int minutes,
) => ListeningSession(
  id: SessionId(id),
  itemId: ItemId(item),
  displayTitle: title,
  displayAuthor: author,
  duration: const Duration(hours: 20),
  startPosition: Duration(minutes: startMinutes),
  currentPosition: Duration(minutes: startMinutes + minutes),
  timeListening: Duration(minutes: minutes),
  startedAt: startedAt,
  updatedAt: startedAt,
  deviceName: 'Pixel 8',
);

final _sessions = [
  _session(
    '1',
    'dune',
    'Dune',
    'Frank Herbert',
    _today.add(const Duration(hours: 8, minutes: 14)),
    130,
    45,
  ),
  _session(
    '2',
    'piranesi',
    'Piranesi',
    'Susanna Clarke',
    _today.add(const Duration(hours: 7, minutes: 2)),
    12,
    10,
  ),
  _session(
    '3',
    'dune',
    'Dune',
    'Frank Herbert',
    _today.subtract(const Duration(hours: 3)),
    70,
    60,
  ),
  _session(
    '4',
    'kindred',
    'Kindred',
    'Octavia E. Butler',
    _today.subtract(const Duration(days: 3, hours: 2)),
    0,
    40,
  ),
];

void main() {
  Future<List<Override>> overrides(
    WidgetTester tester, {
    required Stream<ListeningStats> Function() stats,
    Future<SessionPages> Function()? sessions,
  }) async {
    final covers = {
      'dune': await fakeCover(tester, Colors.orange, label: 'Dune'),
      'piranesi': await fakeCover(tester, Colors.teal, label: 'Piranesi'),
      'kindred': await fakeCover(tester, Colors.brown, label: 'Kindred'),
    };
    return [
      activeAccountProvider.overrideWith((ref) => Stream.value(_account)),
      librariesProvider.overrideWith(_Libraries.new),
      listeningStatsViewProvider.overrideWith(() => _Stats(stats)),
      listeningSessionsProvider.overrideWith(
        () => _Sessions(
          sessions ??
              () async => SessionPages(sessions: _sessions, hasMore: false),
        ),
      ),
      coverImageProvider.overrideWith2((_) => _Covers(covers)),
    ];
  }

  testWidgets('you page', (tester) async {
    await screenshot(
      tester,
      'you-page',
      const YouPage(),
      overrides: await overrides(tester, stats: () => Stream.value(_stats())),
    );
  });

  testWidgets('you page, no listening yet', (tester) async {
    await screenshot(
      tester,
      'you-page-empty',
      const YouPage(),
      overrides: await overrides(
        tester,
        stats: () =>
            Stream.value(const ListeningStats(totalTime: Duration.zero)),
      ),
    );
  });

  testWidgets('you page, stats offline', (tester) async {
    await screenshot(
      tester,
      'you-page-offline',
      const YouPage(),
      overrides: await overrides(
        tester,
        stats: () => Stream.error(const NetworkException('offline')),
      ),
    );
  });

  testWidgets('history', (tester) async {
    await screenshot(
      tester,
      'history',
      const ListeningHistoryPage(),
      overrides: await overrides(tester, stats: () => Stream.value(_stats())),
    );
  });

  testWidgets('history, dark', (tester) async {
    await screenshot(
      tester,
      'history-dark',
      const ListeningHistoryPage(),
      brightness: Brightness.dark,
      overrides: await overrides(tester, stats: () => Stream.value(_stats())),
    );
  });

  testWidgets('history empty', (tester) async {
    await screenshot(
      tester,
      'history-empty',
      const ListeningHistoryPage(),
      overrides: await overrides(
        tester,
        stats: () =>
            Stream.value(const ListeningStats(totalTime: Duration.zero)),
        sessions: () async => const SessionPages(sessions: [], hasMore: false),
      ),
    );
  });

  testWidgets('history offline', (tester) async {
    await screenshot(
      tester,
      'history-offline',
      const ListeningHistoryPage(),
      overrides: await overrides(
        tester,
        stats: () => Stream.error(const NetworkException('offline')),
        sessions: () async => throw const NetworkException('offline'),
      ),
    );
  });
}
