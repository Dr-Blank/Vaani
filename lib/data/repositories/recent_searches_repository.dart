import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Queries searched for on this device, per library, newest first. Never
/// sent to a server.
class RecentSearchesRepository {
  RecentSearchesRepository(this._store);

  final SnapshotStore _store;

  /// Changes are read-then-write, so they run one at a time; two quick
  /// searches would otherwise drop one.
  Future<void> _last = Future.value();

  Future<T> _serial<T>(Future<T> Function() change) {
    final next = _last.then((_) => change());
    _last = next.then((_) {}, onError: (_) {});
    return next;
  }

  /// How many are kept per library.
  static const limit = 10;

  Stream<List<String>> watch(LibraryId library) => _store
      .watch(SnapshotKind.recentSearches, library.value, _decode)
      .map((queries) => queries ?? const []);

  /// Puts [query] first, dropping an older copy that differs only in case
  /// or surrounding spaces. A blank query is not kept.
  Future<void> add(LibraryId library, String query) => _serial(() async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final key = trimmed.toLowerCase();
    final queries = [
      trimmed,
      for (final old in await _read(library))
        if (old.toLowerCase() != key) old,
    ];
    await _write(library, queries.take(limit).toList());
  });

  Future<void> remove(LibraryId library, String query) => _serial(() async {
    final queries = await _read(library);
    await _write(library, [
      for (final old in queries)
        if (old != query) old,
    ]);
  });

  /// Forgets every query of [library] and returns them, so the caller can
  /// [restore] them (undo).
  Future<List<String>> clear(LibraryId library) => _serial(() async {
    final queries = await _read(library);
    await _store.delete(SnapshotKind.recentSearches, library.value);
    return queries;
  });

  /// Puts back what [clear] returned, after any query searched since, which
  /// stays newest.
  Future<void> restore(LibraryId library, List<String> queries) =>
      _serial(() async {
        final current = await _read(library);
        final seen = {for (final q in current) q.toLowerCase()};
        await _write(
          library,
          [
            ...current,
            for (final q in queries)
              if (seen.add(q.toLowerCase())) q,
          ].take(limit).toList(),
        );
      });

  Future<List<String>> _read(LibraryId library) async =>
      await _store.read(SnapshotKind.recentSearches, library.value, _decode) ??
      const [];

  Future<void> _write(LibraryId library, List<String> queries) =>
      queries.isEmpty
      ? _store.delete(SnapshotKind.recentSearches, library.value)
      : _store.put(SnapshotKind.recentSearches, library.value, queries);

  static List<String> _decode(Object? json) => [
    for (final query in json! as List) query as String,
  ];
}
