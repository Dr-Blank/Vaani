import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaani/app/providers.dart'
    show activeAccountProvider, progressRepositoryProvider;
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/download_action.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/features/item_viewer/view/actions/play_button.dart'
    show playOrPauseFrom;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/utils.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// The item's page in the server's own web app.
Uri itemWebUrl(Uri server, ItemId id) {
  final base = server.toString().replaceFirst(RegExp(r'/+$'), '');
  return Uri.parse('$base/item/${Uri.encodeComponent(id.value)}');
}

/// The actions for an item: play, download, mark finished, go to its people,
/// share. One sheet for every list, so an item offers the same actions
/// wherever it shows.
Future<void> showItemActions(BuildContext context, ItemSummary item) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => ItemActionsSheet(item: item, origin: context),
    );

class ItemActionsSheet extends HookConsumerWidget {
  const ItemActionsSheet({super.key, required this.item, required this.origin});

  final ItemSummary item;

  /// Where the sheet was opened from: navigation happens there, in its tab.
  final BuildContext origin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final book = item is BookSummary ? item as BookSummary : null;
    final progress =
        ref.watch(itemProgressProvider(item.id)).value ?? book?.progress;
    final player = ref.watch(audiobookPlayerProvider);
    final inPlayer = player.current?.itemId == item.id;
    final serverUrl = ref.watch(
      activeAccountProvider.select((a) => a.value?.serverUrl),
    );
    // Null until known; any download, finished or not, can be removed.
    final downloaded = book == null
        ? null
        : switch (ref.watch(itemDownloadProvider(item.id))) {
            AsyncData(:final value) => value != null,
            _ => null,
          };

    void close() => Navigator.of(context).pop();

    void go(void Function(BuildContext origin) to) {
      close();
      if (origin.mounted) to(origin);
    }

    final playLabel = switch ((inPlayer, player.playing, progress)) {
      (true, true, _) => 'Pause',
      (true, false, _) => 'Resume',
      (_, _, Progress(isFinished: true)) => 'Listen again',
      (_, _, Progress(:final fraction)) when fraction > 0 => 'Resume',
      _ => 'Play',
    };

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              leading: ItemCover(id: item.id, size: 48),
              title: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall,
              ),
              subtitle: item.authors.isEmpty
                  ? null
                  : Text(
                      item.authors.first.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            const Divider(),
            if (book != null)
              ListTile(
                leading: Icon(
                  inPlayer && player.playing ? Icons.pause : Icons.play_arrow,
                ),
                title: Text(playLabel),
                onTap: () {
                  close();
                  playOrPauseFrom(
                    origin,
                    item.id,
                    startAt: progress?.isFinished ?? false
                        ? Duration.zero
                        : progress?.position,
                  );
                },
              ),
            if (downloaded == false)
              ListTile(
                leading: const Icon(Icons.download_outlined),
                title: const Text('Download'),
                onTap: () {
                  close();
                  runDownloadAction(
                    origin,
                    'Could not download ${item.title}',
                    (container) => downloadItem(container, item.id),
                  );
                },
              ),
            if (downloaded == true)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Remove download'),
                onTap: () async {
                  final remove = await showDialog<bool>(
                    context: context,
                    builder: (dialog) => AlertDialog(
                      title: const Text('Remove download?'),
                      content: const Text('The book stays in your library.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(dialog).pop(false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(dialog).pop(true),
                          child: const Text('Remove'),
                        ),
                      ],
                    ),
                  );
                  if (remove != true) return;
                  if (!context.mounted) return;
                  await runDownloadAction(
                    context,
                    'Could not remove ${item.title}',
                    (container) => removeDownload(container, item.id),
                  );
                  if (context.mounted) close();
                },
              ),
            if (book != null)
              _MarkFinished(item: book, progress: progress, onDone: close),
            for (final author in item.authors)
              if (author.id != null)
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(
                    item.authors.length == 1
                        ? 'Go to author'
                        : 'Go to ${author.name}',
                  ),
                  onTap: () =>
                      go((o) => o.openAuthor(id: author.id, name: author.name)),
                ),
            for (final series in book?.series ?? const <SeriesRef>[])
              if (series.id != null)
                ListTile(
                  leading: const Icon(Icons.collections_bookmark_outlined),
                  title: Text(
                    'Go to series: ${series.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () =>
                      go((o) => o.openSeries(id: series.id, name: series.name)),
                ),
            for (final narrator in book?.narrators ?? const <String>[])
              ListTile(
                leading: const Icon(Icons.mic_none),
                title: Text(
                  'Narrated by $narrator',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => go((o) => o.openNarrator(narrator)),
              ),
            if (serverUrl != null) ...[
              ListTile(
                leading: const Icon(Icons.share_outlined),
                title: const Text('Share link'),
                onTap: () {
                  close();
                  SharePlus.instance.share(
                    ShareParams(
                      uri: itemWebUrl(serverUrl, item.id),
                      subject: item.title,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.open_in_new),
                title: const Text('Open in web app'),
                onTap: () {
                  close();
                  handleLaunchUrl(itemWebUrl(serverUrl, item.id));
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MarkFinished extends HookConsumerWidget {
  const _MarkFinished({
    required this.item,
    required this.progress,
    required this.onDone,
  });

  final BookSummary item;
  final Progress? progress;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final finished = progress?.isFinished ?? false;
    return ListTile(
      leading: Icon(finished ? Icons.remove_done : Icons.check_circle_outline),
      title: Text(finished ? 'Mark as not finished' : 'Mark as finished'),
      onTap: () async {
        final messenger = ScaffoldMessenger.maybeOf(context);
        final repository = await ref.read(progressRepositoryProvider.future);
        final before = progress;
        final now = DateTime.now();
        final duration = item.duration ?? before?.duration ?? Duration.zero;
        await repository.save(
          finished
              ? before!.copyWith(
                  isFinished: false,
                  finishedAt: null,
                  lastUpdate: now,
                )
              : (before ??
                        Progress(
                          itemId: item.id,
                          position: Duration.zero,
                          duration: duration,
                          fraction: 0,
                          lastUpdate: now,
                        ))
                    .copyWith(
                      isFinished: true,
                      finishedAt: now,
                      fraction: 1,
                      lastUpdate: now,
                    ),
        );
        onDone();
        messenger?.showSnackBar(
          SnackBar(
            content: Text(
              finished ? 'Marked as not finished' : 'Marked as finished',
            ),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                if (before != null) {
                  repository.save(before.copyWith(lastUpdate: DateTime.now()));
                } else {
                  repository.save(
                    Progress(
                      itemId: item.id,
                      position: Duration.zero,
                      duration: duration,
                      fraction: 0,
                      lastUpdate: DateTime.now(),
                    ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}
