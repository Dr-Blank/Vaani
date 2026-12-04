import 'package:background_downloader/background_downloader.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart'
    show
        downloadHistoryProvider,
        downloadManagerProvider,
        isItemDownloadedProvider,
        isItemDownloadingProvider,
        itemDownloadProgressProvider,
        simpleDownloadManagerProvider;
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/main.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/api_settings_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/shared/extensions/model_conversions.dart';
import 'package:vaani/shared/utils.dart';
import 'package:vaani/shared/widgets/not_implemented.dart';

class LibraryItemActions extends HookConsumerWidget {
  const LibraryItemActions({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(libraryItemProvider(id)).value;
    if (item == null) {
      // same size as the real row, so nothing below it moves when it arrives
      return _ActionsLayout(
        playButton: _PlayButtonPlaceholder(id: id),
        actions: const [
          IconButton(onPressed: null, icon: Icon(Icons.playlist_add_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.share_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.download_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.more_vert_rounded)),
        ],
      );
    }
    final downloadHistory = ref.watch(downloadHistoryProvider(group: item.id));
    final apiSettings = ref.watch(apiSettingsProvider);

    return _ActionsLayout(
      playButton: _LibraryItemPlayButton(item: item),
      actions: [
        // read list button
        IconButton(
          tooltip: 'Add to playlist',
          onPressed: () {
            showNotImplementedToast(context);
          },
          icon: const Icon(Icons.playlist_add_rounded),
        ),
        // share button
        IconButton(
          tooltip: 'Share item',
          onPressed: () {
            appLogger.fine('Sharing');
            var currentServerUrl = apiSettings.activeServer!.serverUrl;
            if (!currentServerUrl.hasScheme) {
              currentServerUrl = Uri.https(currentServerUrl.toString());
            }
            handleLaunchUrl(
              Uri.parse(
                currentServerUrl.toString() +
                    (Routes.libraryItem.pathParamName != null
                        ? Routes.libraryItem.fullPath.replaceAll(
                            ':${Routes.libraryItem.pathParamName!}',
                            item.id,
                          )
                        : Routes.libraryItem.fullPath),
              ),
            );
          },
          icon: const Icon(Icons.share_rounded),
        ),
        // download button
        LibItemDownloadButton(item: item),

        // more button
        IconButton(
          tooltip: 'More options',
          onPressed: () {
            // show the bottom sheet with download history
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return downloadHistory.when(
                  data: (downloadHistory) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: downloadHistory.length,
                        itemBuilder: (context, index) {
                          final record = downloadHistory[index];
                          return ListTile(
                            title: Text(record.task.filename),
                            subtitle: Text(
                              '${record.task.directory}/${record.task.baseDirectory}',
                            ),
                            trailing: const Icon(Icons.open_in_new_rounded),
                            onLongPress: () {
                              // show the delete dialog
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text('Delete'),
                                    content: Text(
                                      'Are you sure you want to delete ${record.task.filename}?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          // delete the file
                                          FileDownloader().database
                                              .deleteRecordWithId(
                                                record.task.taskId,
                                              );
                                          Navigator.pop(context);
                                        },
                                        child: const Text('Yes'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Text('No'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            onTap: () async {
                              // open the file location
                              final didOpen = await FileDownloader().openFile(
                                task: record.task,
                              );

                              if (!didOpen) {
                                appLogger.warning(
                                  'Failed to open file: ${record.task.filename} at ${record.task.directory}',
                                );
                                return;
                              }
                              appLogger.fine(
                                'Opened file: ${record.task.filename} at ${record.task.directory}',
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) =>
                      Center(child: Text('Error: $error')),
                );
              },
            );
          },
          icon: const Icon(Icons.more_vert_rounded),
        ),
      ],
    );
  }
}

/// The play button sized like the cover, then the other actions on the right.
class _ActionsLayout extends StatelessWidget {
  const _ActionsLayout({required this.playButton, required this.actions});

  final Widget playButton;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          // exactly as wide as the cover above it
          SizedBox(width: itemCoverWidth(context), child: playButton),
          const SizedBox(width: 8),
          Expanded(
            // on the narrowest phones the icons shrink a little instead of
            // overflowing
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Row(mainAxisSize: MainAxisSize.min, children: actions),
            ),
          ),
        ],
      ),
    );
  }
}

/// Text of the play button, shared by the real one and its placeholder.
String _playButtonLabel({
  required bool isCurrentBookSetInPlayer,
  required bool isPlayingThisBook,
  required bool isBookCompleted,
  required bool hasProgress,
}) {
  if (isCurrentBookSetInPlayer) {
    return isPlayingThisBook ? 'Pause' : 'Resume';
  }
  // short enough to fit one line in a cover-wide button at normal size
  if (isBookCompleted) return 'Listen again';
  if (hasProgress) return 'Continue';
  return 'Play';
}

/// The page's main action, in the primary container colour so it stands out
/// on dark and light themes and follows the cover colours when those are on.
/// The placeholder uses the same colours while disabled, so the real button
/// replaces it without a colour change.
ButtonStyle _playButtonStyle(BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return FilledButton.styleFrom(
    backgroundColor: scheme.primaryContainer,
    foregroundColor: scheme.onPrimaryContainer,
    disabledBackgroundColor: scheme.primaryContainer,
    disabledForegroundColor: scheme.onPrimaryContainer,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  );
}

