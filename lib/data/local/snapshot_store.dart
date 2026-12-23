import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('SnapshotStore');

/// Server data of one account as last fetched, stored as domain JSON.
class SnapshotStore {
  SnapshotStore(this._db, this._account, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;

  final VaaniDatabase _db;
  final AccountId _account;
  final DateTime Function() _now;

  SimpleSelectStatement<$CachedSnapshotsTable, SnapshotRow> _query(
    SnapshotKind kind,
    String key,
  ) => _db.select(_db.cachedSnapshots)
    ..where(
      (s) =>
          s.accountId.equals(_account.value) &
          s.kind.equalsValue(kind) &
          s.key.equals(key),
    );

  /// Null while nothing is stored, or when what is stored no longer decodes:
  /// a changed format is fetched again instead of migrated.
  ///
  /// Emits only when the stored JSON changes: drift re-runs the query on any
  /// write to the table, and a watcher that refreshes whenever it is rebuilt
  /// would otherwise loop.
  Stream<T?> watch<T>(
    SnapshotKind kind,
    String key,
    T Function(Object? json) decode,
  ) => _query(kind, key)
      .watchSingleOrNull()
      .map((row) => row?.json)
      .distinct()
      .map((json) => json == null ? null : _decode(json, kind, decode));

  Future<T?> read<T>(
    SnapshotKind kind,
    String key,
    T Function(Object? json) decode,
  ) async {
    final row = await _query(kind, key).getSingleOrNull();
    return row == null ? null : _decode(row.json, kind, decode);
  }

  T? _decode<T>(
    String json,
    SnapshotKind kind,
    T Function(Object? json) decode,
  ) {
    try {
      return decode(jsonDecode(json));
    } on Object catch (e, st) {
      _logger.warning('Dropping unreadable ${kind.name} snapshot', e, st);
      return null;
    }
  }

  Future<bool> has(SnapshotKind kind, String key) async =>
      await _query(kind, key).getSingleOrNull() != null;

  /// Stores [value] as JSON; it must be JSON-encodable.
  Future<void> put(SnapshotKind kind, String key, Object? value) => _db
      .into(_db.cachedSnapshots)
      .insertOnConflictUpdate(
        CachedSnapshotsCompanion.insert(
          accountId: _account.value,
          kind: kind,
          key: key,
          json: jsonEncode(value),
          fetchedAt: _now(),
        ),
      );

  Future<void> delete(SnapshotKind kind, String key) => _db
      .delete(_db.cachedSnapshots)
      .delete(
        CachedSnapshotsCompanion(
          accountId: Value(_account.value),
          kind: Value(kind),
          key: Value(key),
        ),
      );
}

/// Shares one call per key while it runs, so screens asking for the same
/// data at once cause one request.
class InFlight {
  final _running = <String, Future<void>>{};

  Future<void> call(String key, Future<void> Function() body) =>
      _running[key] ??= body().whenComplete(() {
        _running.remove(key);
      });
}

/// What [cached] holds, then fresh data: each listen starts [refresh], which
/// stores what it fetches so [cached] emits it. A failed refresh is an error
/// only when nothing is cached; otherwise the cached data stays and the
/// failure is logged.
Stream<T> cachedThenFresh<T extends Object>(
  Stream<T?> cached,
  Future<void> Function() refresh,
  Logger logger,
) {
  late final StreamController<T> controller;
  StreamSubscription<T?>? subscription;
  controller = StreamController<T>(
    onListen: () {
      var sawCache = false;
      final firstRead = Completer<void>();
      subscription = cached.listen((value) {
        if (value != null) {
          sawCache = true;
          controller.add(value);
        }
        if (!firstRead.isCompleted) firstRead.complete();
      }, onError: controller.addError);
      refresh().catchError((Object e, StackTrace st) async {
        await firstRead.future;
        if (controller.isClosed) return;
        if (sawCache) {
          logger.info('Refresh failed; showing cached data', e);
        } else {
          controller.addError(e, st);
        }
      });
    },
    onCancel: () => subscription?.cancel(),
  );
  return controller.stream;
}
