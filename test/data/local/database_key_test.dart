import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database_key.dart';

class _MapSecrets implements SecretStore {
  final values = <String, String>{};

  @override
  Future<String?> read(String name) async => values[name];

  @override
  Future<void> write(String name, String value) async => values[name] = value;
}

class _NoKeyring implements SecretStore {
  @override
  Future<String?> read(String name) =>
      throw Exception('The name org.freedesktop.secrets was not provided');

  @override
  Future<void> write(String name, String value) => read(name);
}

void main() {
  late File fallback;
  late File database;

  setUp(() {
    final dir = Directory.systemTemp.createTempSync('vaani_key_');
    addTearDown(() => dir.deleteSync(recursive: true));
    fallback = File('${dir.path}/vaani.key');
    database = File('${dir.path}/vaani.db');
  });

  Future<String> load(SecretStore secrets) =>
      loadDatabaseKey(secrets: secrets, fallback: fallback, database: database);

  test('makes a key once and keeps it in the secret store', () async {
    final secrets = _MapSecrets();

    final first = await load(secrets);
    final second = await load(secrets);

    expect(isDatabaseKey(first), true);
    expect(second, first);
    expect(fallback.existsSync(), false);
  });

  test('without a keyring the key lives in the fallback file', () async {
    final first = await load(_NoKeyring());
    database.writeAsStringSync('db');
    final second = await load(_NoKeyring());

    expect(isDatabaseKey(first), true);
    expect(second, first);
    expect(fallback.readAsStringSync(), first);
  });

  test('the fallback file is readable by its owner only', () async {
    await load(_NoKeyring());

    expect(fallback.statSync().mode & 0x3f, 0, reason: 'no group/other bits');
  }, skip: Platform.isWindows);

  test(
    'a keyring that fails while a database exists keeps the database',
    () async {
      final secrets = _MapSecrets();
      final key = await load(secrets);
      database.writeAsStringSync('encrypted with key');

      await expectLater(load(_NoKeyring()), throwsException);

      expect(fallback.existsSync(), false, reason: 'no second key made');
      expect(await load(secrets), key);
    },
  );

  test('a keyring that appears later takes over the file key', () async {
    final fileKey = await load(_NoKeyring());
    final secrets = _MapSecrets();

    final key = await load(secrets);

    expect(key, fileKey, reason: 'a new key would lose the database');
    expect(secrets.values.values, [fileKey]);
    expect(fallback.existsSync(), false);
  });

  test('only 64 lowercase hex digits count as a key', () {
    expect(isDatabaseKey('ab' * 32), true);
    expect(isDatabaseKey('AB' * 32), false);
    expect(isDatabaseKey('ab' * 31), false);
    expect(isDatabaseKey("${'a' * 63}'"), false);
  });
}
