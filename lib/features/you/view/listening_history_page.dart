import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/you/core/listening_summary.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani/features/you/view/widgets/listening_card.dart'
    show WeekBars;
import 'package:vaani/router/router.dart' show EntityNavigation;
import 'package:vaani/shared/extensions/date_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/page_footer.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/cloud_refresh_indicator.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Listening stats in full, the most listened items, and every past
/// session, newest first.
class ListeningHistoryPage extends ConsumerWidget {
  const ListeningHistoryPage({super.key});

  static const _mostListened = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(listeningStatsViewProvider);
    final sessions = ref.watch(listeningSessionsProvider);
    final sessionsNotifier = ref.read(listeningSessionsProvider.notifier);

    final statsSlivers = switch (stats) {
      // Zeros say nothing; the empty session list says it.
      AsyncData(:final value) when value.totalTime == Duration.zero =>
        const <Widget>[],
      AsyncData(:final value) => _statsSlivers(
        context,
        ListeningSummary.of(value, DateTime.now()),
        value.items,
      ),
      // The session list below says what went wrong.
      AsyncError(error: UnsupportedException()) => const <Widget>[],
      AsyncError(:final error) => [
        SliverToBoxAdapter(
          child: InlineStateMessage(
            icon: describeLoadError(error).icon,
            title: const TextSpan(text: "Couldn't load listening stats"),
            action: TextButton(
              onPressed: ref.read(listeningStatsViewProvider.notifier).refresh,
              child: const Text('Try again'),
            ),
          ),
        ),
      ],
      _ => const [
        SliverPadding(
          padding: EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(child: Skeleton(height: 200, radius: 12)),
        ),
      ],
    };

    final sessionSlivers = switch (sessions) {
      AsyncData(:final value) when value.items.isEmpty => const [
        SliverToBoxAdapter(
          child: StateMessage(
            icon: Icons.history,
            title: TextSpan(text: 'No listening sessions yet'),
          ),
        ),
      ],
      AsyncData(:final value) => [
        SliverList.list(children: _sessionRows(context, value.items)),
        SliverToBoxAdapter(
          child: PageFooter(
            hasMore: value.hasMore,
            loadingMore: value.loadingMore,
            error: value.moreError,
            onRetry: () => sessionsNotifier.loadMore(retry: true),
          ),
        ),
      ],
      AsyncError(:final error) => [
        SliverToBoxAdapter(
          child: LoadError(error: error, onRetry: sessionsNotifier.refresh),
        ),
      ],
      _ => [
        SliverList.list(
          children: [for (var i = 0; i < 6; i++) const SkeletonRow(media: 48)],
        ),
      ],
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Listening history')),
      body: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 600) sessionsNotifier.loadMore();
          return false;
        },
        child: CloudRefreshIndicator(
          onRefresh: () {
            final stats = ref
                .read(listeningStatsViewProvider.notifier)
                .refreshFromServer();
            sessionsNotifier.refresh();
            // Sessions are not cached: the provider settles on the server's.
            return Future.wait([
              stats,
              ref.read(listeningSessionsProvider.future),
            ]);
          },
          child: CustomScrollView(
            slivers: [
              ...statsSlivers,
              const SliverToBoxAdapter(child: SectionHeader(title: 'Sessions')),
              ...sessionSlivers,
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _statsSlivers(
    BuildContext context,
    ListeningSummary summary,
    List<ItemListening> items,
  ) {
    final most = [...items]
      ..sort((a, b) => b.timeListening.compareTo(a.timeListening));
    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        sliver: SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  _Tile(label: 'Total', value: summary.total.smartBinaryFormat),
                  _Tile(label: 'Days', value: '${summary.daysListened}'),
                  _Tile(
                    label: 'This week',
                    value: summary.thisWeek.smartBinaryFormat,
                  ),
                  _Tile(label: 'Streak', value: '${summary.streak}'),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(height: 120, child: WeekBars(week: summary.week)),
            ],
          ),
        ),
      ),
      if (most.isNotEmpty) ...[
        const SliverToBoxAdapter(child: SectionHeader(title: 'Most listened')),
        SliverList.list(
          children: [
            for (final item in most.take(_mostListened))
              ListTile(
                leading: ItemCover(id: item.itemId, size: 40),
                title: Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(item.timeListening.smartBinaryFormat),
                onTap: () => context.openItem(item.itemId),
              ),
          ],
        ),
      ],
    ];
  }

  List<Widget> _sessionRows(
    BuildContext context,
    List<ListeningSession> sessions,
  ) {
    final now = DateTime.now();
    String? shownDay;
    return [
      for (final session in sessions) ...[
        if (_dayLabel(session.startedAt, now) case final day
            when day != shownDay) ...[
          _DayHeader(shownDay = day),
        ],
        _SessionRow(session: session),
      ],
    ];
  }
}

/// Today, Yesterday, or the date, for the local day [time] falls on.
String _dayLabel(DateTime time, DateTime now) {
  final local = time.toLocal();
  final day = DateTime(local.year, local.month, local.day);
  final today = DateTime(now.year, now.month, now.day);
  if (day == today) return 'Today';
  if (day == DateTime(today.year, today.month, today.day - 1)) {
    return 'Yesterday';
  }
  return local.shortDate(now: now);
}

class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Card.filled(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(value, style: theme.textTheme.titleLarge),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session});

  final ListeningSession session;

  @override
  Widget build(BuildContext context) {
    final started = session.startedAt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final clock = '${two(started.hour)}:${two(started.minute)}';
    return ListTile(
      leading: ItemCover(id: session.itemId, size: 48),
      isThreeLine: true,
      title: Text(
        session.displayTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        [
          ?session.displayAuthor,
          '${session.timeListening.smartBinaryFormat} · '
              '${session.startPosition.clockFormat} – '
              '${session.currentPosition.clockFormat}',
          [?session.deviceName, clock].join(' · '),
        ].join('\n'),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: () => context.openItem(session.itemId),
    );
  }
}
