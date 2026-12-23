import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/settings/backup_provider.dart';
import 'package:vaani/settings/view/buttons.dart';

final _logger = Logger('Backup');

/// Asks what goes into the backup, then saves it where the user picks.
Future<void> exportBackup(BuildContext context, WidgetRef ref) async {
  final includeCredentials = await showDialog<bool>(
    context: context,
    builder: (_) => const ExportBackupDialog(),
  );
  if (includeCredentials == null || !context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);
  try {
    final text = await ref
        .read(backupActionsProvider.notifier)
        .export(includeCredentials: includeCredentials);
    final saved = await FilePicker.saveFile(
      dialogTitle: 'Save backup',
      fileName: backupFileName(DateTime.now()),
      bytes: utf8.encode(text),
      mimeType: 'application/json',
    );
    if (saved == null) {
      _logger.info('Backup export cancelled');
      return;
    }
    _logger.info(
      'Backup saved${includeCredentials ? ' with credentials' : ''}',
    );
    messenger.showSnackBar(const SnackBar(content: Text('Backup saved')));
  } catch (e, st) {
    _logger.warning('Could not save the backup', e, st);
    messenger.showSnackBar(
      const SnackBar(content: Text('Could not save the backup')),
    );
  }
}

/// e.g. `vaani-backup-2026-12-15.json`.
String backupFileName(DateTime now) {
  String two(int n) => n.toString().padLeft(2, '0');
  return 'vaani-backup-${now.year}-${two(now.month)}-${two(now.day)}.json';
}

/// Lets the user pick a backup file and, once confirmed, restores it.
Future<void> restoreBackup(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final file = await FilePicker.pickFile(
    dialogTitle: 'Choose a backup',
    type: FileType.custom,
    allowedExtensions: const ['json'],
  );
  if (file == null || !context.mounted) return;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (_) => const RestoreBackupDialog(),
  );
  if (confirmed != true) return;
  try {
    final text = utf8.decode(await file.readAsBytes());
    await ref.read(backupActionsProvider.notifier).restore(text);
    _logger.info('Backup restored');
    messenger.showSnackBar(const SnackBar(content: Text('Backup restored')));
  } on FormatException catch (e, st) {
    _logger.warning('Could not restore: ${e.message}', null, st);
    messenger.showSnackBar(
      SnackBar(content: Text('Could not restore: ${e.message}')),
    );
  } catch (e, st) {
    // Only the type: a database error quotes the values it was writing,
    // which can be the backup's credentials.
    _logger.warning('Could not restore the backup: ${e.runtimeType}', null, st);
    messenger.showSnackBar(
      const SnackBar(content: Text('Could not restore the backup')),
    );
  }
}

/// Pops whether sign-in tokens go into the backup; null when cancelled.
class ExportBackupDialog extends HookWidget {
  const ExportBackupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final includeCredentials = useState(false);
    return AlertDialog(
      title: const Text('Export backup'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Saves your settings, per-book settings and accounts to a file. '
            'Downloads and cached data are not included.',
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Include sign-ins'),
            subtitle: const Text('Restore without signing in again'),
            value: includeCredentials.value,
            onChanged: (value) => includeCredentials.value = value ?? false,
          ),
          if (includeCredentials.value)
            Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'The file is not encrypted. Anyone who has it can use '
                    'your accounts.',
                  ),
                ),
              ],
            ),
        ],
      ),
      actions: [
        const CancelButton(),
        TextButton(
          onPressed: () => Navigator.of(context).pop(includeCredentials.value),
          child: const Text('Export'),
        ),
      ],
    );
  }
}

/// Pops true once the user confirms the restore.
class RestoreBackupDialog extends StatelessWidget {
  const RestoreBackupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Restore backup?'),
      content: const Text(
        "Your settings are replaced with the backup's, and its accounts are "
        'added.',
      ),
      actions: [
        const CancelButton(),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Restore'),
        ),
      ],
    );
  }
}
