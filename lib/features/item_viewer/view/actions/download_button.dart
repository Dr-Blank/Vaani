import 'package:flutter_animate/flutter_animate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/download_action.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/features/player/providers/player_form.dart'
    show playerMinHeight;
import 'package:vaani/main.dart';
import 'package:vaani_domain/vaani_domain.dart' show BookDetail, ItemId;

/// Downloads the item, shows how far that got, or offers to delete it.
/// Disabled until the item and its download state have loaded: only books
/// download, and one already downloaded must not be offered again.
class ItemDownloadButton extends HookConsumerWidget {
  const ItemDownloadButton({super.key, required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(itemDetailsProvider(id)).value;
    final downloadState = ref.watch(itemDownloadProvider(id));
    final download = downloadState.value;
    if (detail is! BookDetail || !downloadState.hasValue) {
      return const IconButton(
        onPressed: null,
        icon: Icon(Icons.download_rounded),
      );
    }
    final title = detail.book.title;
    return switch (download?.state) {
      DownloadState.done => _DownloadedButton(id: id, title: title),
      DownloadState.queued ||
      DownloadState.running ||
      DownloadState.paused => IconButton(
        tooltip: 'Cancel download',
        onPressed: () async {
          final confirmed = await confirmDownloadAction(
            context,
            title: 'Cancel download?',
            body: 'Parts downloaded so far are deleted.',
            action: 'Cancel download',
          );
          if (!confirmed || !context.mounted) return;
          await runDownloadAction(
            context,
            'Could not cancel $title',
            (container) => removeDownload(container, id),
          );
        },
        icon: _DownloadingIndicator(id: id),
      ),
      DownloadState.failed || null => IconButton(
        tooltip: download == null
            ? 'Download item'
            : 'Download failed, try again',
        onPressed: () {
          appLogger.fine('Pressed download button');
          runDownloadAction(
            context,
            'Could not download $title',
            (container) => downloadItem(container, id),
          );
        },
        icon: Icon(
          download == null
              ? Icons.download_rounded
              : Icons.sync_problem_rounded,
        ),
      ),
    };
  }
}

class _DownloadingIndicator extends HookConsumerWidget {
  const _DownloadingIndicator({required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref
        .watch(itemDownloadFractionProvider(id))
        .value
        ?.clamp(0.05, 1.0);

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
  const _DownloadedButton({required this.id, required this.title});

  final ItemId id;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBookPlaying = ref.watch(audiobookPlayerProvider).current != null;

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
              child: _DownloadSheet(id: id, title: title),
            );
          },
        );
      },
      icon: const Icon(Icons.download_done_rounded),
    );
  }
}

class _DownloadSheet extends HookConsumerWidget {
  const _DownloadSheet({required this.id, required this.title});

  final ItemId id;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          title: const Text('Delete'),
          leading: const Icon(Icons.delete_rounded),
          onTap: () async {
            final confirmed = await showDialog<bool>(
              useRootNavigator: false,
              context: context,
              builder: (dialog) {
                return AlertDialog(
                  title: const Text('Delete'),
                  content: Text('Are you sure you want to delete $title?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialog).pop(true),
                      child: const Text('Yes'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(dialog).pop(false),
                      child: const Text('No'),
                    ),
                  ],
                );
              },
            );
            if (!(confirmed ?? false) || !context.mounted) return;
            final messenger = ScaffoldMessenger.of(context);
            final deleting = runDownloadAction(
              context,
              'Could not delete $title',
              (container) => removeDownload(container, id),
            );
            Navigator.of(context).pop();
            if (await deleting) {
              appLogger.fine('Deleted $title');
              messenger.showSnackBar(SnackBar(content: Text('Deleted $title')));
            }
          },
        ),
      ],
    );
  }
}
