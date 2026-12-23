import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('BackupRepository');

/// What a backup file holds once read. [settings] is the app's settings as
/// JSON, for the app to check before anything is written.
typedef Backup = ({
  SettingsJson? settings,
  Map<String, Map<String, SettingsJson>> itemSettings,
  AccountsBackup accounts,
});

/// One file that makes another install behave as this one: app settings,
/// item settings, accounts with their chosen library, and the active
/// account. Credentials only when asked for. Caches, downloads and cached
/// server data are not in it; they come back from the server.
class BackupRepository {
  BackupRepository(this._db, this._accounts, this._settings);

  final VaaniDatabase _db;
  final AccountRepository _accounts;
  final SettingsRepository _settings;

  static const _format = 'vaani-backup';
  static const _version = 1;

  /// The backup file's text. With [includeCredentials] it holds tokens in
  /// clear text.
  Future<String> export({required bool includeCredentials}) =>
      _db.transaction(() async {
        final accounts = await _accounts.exportAccounts(
          includeCredentials: includeCredentials,
        );
        return const JsonEncoder.withIndent('  ').convert({
          'format': _format,
          'version': _version,
          'settings': await _settings.app(),
          'itemSettings': await _settings.allItems(),
          'accounts': accounts.toJson(),
        });
      });

  /// Reads [text] without writing anything. Throws [FormatException] when it
  /// is not a backup, or one from a newer Vaani.
  Backup read(String text) {
    final Object? json;
    try {
      json = jsonDecode(text);
    } on FormatException {
      throw const FormatException('Not a Vaani backup');
    }
    if (json is! Map<String, dynamic> || json['format'] != _format) {
      throw const FormatException('Not a Vaani backup');
    }
    final version = json['version'];
    if (version is! int || version > _version) {
      throw const FormatException('Made by a newer Vaani');
    }
    try {
      return (
        settings: json['settings'] as SettingsJson?,
        itemSettings: {
          for (final MapEntry(key: account, value: items)
              in ((json['itemSettings'] ?? const {}) as Map).entries)
            account as String: {
              for (final MapEntry(key: item, value: settings)
                  in (items as Map).entries)
                item as String: settings as SettingsJson,
            },
        },
        accounts: AccountsBackup.fromJson(
          json['accounts'] as Map<String, dynamic>,
        ),
      );
    } catch (e, st) {
      // Only the type: the error may quote the backup's values.
      _logger.warning('Damaged backup: ${e.runtimeType}', null, st);
      throw const FormatException('Damaged Vaani backup');
    }
  }

  /// Writes [backup], all or nothing: its accounts are added (replacing the
  /// same user on the same server), its active account becomes active, its
  /// app settings replace these, and its item settings are written over
  /// those of the same item; other items keep theirs.
  Future<void> restore(Backup backup) => _db.transaction(() async {
    await _accounts.importAccounts(backup.accounts);
    if (backup.settings case final settings?) {
      await _settings.saveApp(settings);
    }
    final known = {for (final a in backup.accounts.accounts) a.account.id};
    for (final MapEntry(key: account, value: items)
        in backup.itemSettings.entries) {
      // Item settings of an account not in the backup have nowhere to go.
      if (!known.contains(AccountId(account))) continue;
      for (final MapEntry(key: item, value: settings) in items.entries) {
        await _settings.saveItem(AccountId(account), ItemId(item), settings);
      }
    }
  });
}
