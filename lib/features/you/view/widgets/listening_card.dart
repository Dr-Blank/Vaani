import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/you/core/listening_summary.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

/// The You page's summary of listening; opens the history. Hidden when the
/// server keeps no stats.
class ListeningCard extends ConsumerWidget {
  const ListeningCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(listeningStatsViewProvider);
    return switch (stats) {
      AsyncData(:final value) => _Card(
        summary: ListeningSummary.of(value, DateTime.now()),
      ),
      AsyncError(error: UnsupportedException()) => const SizedBox.shrink(),
      AsyncError(:final error) => Card.outlined(
        margin: EdgeInsets.zero,
        child: InlineStateMessage(
          icon: describeLoadError(error).icon,
          title: const TextSpan(text: "Couldn't load listening stats"),
          action: TextButton(
            onPressed: ref.read(listeningStatsViewProvider.notifier).refresh,
            child: const Text('Try again'),
          ),
        ),
      ),
      _ => const Skeleton(height: _Card.height, radius: 12),
    };
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.summary});

  /// At the default text size; the card grows with larger text.
  static const height = 168.0;

  final ListeningSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final empty = summary.total == Duration.zero;
    return Card.filled(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.pushNamed(Routes.listeningHistory.name),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Listening',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
                ],
              ),
              if (empty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No listening yet',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else ...[
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    '${summary.total.smartBinaryFormat} total',
                    maxLines: 1,
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SizedBox(
                    height: 56,
                    child: WeekBars(week: summary.week),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'This week ${summary.thisWeek.smartBinaryFormat}'
                  ' · Streak ${_days(summary.streak)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _days(int n) => n == 1 ? '1 day' : '$n days';

/// Listening per day, Monday to Sunday, as bars over day initials; today's
/// bar stands out.
class WeekBars extends StatelessWidget {
  const WeekBars({super.key, required this.week, this.today});

  final List<({DateTime day, Duration time})> week;

  /// Defaults to now; set in tests.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final now = today ?? DateTime.now();
    final most = week.fold(Duration.zero, (m, d) => d.time > m ? d.time : m);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final (:day, :time) in week)
          Expanded(
            child: Semantics(
              label:
                  '${_weekdays[day.weekday - 1]}, '
                  '${time == Duration.zero ? 'no listening' : time.smartBinaryFormat}',
              excludeSemantics: true,
              child: Column(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        widthFactor: 0.5,
                        // A sliver even on an empty day, so the week reads
                        // as seven slots.
                        heightFactor: most == Duration.zero
                            ? 0.04
                            : (time.inSeconds / most.inSeconds).clamp(
                                0.04,
                                1.0,
                              ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: _isSameDay(day, now)
                                ? scheme.primary
                                : scheme.primary.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _weekdays[day.weekday - 1][0],
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: _isSameDay(day, now)
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      fontWeight: _isSameDay(day, now) ? FontWeight.bold : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

bool _isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
