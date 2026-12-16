import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/backup_repository.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  const token = Credentials.apiKey('secret-api-key');

  BackupRepository repoOn(VaaniDatabase db) {
    final accounts = AccountRepository(db, BackendRegistry(const []));
    return BackupRepository(db, accounts, SettingsRepository(db));
  }

  VaaniDatabase newDatabase() {
    final db = memoryDatabase();
    addTearDown(db.close);
    return db;
  }

  /// A device with one active account, its token, a chosen library, app
  /// settings and one book's settings.
  Future<VaaniDatabase> usedDevice() async {
    final db = newDatabase();
    final account = await addAccount(db, 'one');
    final accounts = AccountRepository(db, BackendRegistry(const []));
    await accounts.saveCredentials(account, token);
    await accounts.setActive(account);
    await accounts.setActiveLibrary(account, books);
    final settings = SettingsRepository(db);
    await settings.saveApp({'theme': 'dark'});
    await settings.saveItem(account, alpha, {'speed': 1.5});
    return db;
  }

  test('a restored backup gives the same settings, accounts and active '
      'account, with credentials when asked', () async {
    final source = await usedDevice();
    final text = await repoOn(source).export(includeCredentials: true);

    final target = newDatabase();
    final repo = repoOn(target);
    await repo.restore(repo.read(text));

    final accounts = AccountRepository(target, BackendRegistry(const []));
    final settings = SettingsRepository(target);
    final active = await accounts.active();
    expect(active?.id, const AccountId('one'));
    expect(active?.activeLibraryId, books);
    expect(await accounts.credentials(const AccountId('one')), token);
    expect(await settings.app(), {'theme': 'dark'});
    expect(await settings.item(const AccountId('one'), alpha), {'speed': 1.5});
  });

  test('without credentials the file holds no token, and the account is '
      'restored signed out', () async {
    final source = await usedDevice();
    final text = await repoOn(source).export(includeCredentials: false);

    expect(text, isNot(contains('secret-api-key')));

    final target = newDatabase();
    final repo = repoOn(target);
    await repo.restore(repo.read(text));

    final accounts = AccountRepository(target, BackendRegistry(const []));
    expect((await accounts.active())?.id, const AccountId('one'));
    expect(await accounts.credentials(const AccountId('one')), isNull);
  });

  test('caches and downloads are not in the file', () async {
    final source = await usedDevice();
    await source
        .into(source.cachedSnapshots)
        .insert(
          CachedSnapshotsCompanion.insert(
            accountId: 'one',
            kind: SnapshotKind.item,
            key: 'k',
            json: '{"cached":"snapshot-text"}',
            fetchedAt: t0,
          ),
        );

    final text = await repoOn(source).export(includeCredentials: true);

    expect(text, isNot(contains('snapshot-text')));
    expect((jsonDecode(text) as Map).keys, {
      'format',
      'version',
      'settings',
      'itemSettings',
      'accounts',
    });
  });

  group('a file that is not a backup this app can read changes nothing', () {
    for (final (name, text, message) in [
      ('not JSON', 'hello', 'Not a Vaani backup'),
      ('other JSON', '{"a": 1}', 'Not a Vaani backup'),
      (
        'newer version',
        '{"format": "vaani-backup", "version": 2}',
        'Made by a newer Vaani',
      ),
      (
        'damaged',
        '{"format": "vaani-backup", "version": 1, "accounts": 3}',
        'Damaged Vaani backup',
      ),
    ]) {
      test(name, () {
        expect(
          () => repoOn(newDatabase()).read(text),
          throwsA(
            isA<FormatException>().having((e) => e.message, 'message', message),
          ),
        );
      });
    }
  });
}
