import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('PeopleRepository');

/// Authors and series with their books, cached per account. Each `watch`
/// shows what is cached, then what the server returns.
class PeopleRepository {
  PeopleRepository(this._store, this._backend);

  final SnapshotStore _store;
  final BackendSource _backend;
  final _inFlight = InFlight();

  Stream<AuthorDetail> watchAuthor(AuthorId id) => cachedThenFresh(
    _store.watch(
      SnapshotKind.author,
      id.value,
      (json) => AuthorDetail.fromJson(json! as Map<String, dynamic>),
    ),
    () => refreshAuthor(id),
    _logger,
  );

  Future<void> refreshAuthor(AuthorId id) =>
      _inFlight('author ${id.value}', () async {
        final authors =
            (await _backend()).authors ??
            (throw const UnsupportedException(message: 'No author pages'));
        await _store.put(SnapshotKind.author, id.value, await authors.get(id));
      });

  Stream<SeriesDetail> watchSeries(SeriesId id) => cachedThenFresh(
    _store.watch(
      SnapshotKind.series,
      id.value,
      (json) => SeriesDetail.fromJson(json! as Map<String, dynamic>),
    ),
    () => refreshSeries(id),
    _logger,
  );

  Future<void> refreshSeries(SeriesId id) =>
      _inFlight('series ${id.value}', () async {
        final series =
            (await _backend()).series ??
            (throw const UnsupportedException(message: 'No series pages'));
        await _store.put(SnapshotKind.series, id.value, await series.get(id));
      });
}
