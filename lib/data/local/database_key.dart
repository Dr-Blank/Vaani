import 'dart:io';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logging/logging.dart';

final _logger = Logger('DatabaseKey');

/// The platform's secret store (Keystore, libsecret, DPAPI). An interface so
/// tests can stand in for it.
abstract interface class SecretStore {
  Future<String?> read(String name);

  Future<void> write(String name, String value);
}

class PlatformSecretStore implements SecretStore {
  const PlatformSecretStore([this._storage = const FlutterSecureStorage()]);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String name) => _storage.read(key: name);

  @override
  Future<void> write(String name, String value) =>
      _storage.write(key: name, value: value);
}

const _secretName = 'vaani_database_key';

/// The database key as 64 hex digits. Kept in [secrets]; where that fails
/// (Linux without a keyring) it lives in [fallback] beside the database,
/// which leaves the database readable to anyone who can read the app's files.
///
/// A new key means the existing database can't be opened any more and is
/// started fresh. So when [secrets] fails and [database] already exists, the
/// error is rethrown rather than a new key made: the keyring may only be
/// locked for now, with the real key still in it.
Future<String> loadDatabaseKey({
  required SecretStore secrets,
  required File fallback,
  required File database,
  Random? random,
}) async {
  try {
    if (await secrets.read(_secretName) case final key?) return key;
    // The keyring may have become available after the key went to the file.
    final key = await _readKey(fallback) ?? _newKey(random);
    await secrets.write(_secretName, key);
    if (await fallback.exists()) await fallback.delete();
    return key;
  } on Exception catch (e, st) {
    if (await _readKey(fallback) case final key?) return key;
    if (await database.exists()) rethrow;
    _logger.warning(
      'No secure storage; the database key is kept in a plain file',
      e,
      st,
    );
    final key = _newKey(random);
    await _writePrivate(fallback, key);
    return key;
  }
}

/// Readable by the owner only, so other users on the machine can't read it.
Future<void> _writePrivate(File file, String contents) async {
  await file.create(recursive: true);
  if (!Platform.isWindows) {
    final chmod = await Process.run('chmod', ['600', file.path]);
    if (chmod.exitCode != 0) {
      throw FileSystemException('chmod 600 failed: ${chmod.stderr}', file.path);
    }
  }
  await file.writeAsString(contents, flush: true);
}

Future<String?> _readKey(File file) async {
  if (!await file.exists()) return null;
  final key = (await file.readAsString()).trim();
  return isDatabaseKey(key) ? key : null;
}

String _newKey(Random? random) {
  final source = random ?? Random.secure();
  return [
    for (var i = 0; i < 32; i++)
      source.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}

final _hexKey = RegExp(r'^[0-9a-f]{64}$');

/// Whether [key] is 32 bytes in lowercase hex, the only form passed to SQL.
bool isDatabaseKey(String key) => _hexKey.hasMatch(key);