/// Disabled play button shown until the item arrives. Label and icon come
/// from the player and the user's progress, which are usually loaded already,
/// so the real button replaces it without changing.
class _PlayButtonPlaceholder extends HookConsumerWidget {
  const _PlayButtonPlaceholder({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audiobookPlayerProvider);
    final userMediaProgress = ref
        .watch(meProvider)
        .value
        ?.mediaProgress
        ?.firstWhereOrNull((p) => p.libraryItemId == id);
    final isCurrentBookSetInPlayer = player.book?.libraryItemId == id;
    final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;
    final isBookCompleted = userMediaProgress?.isFinished ?? false;

    return FilledButton.icon(
      onPressed: null,
      icon: Hero(
        tag: HeroTagPrefixes.libraryItemPlayButton + id,
        child: DynamicItemPlayIcon(
          isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
          isPlayingThisBook: isPlayingThisBook,
          isBookCompleted: isBookCompleted,
        ),
      ),
      // labels fit at normal size; this only shrinks them on the narrowest
      // screens or with large system text, instead of wrapping
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          _playButtonLabel(
            isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
            isPlayingThisBook: isPlayingThisBook,
            isBookCompleted: isBookCompleted,
            hasProgress: userMediaProgress?.progress != null,
          ),
          maxLines: 1,
        ),
      ),
      style: _playButtonStyle(context),
    );
  }
}

class LibItemDownloadButton extends HookConsumerWidget {
  const LibItemDownloadButton({super.key, required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isItemDownloaded = ref.watch(isItemDownloadedProvider(item));
    if (isItemDownloaded.value ?? false) {
      return AlreadyItemDownloadedButton(item: item);
    }
    final isItemDownloading = ref.watch(isItemDownloadingProvider(item.id));

    return isItemDownloading
        ? ItemCurrentlyInDownloadQueue(item: item)
        : IconButton(
            tooltip: 'Download item',
            onPressed: () {
              appLogger.fine('Pressed download button');

              ref
                  .read(downloadManagerProvider.notifier)
                  .queueAudioBookDownload(item);
            },
            icon: const Icon(Icons.download_rounded),
          );
  }
}

class ItemCurrentlyInDownloadQueue extends HookConsumerWidget {
  const ItemCurrentlyInDownloadQueue({super.key, required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref
        .watch(itemDownloadProgressProvider(item.id))
        .value
        ?.clamp(0.05, 1.0);

    if (progress == 1) {
      return AlreadyItemDownloadedButton(item: item);
    }

    const shimmerDuration = Duration(milliseconds: 1000);
    return Stack(
      alignment: Alignment.center,
      children: [
        CircularProgressIndicator(value: progress, strokeWidth: 2),
        const Icon(
              Icons.download,
              // color: Theme.of(context).progressIndicatorTheme.color,
            )
            .animate(onPlay: (controller) => controller.repeat())
            .fade(
              duration: shimmerDuration,
              end: 1,
              begin: 0.6,
              curve: Curves.linearToEaseOut,
            )
            .fade(
              duration: shimmerDuration,
              end: 0.7,
              begin: 1,
              curve: Curves.easeInToLinear,
            ),
      ],
    );
  }
}

class AlreadyItemDownloadedButton extends HookConsumerWidget {
  const AlreadyItemDownloadedButton({super.key, required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBookPlaying = ref.watch(audiobookPlayerProvider).book != null;

    return IconButton(
      tooltip: 'Downloaded item options',
      onPressed: () {
        appLogger.fine('Pressed already downloaded button');
        // manager.openDownloadedFile(item);
        // open popup menu to open or delete the file
        showModalBottomSheet(
          useRootNavigator: false,
          context: context,
          builder: (context) {
            return Padding(
              padding: EdgeInsets.only(
                top: 8.0,
                bottom: (isBookPlaying ? playerMinHeight : 0) + 8,
              ),
              child: DownloadSheet(item: item),
            );
          },
        );
      },
      icon: const Icon(Icons.download_done_rounded),
    );
  }
}

class DownloadSheet extends HookConsumerWidget {
  const DownloadSheet({super.key, required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ignore: unused_local_variable, watching keeps the download manager alive
    final manager = ref.watch(downloadManagerProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ListTile(
        //   title: const Text('Open'),
        //   onTap: () async {
        //     final didOpen =
        //         await FileDownloader().openFile(
        //       task: manager.getTaskForItem(item),
        //     );

        //     if (!didOpen) {
        //       appLogger.warning(
        //         'Failed to open file: ${item.title}',
        //       );
        //       return;
        //     }
        //     appLogger.fine(
        //       'Opened file: ${item.title}',
        //     );
        //   },
        // ),
        ListTile(
          title: const Text('Delete'),
          leading: const Icon(Icons.delete_rounded),
          onTap: () async {
            // show the delete dialog
            final wasDeleted = await showDialog<bool>(
              useRootNavigator: false,
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text('Delete'),
                  content: Text(
                    'Are you sure you want to delete ${item.media.metadata.title}?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        // delete the file
                        ref
                            .read(downloadManagerProvider.notifier)
                            .deleteDownloadedItem(item);
                        GoRouter.of(context).pop(true);
                      },
                      child: const Text('Yes'),
                    ),
                    TextButton(
                      onPressed: () {
                        GoRouter.of(context).pop(false);
                      },
                      child: const Text('No'),
                    ),
                  ],
                );
              },
            );

            if (wasDeleted ?? false) {
              appLogger.fine('Deleted ${item.media.metadata.title}');
              if (!context.mounted) return;
              GoRouter.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Deleted ${item.media.metadata.title}')),
              );
            }
          },
        ),
      ],
    );
  }
}

