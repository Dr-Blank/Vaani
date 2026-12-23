import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/downloads/free_space.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';

final _logger = Logger('Downloads');

/// Asks before a download action that deletes files; [action] names the
/// button that goes ahead. True when confirmed.
Future<bool> confirmDownloadAction(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

/// Runs [action] and, when it fails, tells the user [failure]. Reads what
/// it needs from [context] before waiting, so the caller may close the
/// sheet or dialog [context] belongs to. True when it worked.
Future<bool> runDownloadAction(
  BuildContext context,
  String failure,
  Future<void> Function(ProviderContainer container) action,
) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final navigator = Navigator.maybeOf(context, rootNavigator: true);
  try {
    await action(container);
    return true;
  } on NotEnoughSpace catch (e) {
    _logger.warning(
      'Not enough space: needs ${e.needed.readableFileSize}, '
      '${e.free.readableFileSize} free',
    );
    if (navigator != null && navigator.mounted) {
      await showDialog<void>(
        context: navigator.context,
        builder: (dialog) => AlertDialog(
          title: const Text('Not enough space'),
          content: Text(
            'Needs ${e.needed.readableFileSize}, '
            '${e.free.readableFileSize} free.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
    return false;
  } on Exception catch (e, st) {
    _logger.warning(failure, e, st);
    messenger?.showSnackBar(SnackBar(content: Text(failure)));
    return false;
  }
}
