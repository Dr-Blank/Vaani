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

  setUp(() {
    final dir = Directory.systemTemp.createTempSync('vaani_key_');
    addTearDown(() => dir.deleteSync(recursive: true));
    fallback = File('${dir.path}/vaani.key');
  });

  test('makes a key once and keeps it in the secret store', () async {
    final secrets = _MapSecrets();

    final first = await loadDatabaseKey(secrets: secrets, fallback: fallback);
    final second = await loadDatabaseKey(secrets: secrets, fallback: fallback);

    expect(isDatabaseKey(first), true);
    expect(second, first);
    expect(fallback.existsSync(), false);
  });

  test('without a keyring the key lives in the fallback file', () async {
    final first = await loadDatabaseKey(
      secrets: _NoKeyring(),
      fallback: fallback,
    );
    final second = await loadDatabaseKey(
      secrets: _NoKeyring(),
      fallback: fallback,
    );

    expect(isDatabaseKey(first), true);
    expect(second, first);
    expect(fallback.readAsStringSync(), first);
  });

  test('a keyring that appears later takes over the file key', () async {
    final fileKey = await loadDatabaseKey(
      secrets: _NoKeyring(),
      fallback: fallback,
    );
    final secrets = _MapSecrets();

    final key = await loadDatabaseKey(secrets: secrets, fallback: fallback);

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
