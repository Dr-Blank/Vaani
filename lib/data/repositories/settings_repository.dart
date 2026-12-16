import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

typedef SettingsJson = Map<String, dynamic>;

/// Settings as JSON: the app's, and per item for each account. Their shape
/// belongs to the app. An account's item settings go with the account.
class SettingsRepository {
  SettingsRepository(this._db);

  final VaaniDatabase _db;

  /// Null until settings are first saved.
  Future<SettingsJson?> app() async {
    final row = await (_db.select(
      _db.storedSettings,
    )..where((s) => s.id.equals(StoredSettings.singleRow))).getSingleOrNull();
    return row == null ? null : jsonDecode(row.json) as SettingsJson;
  }

  Future<void> saveApp(SettingsJson json) => _db
      .into(_db.storedSettings)
      .insertOnConflictUpdate(
        StoredSettingsCompanion.insert(
          id: const Value(StoredSettings.singleRow),
          json: jsonEncode(json),
        ),
      );

  /// Null when nothing was saved for [item].
  Future<SettingsJson?> item(AccountId account, ItemId item) async {
    final row =
        await (_db.select(_db.itemSettings)..where(
              (s) =>
                  s.accountId.equals(account.value) &
                  s.itemId.equals(item.value),
            ))
            .getSingleOrNull();
    return row == null ? null : jsonDecode(row.json) as SettingsJson;
  }

  /// Every item's settings, by account id and then item id.
  Future<Map<String, Map<String, SettingsJson>>> allItems() async {
    final all = <String, Map<String, SettingsJson>>{};
    for (final row in await _db.select(_db.itemSettings).get()) {
      (all[row.accountId] ??= {})[row.itemId] =
          jsonDecode(row.json) as SettingsJson;
    }
    return all;
  }

  Future<void> saveItem(AccountId account, ItemId item, SettingsJson json) =>
      _db
          .into(_db.itemSettings)
          .insertOnConflictUpdate(
            ItemSettingsCompanion.insert(
              accountId: account.value,
              itemId: item.value,
              json: jsonEncode(json),
            ),
          );
}
