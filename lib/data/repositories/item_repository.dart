import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('ItemRepository');

/// Item details, cached per account.
class ItemRepository {
  ItemRepository(this._store, this._backend);

  final SnapshotStore _store;
  final BackendSource _backend;
  final _inFlight = InFlight();

  /// What is cached, then what the server returns.
  Stream<ItemDetail> watch(ItemId id) => cachedThenFresh(
    _store.watch(SnapshotKind.item, id.value, _detail),
    () => refresh(id),
    _logger,
  );

  /// The cached detail, without asking the server.
  Future<ItemDetail?> cached(ItemId id) =>
      _store.read(SnapshotKind.item, id.value, _detail);

  Future<void> refresh(ItemId id) => _inFlight(id.value, () async {
    final detail = await (await _backend()).items.get(id);
    await _store.put(SnapshotKind.item, id.value, detail);
  });

  /// The server changed the item: refetch it if it is cached, so screens
  /// showing it update.
  Future<void> changed(ItemId id) async {
    if (await _store.has(SnapshotKind.item, id.value)) await refresh(id);
  }

  Future<void> removed(ItemId id) => _store.delete(SnapshotKind.item, id.value);

  static ItemDetail _detail(Object? json) =>
      ItemDetail.fromJson(json! as Map<String, dynamic>);
}
