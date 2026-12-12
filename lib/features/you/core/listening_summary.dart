import 'package:vaani_domain/vaani_domain.dart';

/// What the stats card and the history page show, worked out from
/// [ListeningStats.days] for the local calendar. Servers date those days in
/// their own time zone, so a device in another zone may see listening near
/// midnight on the neighbouring day.
class ListeningSummary {
  ListeningSummary._({
    required this.total,
    required this.week,
    required this.streak,
    required this.daysListened,
  });

  /// [now] is the local time the summary is for.
  factory ListeningSummary.of(ListeningStats stats, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    Duration on(DateTime day) => stats.days[dayKey(day)] ?? Duration.zero;

    final monday = _addDays(today, 1 - today.weekday);
    final week = [
      for (var i = 0; i < 7; i++)
        (day: _addDays(monday, i), time: on(_addDays(monday, i))),
    ];

    // A day with nothing yet doesn't end the streak until it is over.
    var day = on(today) > Duration.zero ? today : _addDays(today, -1);
    var streak = 0;
    while (on(day) > Duration.zero) {
      streak++;
      day = _addDays(day, -1);
    }

    return ListeningSummary._(
      total: stats.totalTime,
      week: week,
      streak: streak,
      daysListened: stats.days.values.where((t) => t > Duration.zero).length,
    );
  }

  final Duration total;

  /// Monday to Sunday of the current week; days still to come are zero.
  final List<({DateTime day, Duration time})> week;

  /// Days in a row with listening, up to today, or up to yesterday while
  /// today has none yet.
  final int streak;

  final int daysListened;

  Duration get thisWeek => week.fold(Duration.zero, (sum, d) => sum + d.time);

  /// The key of [day] in [ListeningStats.days].
  static String dayKey(DateTime day) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${day.year}-${two(day.month)}-${two(day.day)}';
  }

  // Calendar days, not 24 h steps, so a daylight saving change can't skip
  // or repeat a day.
  static DateTime _addDays(DateTime day, int days) =>
      DateTime(day.year, day.month, day.day + days);
}
