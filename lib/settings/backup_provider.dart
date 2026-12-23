import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;

part 'backup_provider.g.dart';

final _logger = Logger('Backup');

/// Backup files: see `BackupRepository`.
@Riverpod(keepAlive: true)
class BackupActions extends _$BackupActions {
  @override
  void build() {}

  /// The backup file's text. With [includeCredentials] it holds tokens in
  /// clear text.
  Future<String> export({required bool includeCredentials}) => ref
      .read(backupRepositoryProvider)
      .export(includeCredentials: includeCredentials);

  /// Restores the backup in [text], after which the app behaves as the one
  /// that made it. Throws [FormatException] for a file that is not a backup
  /// this app can read; then nothing is changed.
  Future<void> restore(String text) async {
    final repo = ref.read(backupRepositoryProvider);
    final backup = repo.read(text);
    final model.AppSettings? settings;
    try {
      settings = switch (backup.settings) {
        final json? => model.AppSettings.fromJson(json),
        null => null,
      };
    } catch (e, st) {
      // Only the type: the error may quote the backup's values.
      _logger.warning('Damaged settings in backup: ${e.runtimeType}', null, st);
      throw const FormatException('Damaged Vaani backup');
    }
    await repo.restore(backup);
    if (settings != null) {
      ref.read(appSettingsProvider.notifier).update(settings);
    }
    ref.invalidate(bookSettingsProvider);
  }
}
