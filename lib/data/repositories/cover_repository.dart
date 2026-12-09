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
    } on Exception {
      // A stale cover beats none.
      if (cached != null) return;
      rethrow;
    }
    yield fresh;
  }

  /// The server changed the item: its cover is fetched again next time.
  Future<void> changed(ItemId id) => _cache.remove(id.value);

  Future<Uint8List> _fetch(ItemId id) async {
    final backend = await _backend();
    final ref = backend.items.cover(id);
    final uri = ref.resolve(backend.server.url, width: width);
    final http.Response response;
    try {
      response = await _http.get(
        uri,
        headers: {...ref.headers, ...await backend.auth.requestHeaders()},
      );
    } on SocketException catch (e) {
      throw NetworkException('Cover of ${id.value} not fetched', e);
    } on http.ClientException catch (e) {
      throw NetworkException('Cover of ${id.value} not fetched', e);
    }
    return switch (response.statusCode) {
      200 => await _store(id, response.bodyBytes),
      404 => Uint8List(0),
      401 => throw const UnauthorizedException('Cover refused'),
      403 => throw const ForbiddenException('Cover refused'),
      final status => throw ServerException(status: status),
    };
  }

  Future<Uint8List> _store(ItemId id, Uint8List bytes) async {
    await _cache.write(id.value, bytes);
    return bytes;
  }
}
