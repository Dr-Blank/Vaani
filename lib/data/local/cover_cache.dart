import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Cover bytes on the device, with when they were stored.
abstract interface class CoverCache {
  Future<({Uint8List bytes, DateTime storedAt})?> read(String key);

  Future<void> write(String key, Uint8List bytes);

  Future<void> remove(String key);

  /// The stored file, for code that needs a path rather than bytes.
  Future<File?> file(String key);
}

/// Keeps covers in a [BaseCacheManager]'s files. The manager is made on
/// first use: making it opens platform storage.
class FileCoverCache implements CoverCache {
  FileCoverCache(BaseCacheManager Function() files) : _make = files;

  final BaseCacheManager Function() _make;
  late final BaseCacheManager _files = _make();

  @override
  Future<({Uint8List bytes, DateTime storedAt})?> read(String key) async {
    final info =
        await _files.getFileFromMemory(key) ??
        await _files.getFileFromCache(key);
    if (info == null) return null;
    return (
      bytes: await info.file.readAsBytes(),
      storedAt: await info.file.lastModified(),
    );
  }

  @override
  Future<void> write(String key, Uint8List bytes) =>
      _files.putFile(key, bytes, key: key, fileExtension: 'jpg');

  @override
  Future<void> remove(String key) => _files.removeFile(key);

  @override
  Future<File?> file(String key) async =>
      (await _files.getFileFromCache(key))?.file;
}
