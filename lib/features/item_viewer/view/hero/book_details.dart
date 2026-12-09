import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show BookSummary, ItemSummary, PodcastSummary;

/// Label for one series.
String seriesLabel(String name, String? sequence) =>
    sequence != null && sequence.isNotEmpty ? '#$sequence of $name' : name;

/// Title, subtitle, authors, narrators and series of [summary]; the shelf's
/// copy until the full item arrives, which carries the same fields, so the
/// text does not reflow when one replaces the other.
class BookDetails extends StatelessWidget {
  const BookDetails({super.key, required this.summary, this.heroTagSuffix});

  final ItemSummary? summary;
  final String? heroTagSuffix;

  @override
  Widget build(BuildContext context) {
    final summary = this.summary;
    final book = summary is BookSummary ? summary : null;
    final Iterable<String> authors = switch (summary) {
      BookSummary(:final authors) ||
      PodcastSummary(:final authors) => authors.map((a) => a.name),
      null => const [],
    };
    final Iterable<String> narrators = book?.narrators ?? const [];
    final Iterable<String> series = [
      for (final s in book?.series ?? const []) seriesLabel(s.name, s.sequence),
    ];

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BookTitle(
              title: summary?.title ?? '',
              subtitle: book?.subtitle,
              heroTagSuffix: heroTagSuffix,
            ),
            Container(
              margin: const EdgeInsets.only(top: 12),
              child: Column(
                children: [
                  _SubLabel(icon: FontAwesomeIcons.penNib, parts: authors),
                  _SubLabel(icon: Icons.record_voice_over, parts: narrators),
                  _SubLabel(icon: Icons.library_books_rounded, parts: series),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Title size follows the window: 32sp on a phone splits words in the narrow
/// column beside the cover, while desktop has room for it.
TextStyle? _titleStyle(BuildContext context) {
  final textTheme = Theme.of(context).textTheme;
  final width = MediaQuery.sizeOf(context).width;
  if (width >= 1000) return textTheme.headlineLarge;
  if (width >= 600) return textTheme.headlineMedium;
  return textTheme.headlineSmall;
}

class _BookTitle extends StatelessWidget {
  const _BookTitle({
    required this.title,
    required this.subtitle,
    required this.heroTagSuffix,
  });

  final String title;
  final String? subtitle;
  final String? heroTagSuffix;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final subtitle = this.subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag: HeroTagPrefixes.bookTitle + (heroTagSuffix ?? ''),
          child: Text(style: _titleStyle(context), title),
        ),
        if (subtitle != null && subtitle.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              style: themeData.textTheme.titleMedium?.copyWith(
                color: themeData.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
              subtitle,
            ),
          ),
      ],
    );
  }
}

/// One line of details with its icon; nothing when [parts] is empty.
class _SubLabel extends HookConsumerWidget {
  const _SubLabel({required this.icon, required this.parts});

  /// Either an [IconData] or a [FaIconData].
  final Object icon;
  final Iterable<String> parts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = parts.where((p) => p.isNotEmpty).join(', ');
    if (text.isEmpty) return const SizedBox.shrink();
    final themeData = Theme.of(context);
    final icon = this.icon;
    final useMaterialThemeOnItemPage = ref
        .watch(appSettingsProvider)
        .themeSettings
        .useMaterialThemeOnItemPage;
    final color = useMaterialThemeOnItemPage
        ? themeData.colorScheme.primary
        : themeData.colorScheme.onSurface.withValues(alpha: 0.75);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        // icon stays on the first line when the text wraps
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // centres the 16dp icon on the 20dp first line of titleSmall
            margin: const EdgeInsets.only(right: 8, top: 2),
            child: icon is FaIconData
                ? FaIcon(icon, size: 16, color: color)
                : Icon(icon as IconData, size: 16, color: color),
          ),
          Expanded(child: Text(style: themeData.textTheme.titleSmall, text)),
        ],
      ),
    );
  }
}
