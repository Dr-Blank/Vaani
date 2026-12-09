import 'package:background_downloader/background_downloader.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart'
    show downloadHistoryProvider;
import 'package:vaani/main.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// Opens a sheet listing the item's downloaded files: tap opens one, long
/// press deletes its record.
class ItemMoreButton extends HookConsumerWidget {
  const ItemMoreButton({super.key, required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloadHistory = ref.watch(downloadHistoryProvider(group: id.value));
    return IconButton(
      tooltip: 'More options',
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (context) => downloadHistory.when(
            data: (records) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: records.length,
                itemBuilder: (context, index) =>
                    _DownloadRecordTile(record: records[index]),
              ),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(child: Text('Error: $error')),
          ),
        );
      },
      icon: const Icon(Icons.more_vert_rounded),
    );
  }
}

class _DownloadRecordTile extends StatelessWidget {
  const _DownloadRecordTile({required this.record});

  final TaskRecord record;

  @override
  Widget build(BuildContext context) {
    final task = record.task;
    return ListTile(
      title: Text(task.filename),
      subtitle: Text('${task.directory}/${task.baseDirectory}'),
      trailing: const Icon(Icons.open_in_new_rounded),
      onLongPress: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Delete'),
              content: Text(
                'Are you sure you want to delete ${task.filename}?',
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    FileDownloader().database.deleteRecordWithId(task.taskId);
                    Navigator.pop(context);
                  },
                  child: const Text('Yes'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('No'),
                ),
              ],
            );
          },
        );
      },
      onTap: () async {
        final didOpen = await FileDownloader().openFile(task: task);
        if (!didOpen) {
          appLogger.warning(
            'Failed to open file: ${task.filename} at ${task.directory}',
          );
          return;
        }
        appLogger.fine('Opened file: ${task.filename} at ${task.directory}');
      },
    );
  }
}
