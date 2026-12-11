import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Scrolled past this, the header's name is out of sight.
const _nameGoneAt = 160.0;

/// The pinned bar of a page with an [EntityHeader]. The header already
/// shows [name] large, so the bar shows it only once that has scrolled away.
class EntityAppBar extends StatelessWidget {
  const EntityAppBar({super.key, required this.name, this.actions});

  final String name;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) =>
      SliverAppBar(pinned: true, title: _ScrolledTitle(name), actions: actions);
}

class _ScrolledTitle extends HookWidget {
  const _ScrolledTitle(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    final position = Scrollable.maybeOf(context)?.position;
    final shown = useListenableSelector(
      position,
      () => position != null && position.pixels > _nameGoneAt,
    );
    return AnimatedOpacity(
      opacity: shown ? 1 : 0,
      duration: const Duration(milliseconds: 150),
      child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}

/// The top of an author, series, narrator, genre or tag page: media, the
/// name, a stats line, then anything else ([below]). Centred on phones,
/// beside the media on wider screens.
class EntityHeader extends StatelessWidget {
  const EntityHeader({
    super.key,
    required this.media,
    required this.name,
    this.stats,
    this.below = const [],
  });

  final Widget media;
  final String name;
  final String? stats;
  final List<Widget> below;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final text = [
      Text(
        name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: wide ? TextAlign.start : TextAlign.center,
        style: theme.textTheme.headlineSmall,
      ),
      if (stats case final stats?) ...[
        const SizedBox(height: 4),
        Text(
          stats,
          textAlign: wide ? TextAlign.start : TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 24 : 16, 8, wide ? 24 : 16, 8),
      child: Column(
        crossAxisAlignment: wide
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.stretch,
        children: [
          if (wide)
            Row(
              children: [
                media,
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: text,
                  ),
                ),
              ],
            )
          else ...[
            Center(child: media),
            const SizedBox(height: 16),
            ...text,
          ],
          ...below,
        ],
      ),
    );
  }
}
