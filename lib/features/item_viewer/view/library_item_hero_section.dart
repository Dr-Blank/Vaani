import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/api/image_provider.dart';
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/cached_book_details.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/main.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/extensions/model_conversions.dart';
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';
import 'package:vaani/shared/widgets/shelves/book_shelf.dart';
import 'package:vaani/theme/providers/theme_from_cover_provider.dart';

class LibraryItemHeroSection extends HookConsumerWidget {
  const LibraryItemHeroSection({
    super.key,
    required this.itemId,
    required this.extraMap,
  });

  final String itemId;
  final LibraryItemExtras? extraMap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coverHeroTag =
        HeroTagPrefixes.bookCover + itemId + (extraMap?.heroTagSuffix ?? '');
    return SliverToBoxAdapter(
      // anything the cached shelf data could not predict grows in smoothly
      // instead of shoving the rest of the page down in one frame
      child: AnimatedSize(
        duration: 250.ms,
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: _heroRow(context, coverHeroTag),
      ),
    );
  }

  Widget _heroRow(BuildContext context, String coverHeroTag) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // book cover
        SizedBox(
          width: itemCoverWidth(context),
          child: Column(
            children: [
              Hero(
                tag: coverHeroTag,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: _BookCover(itemId: itemId, heroTag: coverHeroTag),
                ),
              ),
              // a progress bar
              Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 8.0, left: 8.0),
                child: _LibraryItemProgressIndicator(id: itemId),
              ),
            ],
          ),
        ),
        // book details
        _BookDetails(id: itemId, extraMap: extraMap),
      ],
    );
  }
}

class _BookDetails extends HookConsumerWidget {
  const _BookDetails({required this.id, this.extraMap});

  final String id;
  final LibraryItemExtras? extraMap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemFromApi = ref.watch(libraryItemProvider(id));

