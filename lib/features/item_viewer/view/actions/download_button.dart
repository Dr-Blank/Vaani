import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart'
    show
        downloadManagerProvider,
        isItemDownloadedProvider,
        isItemDownloadingProvider,
        itemDownloadProgressProvider;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/features/player/providers/player_form.dart'
    show playerMinHeight;
import 'package:vaani/main.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// Downloads the item, shows how far that got, or offers to delete it.
/// Disabled until the downloader has the item: it still takes the server's
/// own item type, fetched on its own.
class ItemDownloadButton extends HookConsumerWidget {
  const ItemDownloadButton({super.key, required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(libraryItemProvider(id.value)).value;
    if (item == null) {
      return const IconButton(
        onPressed: null,
        icon: Icon(Icons.download_rounded),
      );
    }
    if (ref.watch(isItemDownloadedProvider(item)).value ?? false) {
      return _DownloadedButton(item: item);
    }
    if (ref.watch(isItemDownloadingProvider(item.id))) {
      return _DownloadingIndicator(item: item);
    }
    return IconButton(
      tooltip: 'Download item',
      onPressed: () {
        appLogger.fine('Pressed download button');
        ref.read(downloadManagerProvider.notifier).queueAudioBookDownload(item);
      },
      icon: const Icon(Icons.download_rounded),
    );
  }
}

class _DownloadingIndicator extends HookConsumerWidget {
  const _DownloadingIndicator({required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref
        .watch(itemDownloadProgressProvider(item.id))
        .value
        ?.clamp(0.05, 1.0);

    if (progress == 1) {
      return _DownloadedButton(item: item);
    }

    const shimmerDuration = Duration(milliseconds: 1000);
    return Stack(
      alignment: Alignment.center,
      children: [
        CircularProgressIndicator(value: progress, strokeWidth: 2),
        const Icon(Icons.download)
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

class _DownloadedButton extends HookConsumerWidget {
  const _DownloadedButton({required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBookPlaying = ref.watch(audiobookPlayerProvider).book != null;

    return IconButton(
      tooltip: 'Downloaded item options',
      onPressed: () {
        appLogger.fine('Pressed already downloaded button');
        showModalBottomSheet(
          useRootNavigator: false,
          context: context,
          builder: (context) {
            return Padding(
              padding: EdgeInsets.only(
                top: 8.0,
                bottom: (isBookPlaying ? playerMinHeight : 0) + 8,
              ),
              child: _DownloadSheet(item: item),
            );
          },
        );
      },
      icon: const Icon(Icons.download_done_rounded),
    );
  }
}

class _DownloadSheet extends HookConsumerWidget {
  const _DownloadSheet({required this.item});

  final shelfsdk.LibraryItemExpanded item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ignore: unused_local_variable, watching keeps the download manager alive
    final manager = ref.watch(downloadManagerProvider);
    final title = item.media.metadata.title;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          title: const Text('Delete'),
          leading: const Icon(Icons.delete_rounded),
          onTap: () async {
            final wasDeleted = await showDialog<bool>(
              useRootNavigator: false,
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text('Delete'),
                  content: Text('Are you sure you want to delete $title?'),
                  actions: [
                    TextButton(
                      onPressed: () {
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
              appLogger.fine('Deleted $title');
              if (!context.mounted) return;
              GoRouter.of(context).pop();
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Deleted $title')));
            }
          },
        ),
      ],
    );
  }
}
