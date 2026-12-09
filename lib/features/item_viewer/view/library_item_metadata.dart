import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show BookDetail, BookSummary, ItemDetail, ItemId;

/// Stand-ins for what a loaded book's server does not know.
typedef MetadataQuips = ({
  String length,
  String size,
  String format,
  String published,
});

/// Texts of the metadata row; a null one is not known yet.
typedef MetadataTexts = ({
  String? lengthTitle,
  String? duration,
  String? published,
  String? codec,
  String? size,
});

/// What the metadata row shows for [detail], or for the shelf's [cached]
/// copy until it arrives. Once loaded, [quips] fill what the server lacks.
MetadataTexts metadataTexts(
  ItemDetail? detail,
  BookSummary? cached,
  MetadataQuips quips,
) {
  if (detail case BookDetail(:final book)) {
    final codec = detail.tracks
        .map((t) => t.codec)
        .firstWhere((c) => c != null, orElse: () => null);
    return (
      lengthTitle: detail.abridged ? 'Abridged' : 'Unabridged',
      duration: book.duration?.smartBinaryFormat ?? quips.length,
      published:
          _date(detail.publishedDate) ??
          detail.publishedYear ??
          quips.published,
      codec: codec?.toUpperCase() ?? quips.format,
      size: detail.mediaSize?.readableFileSize ?? quips.size,
    );
  }
  return (
    lengthTitle: null,
    duration: cached?.duration?.smartBinaryFormat,
    published: null,
    codec: null,
    size: null,
  );
}

/// `yyyy-mm-dd`, as servers send published dates.
String? _date(DateTime? date) => date?.toIso8601String().substring(0, 10);

class LibraryItemMetadata extends HookConsumerWidget {
  const LibraryItemMetadata({
    super.key,
    required this.id,
    this.cached,
    this.quips,
  });

  final ItemId id;

  /// Shelf data shown until the full item arrives.
  final BookSummary? cached;

  /// Picked at random from [Quips] when null.
  final MetadataQuips? quips;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picked = (
      length: useQuip(Quips.unknownLength),
      size: useQuip(Quips.unknownSize),
      format: useQuip(Quips.unknownFormat),
      published: useQuip(Quips.unknownPublished),
    );
    final (:lengthTitle, :duration, :published, :codec, :size) = metadataTexts(
      ref.watch(itemDetailsProvider(id)).value,
      cached,
      quips ?? picked,
    );

    final children = [
      // duration of the book
      _MetadataItem(title: lengthTitle, value: duration),
      _MetadataItem(title: 'Published', value: published),
      _MetadataItem(title: codec, value: size),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: IntrinsicHeight(
        child: Row(
          // alternate between metadata and vertical divider
          children: List.generate(children.length * 2 - 1, (index) {
            if (index.isEven) {
              // equal columns keep the dividers in fixed places whatever the
              // values are
              return Expanded(child: children[index ~/ 2]);
            }
            return VerticalDivider(
              indent: 6,
              endIndent: 6,
              color: Theme.of(context).colorScheme.onSurface
                  .withValues(alpha: 0.6),
            );
          }),
        ),
      ),
    );
  }
}

/// key-value pair to display as column; a null part is not known yet and
/// shows a placeholder one line tall
class _MetadataItem extends StatelessWidget {
  const _MetadataItem({required this.title, required this.value});

  final String? title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _line(
          context,
          value,
          themeData.textTheme.titleMedium?.copyWith(
            color: themeData.colorScheme.onSurface.withValues(alpha: 0.90),
          ),
          placeholderWidth: 56,
        ),
        _line(
          context,
          title,
          themeData.textTheme.bodySmall?.copyWith(
            color: themeData.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
          placeholderWidth: 40,
        ),
      ],
    );
  }

  Widget _line(
    BuildContext context,
    String? text,
    TextStyle? style, {
    required double placeholderWidth,
  }) {
    // a blank line of the same style keeps the exact text height, at any
    // text scale, whether the text is there, shrunk, or still loading
    final blank = Text(' ', style: style, maxLines: 1);
    if (text != null) {
      // long texts shrink to fit the column instead of being cut off
      return Stack(
        alignment: Alignment.center,
        children: [
          blank,
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(text, style: style, maxLines: 1),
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
