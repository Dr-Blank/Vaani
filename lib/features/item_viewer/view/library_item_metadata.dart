import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/features/item_viewer/cached_book_details.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/extensions/model_conversions.dart';

class LibraryItemMetadata extends HookConsumerWidget {
  const LibraryItemMetadata({super.key, required this.id, this.cached});

  final String id;

  /// Shelf data shown until the full item arrives.
  final CachedBookDetails? cached;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(libraryItemProvider(id)).value;
    final book = item?.media.asBookExpanded;
    final itemBookMetadata = item?.media.metadata.asBookMetadataExpanded;

    // null means not known yet: a placeholder of the same height is shown
    final String? duration;
    final String? published;
    final String? size;
    final String? codec;
    final String? lengthTitle;
    if (book != null) {
      duration = book.duration.smartBinaryFormat;
      published =
          itemBookMetadata?.publishedDate ??
          itemBookMetadata?.publishedYear ??
          'Unknown';
      size = book.size.readableFileSize;
      codec =
          book.audioFiles.firstOrNull?.codec.toUpperCase() ?? 'Codec & Bitrate';
      lengthTitle = switch (itemBookMetadata?.abridged) {
        true => 'Abridged',
        false => 'Unabridged',
        _ => 'Length',
      };
    } else {
      final cached = this.cached;
      duration = cached?.duration.smartBinaryFormat;
      // a missing year in the shelf data may still come with the full item
      published = cached?.published;
      size = cached?.size.readableFileSize;
      codec = null;
      lengthTitle = null;
    }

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
              // values are, and long values ellipsize instead of overflowing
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
    if (text != null) {
      return Text(
        style: style,
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
    // an empty line of the same style keeps the exact text height, at any
    // text scale
    return Container(
      width: placeholderWidth,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(' ', style: style, maxLines: 1),
    );
  }
}