class _LibraryItemPlayButton extends HookConsumerWidget {
  const _LibraryItemPlayButton({required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = item.media.asBookExpanded;
    final player = ref.watch(audiobookPlayerProvider);
    final isCurrentBookSetInPlayer = player.book == book;
    final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;

    final userMediaProgress = item.userMediaProgress;
    final isBookCompleted = userMediaProgress?.isFinished ?? false;

    return FilledButton.icon(
      onPressed: () => libraryItemPlayButtonOnPressed(
        ref: ref,
        book: book,
        userMediaProgress: userMediaProgress,
      ),
      icon: Hero(
        tag: HeroTagPrefixes.libraryItemPlayButton + book.libraryItemId,
        child: DynamicItemPlayIcon(
          isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
          isPlayingThisBook: isPlayingThisBook,
          isBookCompleted: isBookCompleted,
        ),
      ),
      // labels fit at normal size; this only shrinks them on the narrowest
      // screens or with large system text, instead of wrapping
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          _playButtonLabel(
            isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
            isPlayingThisBook: isPlayingThisBook,
            isBookCompleted: isBookCompleted,
            hasProgress: userMediaProgress?.progress != null,
          ),
          maxLines: 1,
        ),
      ),
      style: _playButtonStyle(context),
    );
  }
}

class DynamicItemPlayIcon extends StatelessWidget {
  const DynamicItemPlayIcon({
    super.key,
    required this.isCurrentBookSetInPlayer,
    required this.isPlayingThisBook,
    required this.isBookCompleted,
  });

  final bool isCurrentBookSetInPlayer;
  final bool isPlayingThisBook;
  final bool isBookCompleted;

  @override
  Widget build(BuildContext context) {
    return Icon(
      isCurrentBookSetInPlayer
          ? isPlayingThisBook
                ? Icons.pause_rounded
                : Icons.play_arrow_rounded
          : isBookCompleted
          ? Icons.replay_rounded
          : Icons.play_arrow_rounded,
    );
  }
}

/// Handles the play button pressed on the library item
Future<void> libraryItemPlayButtonOnPressed({
  required WidgetRef ref,
  required shelfsdk.BookExpanded book,
  shelfsdk.MediaProgress? userMediaProgress,
}) async {
  appLogger.info('Pressed play/resume button');
  final player = ref.watch(audiobookPlayerProvider);

  final isCurrentBookSetInPlayer = player.book == book;
  final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;

  Future<void>? setSourceFuture;
  // set the book to the player if not already set
  if (!isCurrentBookSetInPlayer) {
    appLogger.info('Setting the book ${book.libraryItemId}');
    appLogger.info('Initial position: ${userMediaProgress?.currentTime}');
    final downloadManager = ref.watch(simpleDownloadManagerProvider);
    final libItem = await ref.read(
      libraryItemProvider(book.libraryItemId).future,
    );
    final downloadedUris = await downloadManager.getDownloadedFilesUri(libItem);
    setSourceFuture = player.setSourceAudiobook(
      book,
      initialPosition: userMediaProgress?.currentTime,
      downloadedUris: downloadedUris,
    );
  } else {
    appLogger.info('Book was already set');
    if (isPlayingThisBook) {
      appLogger.info('Pausing the book');
      await player.pause();
      return;
    }
  }
  // set the volume as this is the first time playing and dismissing causes the volume to go to 0
  var bookPlayerSettings = ref
      .read(bookSettingsProvider(book.libraryItemId))
      .playerSettings;
  var appPlayerSettings = ref.read(appSettingsProvider).playerSettings;

  var configurePlayerForEveryBook =
      appPlayerSettings.configurePlayerForEveryBook;

  await Future.wait([
    setSourceFuture ?? Future.value(),
    // set the volume
    player.setVolume(
      configurePlayerForEveryBook
          ? bookPlayerSettings.preferredDefaultVolume ??
                appPlayerSettings.preferredDefaultVolume
          : appPlayerSettings.preferredDefaultVolume,
    ),
    // set the speed
    player.setSpeed(
      configurePlayerForEveryBook
          ? bookPlayerSettings.preferredDefaultSpeed ??
                appPlayerSettings.preferredDefaultSpeed
          : appPlayerSettings.preferredDefaultSpeed,
    ),
  ]);

  // toggle play/pause
  await player.play();
}
