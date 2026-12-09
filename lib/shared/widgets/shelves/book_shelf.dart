import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart' show Shimmer;
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/view/actions/play_button.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/shared/widgets/shelves/home_shelf.dart';
import 'package:vaani/theme/providers/theme_from_cover_provider.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani_domain/vaani_domain.dart'
    show BookSummary, ItemId, ItemShelf, Progress;

/// A shelf that displays books on the home page
class BookHomeShelf extends HookConsumerWidget {
  const BookHomeShelf({
    super.key,
    required this.shelf,
    required this.title,
    this.showPlayButton = false,
  });

  final String title;
  final ItemShelf shelf;
  final bool showPlayButton;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SimpleHomeShelf(
      title: title,
      children: [
        for (final item in shelf.entries)
          if (item case final BookSummary book)
            BookOnShelf(
              item: book,
              key: ValueKey(shelf.id + book.id.value),
              heroTagSuffix: shelf.id,
              showPlayButton: showPlayButton,
            ),
      ],
    );
  }
}

// a widget to display a item on the shelf
class BookOnShelf extends HookConsumerWidget {
  const BookOnShelf({
    super.key,
    required this.item,
    this.heroTagSuffix = '',
    this.showPlayButton = true,
  });

  final BookSummary item;

  /// whether to show the play button on the book cover
  final bool showPlayButton;

  /// makes the hero tag unique
  final String heroTagSuffix;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = item.id.value;
    final coverImage = ref.watch(coverImageProvider(item.id));
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = min(constraints.maxHeight, 500);
        final width = height * 0.75;
        Future<void> handleTapOnBook() async {
          // The item page decodes the cover at its own size; until that is
          // done it has no size, so the hero would fly to an empty box.
          final bytes = coverImage.value;
          if (bytes != null && bytes.isNotEmpty) {
            await precacheImage(itemCoverImage(context, bytes), context);
          }
          if (!context.mounted) return;
          context.pushNamed(
            Routes.libraryItem.name,
            pathParameters: {Routes.libraryItem.pathParamName!: id},
            extra: LibraryItemExtras(book: item, heroTagSuffix: heroTagSuffix),
          );
        }

