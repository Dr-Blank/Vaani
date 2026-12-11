import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('LibraryRepository');

/// The server has no library this account can see.
class NoLibrariesException implements Exception {
  const NoLibrariesException();

  @override
  String toString() => 'NoLibrariesException';
}

/// Libraries and their contents, cached per account. Each `watch` stream
/// shows what is cached, then what the server returns.
class LibraryRepository {
  LibraryRepository(this._store, this._backend);

  final SnapshotStore _store;
  final BackendSource _backend;
  final _inFlight = InFlight();

  static const _all = '';

  Stream<List<Library>> watchAll() => cachedThenFresh(
    _store.watch(SnapshotKind.libraries, _all, _libraries),
    refreshAll,
    _logger,
  );

  Future<void> refreshAll() => _inFlight('libraries', () async {
    final libraries = await (await _backend()).libraries.list();
    await _store.put(SnapshotKind.libraries, _all, libraries);
  });

  Stream<Library> watch(LibraryId id) => cachedThenFresh(
    _store.watch(SnapshotKind.library, id.value, _library),
    () => refresh(id),
    _logger,
  );

  Future<void> refresh(LibraryId id) =>
      _inFlight('library ${id.value}', () async {
        final library = await (await _backend()).libraries.get(id);
        await _store.put(SnapshotKind.library, id.value, library);
      });

  Stream<LibraryFilterValues> watchFilterValues(LibraryId id) =>
      cachedThenFresh(
        _store.watch(
          SnapshotKind.filterValues,
          id.value,
          (json) => LibraryFilterValues.fromJson(json! as Map<String, dynamic>),
        ),
        () => refreshFilterValues(id),
        _logger,
      );

  Future<void> refreshFilterValues(LibraryId id) =>
      _inFlight('filters ${id.value}', () async {
        final values = await (await _backend()).libraries.filterValues(id);
        await _store.put(SnapshotKind.filterValues, id.value, values);
      });

  /// One page of [query]. Each page is cached on its own.
  Stream<Paged<ItemSummary>> watchBrowse(ItemQuery query) => cachedThenFresh(
    _store.watch(SnapshotKind.browse, _queryKey(query), _paged),
    () => refreshBrowse(query),
    _logger,
  );

  /// The cached page of [query], without asking the server.
  Future<Paged<ItemSummary>?> cachedBrowse(ItemQuery query) =>
      _store.read(SnapshotKind.browse, _queryKey(query), _paged);

  Future<void> refreshBrowse(ItemQuery query) {
    final key = _queryKey(query);
    return _inFlight('browse $key', () async {
      final page = await (await _backend()).libraries.browse(query);
      await _store.put(
        SnapshotKind.browse,
        key,
        page.toJson((item) => item.toJson()),
      );
    });
  }

  static String _queryKey(ItemQuery query) => jsonEncode(query);

  static List<Library> _libraries(Object? json) => [
    for (final library in json! as List) _library(library),
  ];

  static Library _library(Object? json) =>
      Library.fromJson(json! as Map<String, dynamic>);

  static Paged<ItemSummary> _paged(Object? json) => Paged.fromJson(
    json! as Map<String, dynamic>,
    (item) => ItemSummary.fromJson(item! as Map<String, dynamic>),
  );
}
