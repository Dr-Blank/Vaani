import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/item_actions_menu.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// "Frank Herbert", or "Frank Herbert +1" with more authors.
String authorLine(List<AuthorRef> authors) => switch (authors) {
  [] => '',
  [final only] => only.name,
  [final first, ...final rest] => '${first.name} +${rest.length}',
};

/// Length or where the listener is: "10h 30m", "3h 10m left", "Finished".
String? listenLine(Duration? duration, Progress? progress) {
  if (progress?.isFinished ?? false) return 'Finished';
  if (progress != null && progress.fraction > 0) {
    final total = duration ?? progress.duration;
    final left = total - progress.position;
    if (left > Duration.zero) return '${left.smartBinaryFormat} left';
  }
  return duration?.smartBinaryFormat;
}

/// A book or podcast in a list. The whole row opens the item; long-press
/// (and the ⋮ button, unless [compact]) opens its actions. [query] bolds the
/// matching part of the title.
class ItemListTile extends HookConsumerWidget {
  const ItemListTile({
    super.key,
    required this.item,
    this.query,
    this.compact = false,
    this.heroTagSuffix = 'list',
    this.leading,
    this.onOpened,
  });

  final ItemSummary item;
  final String? query;

  /// The live suggestions' variant: 48 dp cover, one secondary line, no ⋮
  /// (rows there move with every keystroke, so a second target per row is
  /// easy to hit wrongly).
  final bool compact;
  final String heroTagSuffix;

  /// Before the cover, e.g. a series sequence number.
  final Widget? leading;

  /// Called before the item page opens, e.g. to remember the search.
  final VoidCallback? onOpened;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final book = item is BookSummary ? item as BookSummary : null;
    final progress =
        ref.watch(itemProgressProvider(item.id)).value ?? book?.progress;
    final author = authorLine(item.authors);
    final listen = switch (item) {
      BookSummary(:final duration) => listenLine(duration, progress),
      PodcastSummary(:final numEpisodes) when numEpisodes > 0 =>
        '$numEpisodes episodes',
      _ => null,
    };
    final series = book?.series.firstOrNull;
    final seriesLine = series == null
        ? null
        : series.sequence == null
        ? series.name
        : '${series.name} #${series.sequence}';
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final largeText = MediaQuery.textScalerOf(context).scale(1) >= 1.3;
    final title = query == null
        ? TextSpan(text: item.title)
        : highlightMatch(item.title, query!);

    Future<void> open() async {
      await precacheItemPageCover(context, ref, item.id);
      if (!context.mounted) return;
      onOpened?.call();
      context.openItem(item.id, book: book, heroTagSuffix: heroTagSuffix);
    }

    void actions() => showItemActions(context, item);

    final lines = compact
        ? [
            [author, ?listen].where((s) => s.isNotEmpty).join(' · '),
          ]
        : [
            author,
            [?seriesLine, ?listen].join(' · '),
          ];

    return Semantics(
      button: true,
      label: [
        item.title,
        if (author.isNotEmpty) 'by $author',
        ?listen,
      ].join(', '),
      excludeSemantics: true,
      child: InkWell(
        onTap: open,
        onLongPress: actions,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: compact ? 64 : 72),
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: compact ? 16 : 4,
              top: 8,
              bottom: 8,
            ),
            child: Row(
              children: [
                ?leading,
                ItemCover(
                  id: item.id,
                  size: compact ? 48 : 56,
                  progress: progress,
                  heroTag:
                      HeroTagPrefixes.bookCover + item.id.value + heroTagSuffix,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          if (item.explicit) ...[
                            Icon(
                              Icons.explicit,
                              size: 16,
                              color: scheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Expanded(
                            child: Text.rich(
                              title,
                              maxLines: largeText ? 2 : 1,
                              overflow: TextOverflow.ellipsis,
                              style: compact
                                  ? theme.textTheme.titleSmall
                                  : theme.textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                      for (final line in lines)
                        if (line.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              line,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: secondary,
                            ),
                          ),
                    ],
                  ),
                ),
                if (!compact)
                  Semantics(
                    label: 'More options for ${item.title}',
                    child: IconButton(
                      tooltip: 'More options',
                      icon: const Icon(Icons.more_vert),
                      onPressed: actions,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