        return SizedBox(
          width: width,
          child: InkWell(
            onTap: handleTapOnBook,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 8.0,
                right: 4.0,
                left: 4.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // the cover image of the book
                  // take up remaining space hence the expanded
                  Expanded(
                    child: Center(
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Hero(
                            tag: HeroTagPrefixes.bookCover + id + heroTagSuffix,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: coverImage.when(
                                  data: (image) {
                                    // return const BookCoverSkeleton();
                                    if (image.isEmpty) {
                                      return const Icon(Icons.error);
                                    }
                                    var imageWidget = Image.memory(
                                      image,
                                      fit: BoxFit.fill,
                                      cacheWidth:
                                          (height *
                                                  1.2 *
                                                  MediaQuery.of(context)
                                                      .devicePixelRatio)
                                              .round(),
                                    );
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimaryContainer,
                                      ),
                                      child: imageWidget,
                                    );
                                  },
                                  loading: () {
                                    return const Center(
                                      child: BookCoverSkeleton(),
                                    );
                                  },
                                  error: (error, stack) {
                                    return const Icon(Icons.error);
                                  },
                                ),
                              ),
                            ),
                          ),
                          // a play button on the book cover
                          if (showPlayButton)
                            _BookOnShelfPlayButton(
                              libraryItemId: item.id,
                              shelfProgress: item.progress,
                            ),
                        ],
                      ),
                    ),
                  ),
                  // the title and author of the book
                  // AutoScrollText(
                  Hero(
                    tag: HeroTagPrefixes.bookTitle + id + heroTagSuffix,
                    child: Text(
                      item.title,
                      // mode: AutoScrollTextMode.bouncing,
                      // curve: Curves.easeInOut,
                      // velocity: const Velocity(pixelsPerSecond: Offset(15, 0)),
                      // delayBefore: const Duration(seconds: 2),
                      // pauseBetween: const Duration(seconds: 2),
                      // numberOfReps: 15,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Hero(
                    tag: HeroTagPrefixes.authorName + id + heroTagSuffix,
                    child: Text(
                      item.authors.map((a) => a.name).join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BookOnShelfPlayButton extends HookConsumerWidget {
  const _BookOnShelfPlayButton({
    required this.libraryItemId,
    this.shelfProgress,
  });

  /// the id of the library item of the book
  final ItemId libraryItemId;

  /// Progress that came with the shelf, used until this device has its own.
  final Progress? shelfProgress;

  String getPlayTooltip({
    required bool isCurrentBookSetInPlayer,
    required bool isPlayingThisBook,
    required bool isBookCompleted,
    required bool hasProgress,
  }) {
    if (isCurrentBookSetInPlayer) {
      return isPlayingThisBook ? 'Pause' : 'Resume';
    }

    if (isBookCompleted) {
      return 'Listen again';
    }

    if (hasProgress) {
      return 'Continue listening';
    }

    return 'Start listening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audiobookPlayerProvider);
    final isCurrentBookSetInPlayer =
        player.book?.libraryItemId == libraryItemId.value;
    final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;

    // the same progress the item page shows
    final userProgress =
        ref.watch(itemProgressProvider(libraryItemId)).value ?? shelfProgress;
    final isBookCompleted = userProgress?.isFinished ?? false;
    final playTooltip = getPlayTooltip(
      isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
      isPlayingThisBook: isPlayingThisBook,
      isBookCompleted: isBookCompleted,
      hasProgress: (userProgress?.fraction ?? 0) > 0,
    );

    const size = 40.0;

    // if there is user progress for this book show a circular progress indicator around the play button
    var strokeWidth = size / 8;

    final useMaterialThemeOnItemPage = ref
        .watch(appSettingsProvider)
        .themeSettings
        .useMaterialThemeOnItemPage;

    AsyncValue<ColorScheme?> coverColorScheme = const AsyncValue.loading();
    if (useMaterialThemeOnItemPage && isCurrentBookSetInPlayer) {
      coverColorScheme = ref.watch(
        themeOfLibraryItemProvider(
          libraryItemId,
          brightness: Theme.of(context).brightness,
        ),
      );
    }

    return Theme(
      // if current book is set in player, get theme from the cover image
      data: ThemeData(
        colorScheme: coverColorScheme.value ?? Theme.of(context).colorScheme,
      ),
      child: Padding(
        padding: EdgeInsets.all(strokeWidth / 2 + 2),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // the circular progress indicator
            if (userProgress != null)
              SizedBox(
                width: size,
                height: size,
                child: CircularProgressIndicator(
                  value: userProgress.fraction,
                  strokeWidth: strokeWidth,
                  backgroundColor: Theme.of(context).colorScheme.onPrimary
                      .withValues(alpha: 0.8),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),

            // the play button
            IconButton(
              tooltip: playTooltip,
              color: Theme.of(context).colorScheme.primary,
              style: ButtonStyle(
                padding: WidgetStateProperty.all(EdgeInsets.zero),
                minimumSize: WidgetStateProperty.all(const Size(size, size)),
                backgroundColor: WidgetStateProperty.all(
                  Theme.of(context).colorScheme.onPrimary
                      .withValues(alpha: 0.9),
                ),
              ),
              onPressed: () => playOrPauseItem(
                ProviderScope.containerOf(context, listen: false),
                libraryItemId,
                startAt: userProgress?.position,
              ),
              icon: Hero(
                tag:
                    HeroTagPrefixes.libraryItemPlayButton + libraryItemId.value,
                child: DynamicItemPlayIcon(
                  isBookCompleted: isBookCompleted,
                  isPlayingThisBook: isPlayingThisBook,
                  isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// a skeleton for the book cover
class BookCoverSkeleton extends StatelessWidget {
  const BookCoverSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: SizedBox(
        width: 150,
        child: Shimmer.fromColors(
          baseColor: Theme.of(context).colorScheme.surface
              .withValues(alpha: 0.3),
          highlightColor: Theme.of(context).colorScheme.onSurface
              .withValues(alpha: 0.1),
          child: Container(color: Theme.of(context).colorScheme.surface),
        ),
      ),
    );
  }
}
