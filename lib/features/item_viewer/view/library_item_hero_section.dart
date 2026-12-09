import 'package:flutter_animate/flutter_animate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/item_viewer/view/hero/book_cover.dart';
import 'package:vaani/features/item_viewer/view/hero/book_details.dart';
import 'package:vaani/features/item_viewer/view/hero/item_progress_bar.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani_domain/vaani_domain.dart' show BookSummary, ItemId;

/// Cover with progress, beside the title and people of the item. Shows what
/// the shelf knew until the full item arrives.
class LibraryItemHeroSection extends HookConsumerWidget {
  const LibraryItemHeroSection({
    super.key,
    required this.itemId,
    required this.extraMap,
  });

  final ItemId itemId;
  final LibraryItemExtras? extraMap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary =
        ref.watch(itemDetailsProvider(itemId)).value?.summary ?? extraMap?.book;
    final book = summary is BookSummary ? summary : null;
    final coverHeroTag =
        HeroTagPrefixes.bookCover +
        itemId.value +
        (extraMap?.heroTagSuffix ?? '');
    return SliverToBoxAdapter(
      // anything the cached shelf data could not predict grows in smoothly
      // instead of shoving the rest of the page down in one frame
      child: AnimatedSize(
        duration: 250.ms,
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: itemCoverWidth(context),
              child: Column(
                children: [
                  Hero(
                    tag: coverHeroTag,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: BookCover(itemId: itemId, heroTag: coverHeroTag),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 8.0,
                      right: 8.0,
                      left: 8.0,
                    ),
                    child: ItemProgressBar(
                      id: itemId,
                      duration: book?.duration,
                      fallback: book?.progress,
                    ),
                  ),
                ],
              ),
            ),
            BookDetails(
              summary: summary,
              heroTagSuffix: extraMap?.heroTagSuffix,
            ),
          ],
        ),
      ),
    );
  }
}
