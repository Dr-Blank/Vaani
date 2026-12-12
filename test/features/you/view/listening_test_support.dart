import 'dart:typed_data';

import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani_domain/vaani_domain.dart';

class FakeStats extends ListeningStatsView {
  FakeStats(this._stats);
  final Stream<ListeningStats> Function() _stats;
  @override
  Stream<ListeningStats> build() => _stats();
}

class FakeSessions extends ListeningSessions {
  FakeSessions(this._pages);
  final Future<SessionPages> Function() _pages;
  @override
  Future<SessionPages> build() => _pages();
}

class _NoCovers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => Stream.value(Uint8List(0));
}

List<Override> listeningOverrides({
  required Stream<ListeningStats> Function() stats,
  Future<SessionPages> Function()? sessions,
  ListeningSessions Function()? sessionsNotifier,
}) => [
  listeningStatsViewProvider.overrideWith(() => FakeStats(stats)),
  listeningSessionsProvider.overrideWith(
    sessionsNotifier ??
        () => FakeSessions(
          sessions ??
              () async => const SessionPages(sessions: [], hasMore: false),
        ),
  ),
  coverImageProvider.overrideWith2((_) => _NoCovers()),
];

/// Stats for a week where today is [today]: [minutes] listened per day,
/// counting back from today.
ListeningStats weekStats(DateTime today, List<int> minutes) {
  String key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
  final days = {
    for (var i = 0; i < minutes.length; i++)
      key(DateTime(today.year, today.month, today.day - i)): Duration(
        minutes: minutes[i],
      ),
  };
  return ListeningStats(
    totalTime:
        days.values.fold(Duration.zero, (a, b) => a + b) +
        const Duration(hours: 300),
    days: days,
  );
}
