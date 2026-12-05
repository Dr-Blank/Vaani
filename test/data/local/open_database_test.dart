import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/open_database.dart';
import 'package:vaani_domain/vaani_domain.dart';

final keyA = 'a1' * 32;
final keyB = 'b2' * 32;
const marker = 'plaintext-marker';

Future<void> addAccount(VaaniDatabase db) => db
    .into(db.accounts)
    .insert(
      AccountsCompanion.insert(
        id: 'acc',
        kind: BackendKind.audiobookshelf,
        serverUrl: Uri.parse('https://abs.test'),
        userId: 'u1',
        username: marker,
      ),
    );

void main() {
  late File file;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final dir = Directory.systemTemp.createTempSync('vaani_db_');
    addTearDown(() => dir.deleteSync(recursive: true));
    file = File('${dir.path}/vaani.db');
  });

  test('the same key opens the database again', () async {
    final db = await openVaaniDatabase(file, keyA);
    await addAccount(db);
    await db.close();

    final reopened = await openVaaniDatabase(file, keyA);
    addTearDown(reopened.close);

    final rows = await reopened.select(reopened.accounts).get();
    expect(rows.single.username, marker);
  });

  test('nothing is readable in the file without the key', () async {
    final db = await openVaaniDatabase(file, keyA);
    await addAccount(db);
    await db.close();

    final bytes = file.readAsBytesSync();
    expect(latin1.decode(bytes).contains(marker), false);
    expect(latin1.decode(bytes.take(15).toList()), isNot('SQLite format 3'));
  });

  test('a database the key cannot open starts fresh', () async {
    final db = await openVaaniDatabase(file, keyA);
    await addAccount(db);
    await db.close();

    final fresh = await openVaaniDatabase(file, keyB);
    addTearDown(fresh.close);

    expect(await fresh.select(fresh.accounts).get(), isEmpty);
    await addAccount(fresh);
  });

  test('a busy database is kept, not taken for a wrong key', () async {
    final db = await openVaaniDatabase(file, keyA);
    await addAccount(db);
    await db.close();
    final holder = sqlite3.open(file.path);
    applyDatabaseKey(holder, keyA);
    holder.execute('BEGIN EXCLUSIVE');
    addTearDown(holder.close);

    await expectLater(
      openVaaniDatabase(file, keyA),
      throwsA(isA<SqliteException>()),
    );

    holder.execute('ROLLBACK');
    final reopened = await openVaaniDatabase(file, keyA);
    addTearDown(reopened.close);
    expect(await reopened.select(reopened.accounts).get(), hasLength(1));
  });

  test('refuses a key that is not hex before it reaches SQL', () {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);

    expect(
      () => applyDatabaseKey(db, "'; DROP TABLE x; --"),
      throwsArgumentError,
    );
  });
}
