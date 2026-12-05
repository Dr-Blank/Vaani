import 'dart:io';

import 'package:drift/native.dart';
import 'package:logging/logging.dart';
import 'package:sqlite3/sqlite3.dart';

import 'database.dart';
import 'database_key.dart';

final _logger = Logger('openVaaniDatabase');

/// File name in the app support directory. Android backup rules
/// (`res/xml/*backup*`, `data_extraction_rules.xml`) exclude it by this name.
const databaseFileName = 'vaani.db';

/// `SQLITE_NOTADB`: what SQLite3MultipleCiphers reports for a wrong key.
const _sqliteNotADatabase = 26;

/// Opens the encrypted database at [file] with [key] (see
/// [loadDatabaseKey]). A database the key can't open, e.g. restored from a
/// backup without the key, is deleted and started fresh: everything in it can
/// be fetched again or signed into again.
Future<VaaniDatabase> openVaaniDatabase(File file, String key) async {
  _discardIfUnreadable(file, key);
  return VaaniDatabase(
    NativeDatabase.createInBackground(
      file,
      setup: (db) => applyDatabaseKey(db, key),
    ),
  );
}

/// Must run before anything else on [db].
void applyDatabaseKey(Database db, String key) {
  if (!isDatabaseKey(key)) throw ArgumentError('not a database key');
  if (db.select('PRAGMA cipher').isEmpty) {
    throw StateError('SQLite was built without encryption (sqlite3mc)');
  }
  db.execute("PRAGMA hexkey = '$key'");
}

void _discardIfUnreadable(File file, String key) {
  if (!file.existsSync()) return;
  final db = sqlite3.open(file.path);
  try {
    applyDatabaseKey(db, key);
    db.select('SELECT count(*) FROM sqlite_master');
    return;
  } on SqliteException catch (e) {
    // Only a wrong key; a busy or failing disk must not cost the data.
    if (e.resultCode != _sqliteNotADatabase) rethrow;
    _logger.warning(
      'Database unreadable with the current key; starting fresh',
      e,
    );
  } finally {
    db.close();
  }
  for (final suffix in ['', '-wal', '-shm', '-journal']) {
    final part = File('${file.path}$suffix');
    if (part.existsSync()) part.deleteSync();
  }
}
