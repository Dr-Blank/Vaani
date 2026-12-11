import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/download_action.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/date_format.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/state_message.dart';

/// Downloads split for the page: unfinished ones, finished ones, and the
/// bytes all of them take on the device.
({List<Download> active, List<Download> done, int bytes}) splitDownloads(
  List<Download> all,
) => (
  active: [
    for (final d in all)
      if (d.state != DownloadState.done) d,
  ],
  done: [
    for (final d in all.reversed)
      if (d.state == DownloadState.done) d,
  ],
  bytes: all.fold(0, (sum, d) => sum + (d.bytesDone ?? 0)),
);

/// Every download of the account: the ones under way, which can be cancelled
/// or retried, above the ones on the device, which can be removed.
class DownloadsPage extends HookConsumerWidget {
  const DownloadsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloads = ref.watch(downloadsProvider);
    final split = downloads.value == null
        ? null
        : splitDownloads(downloads.value!);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Downloads'),
            if (split != null && split.bytes > 0)
              Text(
                '${split.bytes.readableFileSize} on this device',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        actions: [
          if (split != null &&
              (split.active.isNotEmpty || split.done.isNotEmpty))
            PopupMenuButton<void>(
              tooltip: 'More options',
              itemBuilder: (_) => [
                PopupMenuItem(
                  onTap: () => _removeAll(context),
                  child: const Text('Remove all downloads'),
                ),
              ],
            ),
        ],
      ),
      body: switch (downloads) {
        AsyncValue(:final error?) when split == null => LoadError(
          error: error,
          onRetry: () => ref.invalidate(downloadsProvider),
        ),
        _ when split == null => const Center(
          child: CircularProgressIndicator(),
        ),
        _ when split.active.isEmpty && split.done.isEmpty => const StateMessage(
          icon: Icons.download_for_offline_outlined,
          title: TextSpan(text: 'Nothing downloaded yet'),
          body: 'Download a book from its page to listen offline.',
        ),
        _ => ListView(
          children: [
            if (split.active.isNotEmpty) ...[
              const SectionHeader(title: 'Downloading'),
              for (final d in split.active) _ActiveTile(download: d),
            ],
            if (split.done.isNotEmpty) ...[
              const SectionHeader(title: 'On this device'),
              for (final d in split.done) _DoneTile(download: d),
            ],
          ],
        ),
      },
    );
  }

  Future<void> _removeAll(BuildContext context) async {
    final confirmed = await confirmDownloadAction(
      context,
      title: 'Remove all downloads?',
      body:
          'Downloads under way stop, and every downloaded file is '
          'deleted. The books stay in your library.',
      action: 'Remove all',
    );
    if (!confirmed || !context.mounted) return;
    await runDownloadAction(context, 'Could not remove every download', (
      container,
    ) async {
      final repository = await container.read(
        downloadRepositoryProvider.future,
      );
      await repository.removeAll();
    });
  }
}

class _ActiveTile extends HookConsumerWidget {
  const _ActiveTile({required this.download});

  final Download download;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = download.itemId;
    final theme = Theme.of(context);
    final fraction = ref.watch(itemDownloadFractionProvider(id)).value ?? 0;
    final failed = download.state == DownloadState.failed;
    final files = '${download.filesDone}/${download.filesTotal} files';
    return ListTile(
      leading: ItemCover(id: id, size: 48),
      title: Text(
        download.item.summary.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: switch (download.state) {
        DownloadState.failed => Text(
          'Failed · tap to retry',
          style: TextStyle(color: theme.colorScheme.error),
        ),
        DownloadState.queued => const Text('Queued'),
        _ => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            LinearProgressIndicator(value: fraction),
            const SizedBox(height: 4),
            Text('${(fraction * 100).floor()}% · $files'),
          ],
        ),
      },
      onTap: failed ? () => _retry(context) : () => context.openItem(id),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (failed)
            IconButton(
              tooltip: 'Retry',
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => _retry(context),
            ),
          IconButton(
            tooltip: 'Cancel download',
            icon: const Icon(Icons.close_rounded),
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
                'Could not cancel ${download.item.summary.title}',
                (container) => removeDownload(container, id),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _retry(BuildContext context) => runDownloadAction(
    context,
    'Could not retry ${download.item.summary.title}',
    (container) async {
      final repository = await container.read(
        downloadRepositoryProvider.future,
      );
      await repository.retry(download.itemId, episode: download.episode);
    },
  );
}

class _DoneTile extends StatelessWidget {
  const _DoneTile({required this.download});

  final Download download;

  @override
  Widget build(BuildContext context) {
    final id = download.itemId;
    final summary = download.item.summary;
    final details = [
      if (summary.authors.isNotEmpty) summary.authors.first.name,
      if (download.bytesTotal case final bytes?) bytes.readableFileSize,
      download.addedAt.shortDate(),
    ].join(' · ');
    return ListTile(
      leading: ItemCover(id: id, size: 48),
      title: Text(summary.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(details, maxLines: 1, overflow: TextOverflow.ellipsis),
      onTap: () => context.openItem(id),
      trailing: IconButton(
        tooltip: 'Remove download',
        icon: const Icon(Icons.delete_outline_rounded),
        onPressed: () async {
          final confirmed = await confirmDownloadAction(
            context,
            title: 'Remove download?',
            body: 'The book stays in your library.',
            action: 'Remove',
          );
          if (!confirmed || !context.mounted) return;
          await runDownloadAction(
            context,
            'Could not remove ${summary.title}',
            (container) => removeDownload(container, id),
          );
        },
      ),
    );
  }
}
