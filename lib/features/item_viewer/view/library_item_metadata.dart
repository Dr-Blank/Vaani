import 'dart:math';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show BookDetail, BookSummary, ItemDetail, ItemId;

/// Stand-ins for what a loaded book's server does not know, one list per
/// field; the row shows one of each that fits its column.
typedef MetadataQuips = ({
  List<String> length,
  List<String> size,
  List<String> format,
  List<String> published,
});

const MetadataQuips _defaultQuips = (
  length: Quips.unknownLength,
  size: Quips.unknownSize,
  format: Quips.unknownFormat,
  published: Quips.unknownPublished,
);

/// What the metadata row knows; a null text is unknown. Unknown before
/// [loaded] shows a placeholder, after it a quip.
typedef MetadataTexts = ({
  bool loaded,
  String? lengthTitle,
  String? duration,
  String? published,
  String? codec,
  String? size,
});

/// What the metadata row knows of [detail], or of the shelf's [cached] copy
/// until it arrives.
MetadataTexts metadataTexts(ItemDetail? detail, BookSummary? cached) {
  if (detail case BookDetail(:final book)) {
    final codec = detail.tracks
        .map((t) => t.codec)
        .firstWhere((c) => c != null, orElse: () => null);
    return (
      loaded: true,
      lengthTitle: detail.abridged ? 'Abridged' : 'Unabridged',
      duration: book.duration?.smartBinaryFormat,
      published: _date(detail.publishedDate) ?? detail.publishedYear,
      codec: codec?.toUpperCase(),
      size: detail.mediaSize?.readableFileSize,
    );
  }
  return (
    loaded: false,
    lengthTitle: null,
    duration: cached?.duration?.smartBinaryFormat,
    published: null,
    codec: null,
    size: null,
  );
}

/// `yyyy-mm-dd`, as servers send published dates.
String? _date(DateTime? date) => date?.toIso8601String().substring(0, 10);

/// A text of the row, and whether it is a quip.
typedef _Shown = ({String text, bool quip});

const _dividerWidth = 16.0;

class LibraryItemMetadata extends HookConsumerWidget {
  const LibraryItemMetadata({
    super.key,
    required this.id,
    this.cached,
    this.quips = _defaultQuips,
    this.random,
  });

  final ItemId id;

  /// Shelf data shown until the full item arrives.
  final BookSummary? cached;

  final MetadataQuips quips;

  /// Picks the quips; a fresh one when null.
  final Random? random;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // one roll per field, kept so a quip changes only with the room it has
    final rolls = useMemoized(() {
      final r = random ?? Random();
      return (
        length: r.nextDouble(),
        size: r.nextDouble(),
        format: r.nextDouble(),
        published: r.nextDouble(),
      );
    }, [random]);
    final texts = metadataTexts(
      ref.watch(itemDetailsProvider(id)).value,
      cached,
    );
    final theme = Theme.of(context);
    final valueStyle = theme.textTheme.titleMedium?.copyWith(
      color: theme.colorScheme.onSurface.withValues(alpha: 0.90),
    );
    final titleStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columnWidth = (constraints.maxWidth - 2 * _dividerWidth) / 3;
          final scaler = MediaQuery.textScalerOf(context);
          final direction = Directionality.of(context);

          _Shown? shown(
            String? known,
            List<String> quips,
            double roll,
            TextStyle? style,
          ) {
            if (known != null) return (text: known, quip: false);
            if (!texts.loaded) return null;
            final quip = pickFittingQuip(
              quips,
              roll: roll,
              maxWidth: columnWidth,
              width: (q) => _textWidth(q, _quipStyle(style), scaler, direction),
            );
            return (text: quip, quip: true);
          }

          final lengthTitle = texts.lengthTitle;
          final children = [
            // duration of the book
            _MetadataItem(
              title: lengthTitle == null
                  ? null
                  : (text: lengthTitle, quip: false),
              value: shown(
                texts.duration,
                quips.length,
                rolls.length,
                valueStyle,
              ),
              titleStyle: titleStyle,
              valueStyle: valueStyle,
            ),
            _MetadataItem(
              title: (text: 'Published', quip: false),
              value: shown(
                texts.published,
                quips.published,
                rolls.published,
                valueStyle,
              ),
              titleStyle: titleStyle,
              valueStyle: valueStyle,
            ),
            _MetadataItem(
              title: shown(texts.codec, quips.format, rolls.format, titleStyle),
              value: shown(texts.size, quips.size, rolls.size, valueStyle),
              titleStyle: titleStyle,
              valueStyle: valueStyle,
            ),
          ];
          return IntrinsicHeight(
            child: Row(
              // alternate between metadata and vertical divider
              children: List.generate(children.length * 2 - 1, (index) {
                if (index.isEven) {
                  // equal columns keep the dividers in fixed places whatever
                  // the values are
                  return Expanded(child: children[index ~/ 2]);
                }
                return VerticalDivider(
                  width: _dividerWidth,
                  indent: 6,
                  endIndent: 6,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}

/// Quips are in italic, so they read as jokes, not data.
TextStyle? _quipStyle(TextStyle? style) =>
    (style ?? const TextStyle()).copyWith(fontStyle: FontStyle.italic);

double _textWidth(
  String text,
  TextStyle? style,
  TextScaler scaler,
  TextDirection direction,
) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: direction,
    textScaler: scaler,
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// key-value pair to display as column; a null part is not known yet and
/// shows a placeholder one line tall
class _MetadataItem extends StatelessWidget {
  const _MetadataItem({
    required this.title,
    required this.value,
    required this.titleStyle,
    required this.valueStyle,
  });

  final _Shown? title;
  final _Shown? value;
  final TextStyle? titleStyle;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _line(context, value, valueStyle, placeholderWidth: 56),
        _line(context, title, titleStyle, placeholderWidth: 40),
      ],
    );
  }

  Widget _line(
    BuildContext context,
    _Shown? shown,
    TextStyle? style, {
    required double placeholderWidth,
  }) {
    // a blank line of the same style keeps the exact text height, at any
    // text scale, whether the text is there, shrunk, or still loading
    final blank = Text(' ', style: style, maxLines: 1);
    if (shown != null) {
      // long texts shrink to fit the column instead of being cut off
      return Stack(
        alignment: Alignment.center,
        children: [
          blank,
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              shown.text,
              style: shown.quip ? _quipStyle(style) : style,
              maxLines: 1,
            ),
          ),
        ],
      );
    }
    return Container(
      width: placeholderWidth,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: blank,
    );
  }
}
