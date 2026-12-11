import 'package:flutter/rendering.dart'
    show SliverConstraints, SliverGridLayout, SliverGridRegularTileLayout;
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/text/line_height.dart';
import 'package:vaani/shared/widgets/item_actions_menu.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani/shared/widgets/item_list_tile.dart' show authorLine;
import 'package:vaani_domain/vaani_domain.dart';

/// Grids of items: tiles about this wide, as many columns as fit.
const itemGridExtent = 180.0;

/// A book or podcast in a grid: the square cover with its progress, title,
/// author. Tap opens it; long-press opens its actions.
class ItemGridTile extends HookConsumerWidget {
  const ItemGridTile({
    super.key,
    required this.item,
    this.heroTagSuffix = 'grid',
    this.badge,
    this.onOpened,
  });

  final ItemSummary item;
  final String heroTagSuffix;

  /// Over the cover's top left, e.g. a series sequence.
  final String? badge;
  final VoidCallback? onOpened;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final book = item is BookSummary ? item as BookSummary : null;
    final progress =
        ref.watch(itemProgressProvider(item.id)).value ?? book?.progress;
    final author = authorLine(item.authors);
    return Semantics(
      button: true,
      label: [item.title, if (author.isNotEmpty) 'by $author'].join(', '),
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          await precacheItemPageCover(context, ref, item.id);
          if (!context.mounted) return;
          onOpened?.call();
          context.openItem(item.id, book: book, heroTagSuffix: heroTagSuffix);
        },
        onLongPress: () => showItemActions(context, item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ItemCover(
                  id: item.id,
                  size: null,
                  progress: progress,
                  heroTag:
                      HeroTagPrefixes.bookCover + item.id.value + heroTagSuffix,
                ),
                if (badge case final badge?)
                  Positioned(
                    left: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badge,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyLarge,
            ),
            if (author.isNotEmpty)
              Text(
                author,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A grid delegate for [ItemGridTile]s: cells as tall as the square cover
/// plus the gap, two title lines and an author line at the current text
/// size. The text needs the same height in a narrow column as in a wide one,
/// so it is added to the width, not scaled with it.
SliverGridDelegate itemGridDelegate(BuildContext context) {
  final theme = Theme.of(context).textTheme;
  double line(TextStyle? style) => lineHeight(context, style);
  return _CoverGridDelegate(
    textExtent: 8 + 2 * line(theme.bodyLarge) + line(theme.bodySmall) + 2,
  );
}

class _CoverGridDelegate extends SliverGridDelegate {
  const _CoverGridDelegate({required this.textExtent});

  final double textExtent;

  static const _crossSpacing = 12.0;
  static const _mainSpacing = 16.0;

  @override
  SliverGridLayout getLayout(SliverConstraints constraints) {
    final width = constraints.crossAxisExtent;
    final columns = ((width + _crossSpacing) / (itemGridExtent + _crossSpacing))
        .ceil()
        .clamp(1, 1 << 16);
    final cell = (width - _crossSpacing * (columns - 1)) / columns;
    final height = cell + textExtent;
    return SliverGridRegularTileLayout(
      crossAxisCount: columns,
      mainAxisStride: height + _mainSpacing,
      crossAxisStride: cell + _crossSpacing,
      childMainAxisExtent: height,
      childCrossAxisExtent: cell,
      reverseCrossAxis: axisDirectionIsReversed(constraints.crossAxisDirection),
    );
  }

  @override
  bool shouldRelayout(_CoverGridDelegate oldDelegate) =>
      oldDelegate.textExtent != textExtent;
}