    final itemBookMetadata =
        itemFromApi.value?.media.metadata.asBookMetadataExpanded;
    final cached = CachedBookDetails.from(extraMap?.book);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _BookTitle(
              extraMap: extraMap,
              itemBookMetadata: itemBookMetadata,
              cachedSubtitle: cached?.subtitle,
            ),
            Container(
              margin: const EdgeInsets.only(top: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // authors info if available
                  _BookAuthors(
                    itemBookMetadata: itemBookMetadata,
                    cachedAuthorName: cached?.authorName,
                  ),
                  // narrators info if available
                  _BookNarrators(
                    itemBookMetadata: itemBookMetadata,
                    cachedNarratorName: cached?.narratorName,
                  ),
                  // series info if available
                  _BookSeries(
                    itemBookMetadata: itemBookMetadata,
                    cachedSeriesName: cached?.seriesName,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LibraryItemProgressIndicator extends HookConsumerWidget {
  const _LibraryItemProgressIndicator({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audiobookPlayerProvider);
    final libraryItem = ref.watch(libraryItemProvider(id)).value;
    // the user's progress list is usually loaded already, so the bar can take
    // its space before the item arrives instead of popping in afterwards
    final cachedProgress = ref
        .watch(meProvider)
        .value
        ?.mediaProgress
        ?.firstWhereOrNull((p) => p.libraryItemId == id);

    if (libraryItem == null) {
      if (cachedProgress == null) {
        return const SizedBox.shrink();
      }
      return _ProgressBar(
        progress: cachedProgress.progress ?? 0,
        remainingTime: cachedProgress.duration - cachedProgress.currentTime,
      );
    }

    final mediaProgress = libraryItem.userMediaProgress;
    if (mediaProgress == null && player.book?.libraryItemId != libraryItem.id) {
      return const SizedBox.shrink();
    }

    double progress;
    Duration remainingTime;
    if (player.book?.libraryItemId == libraryItem.id) {
      // final positionStream = useStream(player.slowPositionStream);
      progress =
          (player.positionInBook).inSeconds /
          libraryItem.media.asBookExpanded.duration.inSeconds;
      remainingTime =
          libraryItem.media.asBookExpanded.duration - player.positionInBook;
    } else {
      progress = mediaProgress?.progress ?? 0;
      remainingTime =
          (libraryItem.media.asBookExpanded.duration -
          mediaProgress!.currentTime);
    }

    return _ProgressBar(progress: progress, remainingTime: remainingTime);
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress, required this.remainingTime});

  final double progress;
  final Duration remainingTime;

  @override
  Widget build(BuildContext context) {
    final progressInPercent = progress * 100;

    return Tooltip(
      message: 'Progress: ${progressInPercent.toStringAsFixed(2)}%',
      waitDuration: 200.ms,
      child: Column(
        children: [
          // % progress
          // Text(
          //   // only show 2 decimal places
          //   '${(progressInPercent).toStringAsFixed(
          //     progressInPercent < 10 ? 1 : 0,
          //   )}% completed',
          //   style: Theme.of(context).textTheme.bodySmall,
          // ),

          // progress indicator
          LinearProgressIndicator(
            value: progress.clamp(0.03, 1),
            borderRadius: BorderRadius.circular(8),
            semanticsLabel: 'Book progress',
            semanticsValue: '${progressInPercent.toStringAsFixed(2)}%',
          ),
          const SizedBox.square(dimension: 4.0),
          // time remaining
          Text(
            // only show 2 decimal places
            '${remainingTime.smartBinaryFormat} left',

            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface
                  .withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroSectionSubLabelWithIcon extends HookConsumerWidget {
  const _HeroSectionSubLabelWithIcon({required this.icon, required this.text});

  /// Either an [IconData] or a [FaIconData].
  final Object icon;
  final Widget text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          Expanded(child: text),
        ],
      ),
    );
  }
}

class _BookSeries extends StatelessWidget {
  const _BookSeries({
    required this.itemBookMetadata,
    required this.cachedSeriesName,
  });

  final shelfsdk.BookMetadataExpanded? itemBookMetadata;
  final String? cachedSeriesName;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    String generateSeriesString() {
      final series = (itemBookMetadata)?.series ?? <shelfsdk.SeriesSequence>[];
      if (series.isEmpty) {
        return cachedSeriesName ?? '';
      }
      return series
          .map(
            (e) => switch (e) {
              shelfsdk.SeriesSequence(:final name, :final sequence) =>
                seriesLabel(name, sequence),
              _ => '',
            },
          )
          .where((label) => label.isNotEmpty)
          .join(', ');
    }

    return generateSeriesString() == ''
        ? const SizedBox.shrink()
        : _HeroSectionSubLabelWithIcon(
            icon: Icons.library_books_rounded,
            text: Text(
              style: themeData.textTheme.titleSmall,
              generateSeriesString(),
            ),
          );
  }
}

class _BookNarrators extends StatelessWidget {
  const _BookNarrators({
    required this.itemBookMetadata,
    required this.cachedNarratorName,
  });

  final shelfsdk.BookMetadataExpanded? itemBookMetadata;
  final String? cachedNarratorName;

  @override
  Widget build(BuildContext context) {
    String generateNarratorsString() {
      final narrators = (itemBookMetadata)?.narrators ?? [];
      if (narrators.isEmpty) {
        return cachedNarratorName ?? '';
      }
      return narrators.join(', ');
    }

    final themeData = Theme.of(context);

    return generateNarratorsString() == ''
        ? const SizedBox.shrink()
        : _HeroSectionSubLabelWithIcon(
            icon: Icons.record_voice_over,
            text: Text(
              style: themeData.textTheme.titleSmall,
              generateNarratorsString(),
            ),
          );
  }
}

class _BookCover extends HookConsumerWidget {
  const _BookCover({required this.itemId, required this.heroTag});

  final String itemId;
  final String heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coverImage = ref.watch(coverImageProvider(itemId));
    final themeData = Theme.of(context);
    // final item = ref.watch(libraryItemProvider(itemId));
    final themeSettings = ref.watch(appSettingsProvider).themeSettings;

    ColorScheme? coverColorScheme;
    if (themeSettings.useMaterialThemeOnItemPage) {
      coverColorScheme = ref
          .watch(
            themeOfLibraryItemProvider(
              itemId,
              brightness: Theme.of(context).brightness,
              highContrast:
                  themeSettings.highContrast ||
                  MediaQuery.of(context).highContrast,
            ),
          )
          .value;
    }

    return ThemeSwitcher(
      builder: (context) {
        // change theme after 2 seconds
        if (themeSettings.useMaterialThemeOnItemPage) {
          Future.delayed(150.ms, () {
            if (!context.mounted) return;
            try {
              ThemeSwitcher.of(context).changeTheme(
                theme: coverColorScheme != null
                    ? ThemeData.from(
                        colorScheme: coverColorScheme,
                        textTheme: themeData.textTheme,
                      )
                    : themeData,
              );
            } catch (e) {
              appLogger.severe('Error changing theme: $e');
            }
          });
        }
        return coverImage.when(
          data: (image) {
            // return const BookCoverSkeleton();
            if (image.isEmpty) {
              return const Icon(Icons.error);
            }

            return GestureDetector(
              onTap: () =>
                  CoverViewer.open(context, bytes: image, heroTag: heroTag),
              child: Image(
                image: itemCoverImage(context, image),
                fit: BoxFit.cover,
              ),
            );
          },
          loading: () {
            return const Center(child: BookCoverSkeleton());
          },
          error: (error, stack) {
            return const Center(child: Icon(Icons.error));
          },
        );
      },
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
    required this.extraMap,
    required this.itemBookMetadata,
    required this.cachedSubtitle,
  });

  final LibraryItemExtras? extraMap;
  final shelfsdk.BookMetadataExpanded? itemBookMetadata;
  final String? cachedSubtitle;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final subtitle = itemBookMetadata != null
        ? itemBookMetadata?.subtitle
        : cachedSubtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag:
              HeroTagPrefixes.bookTitle +
              // itemId +
              (extraMap?.heroTagSuffix ?? ''),
          child: Text(
            // mode: AutoScrollTextMode.bouncing,
            // curve: Curves.fastEaseInToSlowEaseOut,
            // velocity: const Velocity(pixelsPerSecond: Offset(30, 0)),
            // delayBefore: 500.ms,
            // pauseBetween: 150.ms,
            // numberOfReps: 3,
            style: _titleStyle(context),
            itemBookMetadata?.title ?? extraMap?.book?.metadata.title ?? '',
          ),
        ),
        // subtitle if available
        subtitle == null || subtitle.isEmpty
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  style: themeData.textTheme.titleMedium?.copyWith(
                    color: themeData.colorScheme.onSurface.withValues(
                      alpha: 0.8,
                    ),
                  ),
                  subtitle,
                ),
              ),
      ],
    );
  }
}

class _BookAuthors extends StatelessWidget {
  const _BookAuthors({
    required this.itemBookMetadata,
    required this.cachedAuthorName,
  });

  final shelfsdk.BookMetadataExpanded? itemBookMetadata;
  final String? cachedAuthorName;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    String generateAuthorsString() {
      final authors = (itemBookMetadata)?.authors ?? [];
      if (authors.isEmpty) {
        return cachedAuthorName ?? '';
      }
      return authors.map((e) => e.name).join(', ');
    }

    return generateAuthorsString() == ''
        ? const SizedBox.shrink()
        : _HeroSectionSubLabelWithIcon(
            icon: FontAwesomeIcons.penNib,
            text: Text(
              style: themeData.textTheme.titleSmall,
              generateAuthorsString(),
            ),
          );
  }
}
