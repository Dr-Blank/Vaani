import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('StatsRepository');

/// The account's listening stats, cached, and its past listening sessions,
/// which are not: a session list offline fails with the backend's error.
/// A backend without stats fails both with [UnsupportedException].
class StatsRepository {
  StatsRepository(this._store, this._backend);

  final SnapshotStore _store;
  final BackendSource _backend;
  final _inFlight = InFlight();

  static const _key = 'me';

  Stream<ListeningStats> watch() => cachedThenFresh(
    _store.watch(
      SnapshotKind.stats,
      _key,
      (json) => ListeningStats.fromJson(json! as Map<String, dynamic>),
    ),
    refresh,
    _logger,
  );

  Future<void> refresh() => _inFlight(_key, () async {
    final stats = await (await _api()).stats();
    await _store.put(SnapshotKind.stats, _key, stats);
  });

  /// Sessions newest first; [page] counts from 0.
  Future<Paged<ListeningSession>> sessions({
    required int page,
    int limit = 20,
  }) async => (await _api()).sessions(page: page, limit: limit);

  Future<StatsApi> _api() async =>
      (await _backend()).stats ??
      (throw const UnsupportedException(message: 'No listening stats'));
}
