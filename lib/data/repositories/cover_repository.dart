import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:vaani/data/local/cover_cache.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani/data/repositories/item_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('CoverRepository');

/// Item covers, kept on the device. A cached cover is fetched again only
/// when the cached item says it changed since, or the server reports a
/// change ([changed]); opening a cover never asks the server otherwise.
class CoverRepository {
  CoverRepository(this._cache, this._backend, this._items, this._http);

  final CoverCache _cache;
  final BackendSource _backend;
  final ItemRepository _items;
  final http.Client _http;

  /// Wide enough for the item page on large screens.
  static const width = 1200;

  /// The cached cover, then the server's when there is none or the item
  /// changed since. Empty bytes: the item has no cover.
  Stream<Uint8List> watch(ItemId id) async* {
    final cached = await _cache.read(id.value);
    if (cached != null) {
      yield cached.bytes;
      final updatedAt = (await _items.cached(id))?.summary.updatedAt;
      if (updatedAt == null || !updatedAt.isAfter(cached.storedAt)) return;
      _logger.fine('Cover of ${id.value} changed on the server');
    }
    final Uint8List fresh;
    try {
      fresh = await _fetch(id);
    } on Exception catch (e, st) {
      // A stale cover beats none.
      _logger.fine('Cover of ${id.value} not fetched', e, st);
      if (cached != null) return;
      rethrow;
    }
    yield fresh;
  }

  /// The cover as a file on the device, fetched first if needed: the media
  /// notification can't send auth headers, and works offline this way.
  /// Null when the item has none or it can't be fetched now. Waits at most
  /// [wait] for the server, then makes do with what is cached: playback
  /// waits for this.
  Future<Uri?> fileUri(
    ItemId id, {
    Duration wait = const Duration(seconds: 5),
  }) async {
    try {
      final bytes = await watch(id).last.timeout(wait);
      if (bytes.isEmpty) return null;
    } on TimeoutException catch (e, st) {
      _logger.info('Cover of ${id.value} took too long', e, st);
    } on Exception catch (e) {
      _logger.info('No cover file for ${id.value}', e);
      return null;
    }
    return (await _cache.file(id.value))?.uri;
  }

  /// The server changed the item: its cover is fetched again next time.
  Future<void> changed(ItemId id) => _cache.remove(id.value);

  /// Width asked for [photo]; people are shown small.
  static const photoWidth = 400;

  /// Photos the server had none of, this run. Not kept on the device: one
  /// added later shows on the next launch.
  final _noPhoto = <String>{};

  /// Another server image, such as an author's photo: the cached copy, else
  /// the server's. Kept until the cache drops it. Empty bytes: none.
  Future<Uint8List> photo(ImageRef ref) async {
    final key = 'photo/${ref.path}';
    // A long author list would otherwise ask for every missing photo again
    // on each scroll.
    if (_noPhoto.contains(key)) return Uint8List(0);
    final cached = await _cache.read(key);
    if (cached != null) return cached.bytes;
    final backend = await _backend();
    final bytes = await _get(key, ref, backend, width: photoWidth);
    if (bytes.isEmpty) _noPhoto.add(key);
    return bytes;
  }

  Future<Uint8List> _fetch(ItemId id) async {
    final backend = await _backend();
    return _get(id.value, backend.items.cover(id), backend, width: width);
  }

  Future<Uint8List> _get(
    String key,
    ImageRef ref,
    MediaBackend backend, {
    required int width,
  }) async {
    final uri = ref.resolve(backend.server.url, width: width);
    final http.Response response;
    try {
      response = await _http.get(
        uri,
        headers: {...ref.headers, ...await backend.auth.requestHeaders()},
      );
    } on SocketException catch (e) {
      throw NetworkException('Image $key not fetched', e);
    } on http.ClientException catch (e) {
      throw NetworkException('Image $key not fetched', e);
    }
    return switch (response.statusCode) {
      200 => await _store(key, response.bodyBytes),
      404 => Uint8List(0),
      401 => throw const UnauthorizedException('Image refused'),
      403 => throw const ForbiddenException('Image refused'),
      final status => throw ServerException(status: status),
    };
  }

  Future<Uint8List> _store(String key, Uint8List bytes) async {
    await _cache.write(key, bytes);
    return bytes;
  }
}
