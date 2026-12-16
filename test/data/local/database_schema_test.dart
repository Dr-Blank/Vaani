import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

Future<void> addAccount(VaaniDatabase db) => db
    .into(db.accounts)
    .insert(
      AccountsCompanion.insert(
        id: 'acc',
        kind: BackendKind.audiobookshelf,
        serverUrl: Uri.parse('https://abs.test'),
        userId: 'u1',
        username: 'name',
      ),
    );

void main() {
  late Database raw;

  /// Opens [raw] the way the app does, kept open across closes so a test can
  /// tamper with the schema between them, like an older install would have.
  Future<VaaniDatabase> open() async {
    final db = VaaniDatabase(
      NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
    );
    await db.customSelect('SELECT 1').get();
    return db;
  }

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    raw = sqlite3.openInMemory();
    addTearDown(raw.close);
  });

  test('a matching schema keeps its data', () async {
    final db = await open();
    await addAccount(db);
    await db.close();

    final reopened = await open();
    addTearDown(reopened.close);
    expect(await reopened.select(reopened.accounts).get(), hasLength(1));
  });

  // Regression: a dev install from before `stored_settings` was added kept
  // its old file at the same schema version, so every settings read and the
  // backup export failed with "no such table: stored_settings".
  test('a database missing a table starts fresh', () async {
    final db = await open();
    await addAccount(db);
    await db.close();
    raw.execute('DROP TABLE stored_settings');

    final reopened = await open();
    addTearDown(reopened.close);

    expect(
      await reopened.select(reopened.storedSettings).getSingleOrNull(),
      isNull,
    );
    expect(await reopened.select(reopened.accounts).get(), isEmpty);
  });

  test('a database with a missing column starts fresh', () async {
    final db = await open();
    await addAccount(db);
    await db.close();
    raw.execute('ALTER TABLE accounts DROP COLUMN sign_in_generation');

    final reopened = await open();
    addTearDown(reopened.close);

    expect(await reopened.select(reopened.accounts).get(), isEmpty);
    await addAccount(reopened);
    expect(
      (await reopened.select(reopened.accounts).getSingle()).signInGeneration,
      0,
    );
  });

  test('a database with a table the app no longer has starts fresh', () async {
    final db = await open();
    await addAccount(db);
    await db.close();
    raw.execute('CREATE TABLE gone (id INTEGER)');

    final reopened = await open();
    addTearDown(reopened.close);

    expect(await reopened.select(reopened.accounts).get(), isEmpty);
    expect(
      raw.select("SELECT name FROM sqlite_master WHERE name = 'gone'"),
      isEmpty,
    );
  });

  test('foreign keys stay on after a reset', () async {
    final db = await open();
    await db.close();
    raw.execute('DROP TABLE item_settings');

    final reopened = await open();
    addTearDown(reopened.close);

    final row = await reopened.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.data.values.single, 1);
  });
}
