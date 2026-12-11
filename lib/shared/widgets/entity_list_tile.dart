import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// "1 book", "12 books"; null for none, which says nothing worth a line.
String? bookCount(int count) => switch (count) {
  <= 0 => null,
  1 => '1 book',
  _ => '$count books',
};

/// An author, series, narrator, tag or genre in a list: media, name (with
/// the [query] in bold), one secondary line. The whole row is the target.
class EntityListTile extends StatelessWidget {
  const EntityListTile({
    super.key,
    required this.leading,
    required this.name,
    this.secondary,
    this.query,
    this.compact = false,
    this.chevron = false,
    required this.onTap,
    this.leadingHero,
  });

  final Widget leading;
  final String name;

  /// Tag under which [leading] flies to the page the row opens.
  final Object? leadingHero;
  final String? secondary;
  final String? query;
  final bool compact;

  /// For rows that open a list of their own (list pages).
  final bool chevron;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      button: true,
      label: [name, ?secondary].join(', '),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: compact ? 64 : 72),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                if (leadingHero case final tag?)
                  Hero(tag: tag, child: leading)
                else
                  leading,
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        query == null
                            ? TextSpan(text: name)
                            : highlightMatch(name, query!),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: compact
                            ? theme.textTheme.titleSmall
                            : theme.textTheme.bodyLarge,
                      ),
                      if (secondary case final secondary?)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            secondary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (chevron)
                  Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// An icon in a tinted disc, for tags and genres.
class IconDisc extends StatelessWidget {
  const IconDisc({super.key, required this.icon, this.size = 40});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.55, color: scheme.onSecondaryContainer),
    );
  }
}

/// A series as up to three covers fanned out, the back ones shaded.
class SeriesCoverStack extends ConsumerWidget {
  const SeriesCoverStack({
    super.key,
    required this.books,
    required this.size,
    this.fan = 0,
  });

  /// The series' books, in order; the first is in front.
  final List<ItemId> books;
  final double size;

  /// 0 stacked, 1 the back covers swung out like a hand of cards.
  final double fan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final shown = books.take(3).toList();
    final offset = size * (size > 64 ? 0.075 : 0.083);
    final cover = size - offset * 2;
    if (shown.isEmpty) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(size <= 64 ? 8 : 12),
        ),
        child: Icon(
          Icons.collections_bookmark_outlined,
          size: size * 0.4,
          color: scheme.onSurfaceVariant,
        ),
      );
    }
    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          for (var i = shown.length - 1; i >= 0; i--)
            Positioned(
              left: offset * i,
              top: offset * (2 - i),
              child: Transform.rotate(
                angle: fan * 0.09 * i,
                alignment: Alignment.bottomLeft,
                child: Stack(
                  children: [
                    ItemCover(id: shown[i], size: cover),
                    if (i > 0)
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.scrim.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(
                              cover <= 64 ? 8 : 12,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
