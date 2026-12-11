import 'package:material_ui/material_ui.dart';

/// A section's title, with a count and "See all" when there is more. The
/// whole row is the target, never only the chevron or the title; with
/// nothing more to see it is plain text.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.count,
    this.onSeeAll,
    this.seeAllLabel,
    this.compact = false,
    this.trailing,
    this.seeAllText = true,
  });

  final String title;

  /// Shown after the title, e.g. "12" or "50+".
  final String? count;

  /// Opens the full list; null when the section shows everything.
  final VoidCallback? onSeeAll;

  /// For screen readers, e.g. "See all books".
  final String? seeAllLabel;

  /// The quieter style of the live suggestions.
  final bool compact;

  /// In place of "See all", e.g. a "Clear all" button.
  final Widget? trailing;

  /// False where a [SeeAllRow] ends the section: the row still opens the
  /// list, with only the chevron, so "See all" isn't said twice.
  final bool seeAllText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final titleStyle = compact
        ? theme.textTheme.titleSmall?.copyWith(color: scheme.onSurfaceVariant)
        : theme.textTheme.titleMedium;
    final tight = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // One flexible slot for title and count: a Flexible title beside
            // a Spacer would split the free space and leave a gap at the end.
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: titleStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (count case final count?) ...[
                    const SizedBox(width: 8),
                    Text(
                      count,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing case final trailing?)
              trailing
            else if (onSeeAll != null) ...[
              if (seeAllText && !tight)
                Text(
                  'See all',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              Icon(Icons.chevron_right, size: 20, color: scheme.primary),
            ],
          ],
        ),
      ),
    );
    if (onSeeAll == null || trailing != null) {
      return Semantics(header: true, child: row);
    }
    return Semantics(
      header: true,
      button: true,
      label: seeAllLabel,
      child: InkWell(onTap: onSeeAll, child: row),
    );
  }
}

/// A full-width "See all …" row at the end of a cut-short section, so a
/// listener who read to the bottom need not scroll back up.
class SeeAllRow extends StatelessWidget {
  const SeeAllRow({super.key, required this.label, required this.onTap});

  final InlineSpan label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text.rich(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
