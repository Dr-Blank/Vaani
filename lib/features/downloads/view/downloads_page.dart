import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/download_action.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/date_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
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
                if (split.active.any((d) => d.state.canPause))
                  PopupMenuItem(
                    onTap: () => _onRepository(
                      context,
                      'Could not pause every download',
                      (r) => r.pauseAll(),
                    ),
                    child: const Text('Pause all'),
                  ),
                if (split.active.any((d) => d.state == DownloadState.paused))
                  PopupMenuItem(
                    onTap: () => _onRepository(
                      context,
                      'Could not resume every download',
                      (r) => r.resumeAll(),
                    ),
                    child: const Text('Resume all'),
                  ),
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
    final speed = ref.watch(itemDownloadSpeedProvider(id)).value;
    final state = download.state;
    final failed = state == DownloadState.failed;
    final line = downloadStatusLine(download, fraction: fraction, speed: speed);
    return ListTile(
      leading: ItemCover(id: id, size: 48),
      title: Text(
        download.item.summary.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: switch (state) {
        DownloadState.failed => Text(
          line,
          style: TextStyle(color: theme.colorScheme.error),
        ),
        DownloadState.queued => Text(line),
        _ => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: fraction,
              // The current Material 3 look: rounded, with a gap and a stop.
              // ignore: deprecated_member_use
              year2023: false,
            ),
            const SizedBox(height: 4),
            Text(line),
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
          if (state.canPause)
            IconButton(
              tooltip: 'Pause download',
              icon: const Icon(Icons.pause_rounded),
              onPressed: () => _onRepository(
                context,
                'Could not pause ${download.item.summary.title}',
                (r) => r.pause(id, episode: download.episode),
              ),
            ),
          if (state == DownloadState.paused)
            IconButton(
              tooltip: 'Resume download',
              icon: const Icon(Icons.play_arrow_rounded),
              onPressed: () => _onRepository(
                context,
                'Could not resume ${download.item.summary.title}',
                (r) => r.resumeDownload(id, episode: download.episode),
              ),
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

  Future<void> _retry(BuildContext context) => _onRepository(
    context,
    'Could not retry ${download.item.summary.title}',
    (r) => r.retry(download.itemId, episode: download.episode),
  );
}

Future<void> _onRepository(
  BuildContext context,
  String failure,
  Future<void> Function(DownloadRepository repository) action,
) => runDownloadAction(
  context,
  failure,
  (container) async =>
      action(await container.read(downloadRepositoryProvider.future)),
);

/// What a download under way is doing, for its row: [fraction] 0..1 of the
/// whole item, [speed] in bytes a second when known.
String downloadStatusLine(
  Download download, {
  required double fraction,
  double? speed,
}) {
  final percent = '${(fraction * 100).floor()}%';
  return switch (download.state) {
    DownloadState.queued => 'Queued',
    DownloadState.paused => 'Paused · $percent',
    DownloadState.failed when fraction > 0 =>
      'Failed · $percent kept · tap to retry',
    DownloadState.failed => 'Failed · tap to retry',
    _ => [
      percent,
      if (speed != null && speed > 0) ...[
        '${speed.round().readableFileSize}/s',
        if (download.bytesTotal case final total?)
          '${Duration(seconds: (total * (1 - fraction) / speed).round()).smartBinaryFormat} left',
      ],
    ].join(' · '),
  };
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
