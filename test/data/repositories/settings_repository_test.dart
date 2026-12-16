import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late SettingsRepository repo;
  const item = ItemId('li1');

  setUp(() {
    db = memoryDatabase();
    addTearDown(db.close);
    repo = SettingsRepository(db);
  });

  test('app settings: none until saved, then the last saved', () async {
    expect(await repo.app(), isNull);

    await repo.saveApp({'a': 1});
    await repo.saveApp({
      'a': 2,
      'nested': {'b': true},
    });

    expect(await repo.app(), {
      'a': 2,
      'nested': {'b': true},
    });
  });

  test('item settings are kept per account', () async {
    final one = await addAccount(db, 'one');
    final two = await addAccount(db, 'two');

    await repo.saveItem(one, item, {'speed': 1.5});

    expect(await repo.item(one, item), {'speed': 1.5});
    expect(await repo.item(two, item), isNull);
  });

  test(
    "forgetting an account deletes its item settings, not others'",
    () async {
      final one = await addAccount(db, 'one');
      final two = await addAccount(db, 'two');
      await repo.saveItem(one, item, {'speed': 1.5});
      await repo.saveItem(two, item, {'speed': 2});

      await (db.delete(db.accounts)..where((a) => a.id.equals('one'))).go();

      expect(await repo.item(one, item), isNull);
      expect(await repo.item(two, item), {'speed': 2});
    },
  );
}
