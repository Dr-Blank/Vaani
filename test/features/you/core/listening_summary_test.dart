import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/features/you/core/listening_summary.dart';
import 'package:vaani_domain/vaani_domain.dart';

ListeningStats _stats(Map<String, int> minutes) => ListeningStats(
  totalTime: Duration(minutes: minutes.values.fold(0, (sum, m) => sum + m)),
  days: {
    for (final MapEntry(:key, :value) in minutes.entries)
      key: Duration(minutes: value),
  },
);

void main() {
  // A Thursday.
  final now = DateTime(2026, 12, 10, 9);

  test('week runs Monday to Sunday, days to come are empty', () {
    final summary = ListeningSummary.of(
      _stats({'2026-12-07': 30, '2026-12-10': 15, '2026-12-06': 99}),
      now,
    );

    expect(summary.week.map((d) => d.day.day), [7, 8, 9, 10, 11, 12, 13]);
    expect(summary.week.map((d) => d.time.inMinutes), [30, 0, 0, 15, 0, 0, 0]);
    expect(summary.thisWeek, const Duration(minutes: 45));
  });

  test('streak counts days in a row up to today', () {
    final summary = ListeningSummary.of(
      _stats({
        '2026-12-10': 5,
        '2026-12-09': 5,
        '2026-12-08': 5,
        '2026-12-06': 5,
      }),
      now,
    );

    expect(summary.streak, 3);
  });

  test('streak holds while today has no listening yet', () {
    final summary = ListeningSummary.of(
      _stats({'2026-12-09': 5, '2026-12-08': 5}),
      now,
    );

    expect(summary.streak, 2);
  });

  test('streak is zero after a day without listening', () {
    final summary = ListeningSummary.of(_stats({'2026-12-08': 5}), now);

    expect(summary.streak, 0);
  });

  test('streak runs across a month edge', () {
    final summary = ListeningSummary.of(
      _stats({'2026-12-02': 5, '2026-12-01': 5, '2026-11-30': 5}),
      DateTime(2026, 12, 2, 20),
    );

    expect(summary.streak, 3);
  });

  test('days listened counts days with any listening', () {
    final summary = ListeningSummary.of(
      _stats({'2026-01-01': 5, '2026-03-04': 1, '2026-05-05': 0}),
      now,
    );

    expect(summary.daysListened, 2);
    expect(summary.total, const Duration(minutes: 6));
  });

  test('no listening at all', () {
    final summary = ListeningSummary.of(_stats({}), now);

    expect(summary.streak, 0);
    expect(summary.thisWeek, Duration.zero);
    expect(summary.daysListened, 0);
  });
}
