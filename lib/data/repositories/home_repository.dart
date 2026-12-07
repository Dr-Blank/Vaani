import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('HomeRepository');

/// Home page shelves per library, cached per account. Backends without a
/// home feed get [defaultShelves].
class HomeRepository {
  HomeRepository(this._store, this._backend);

  final SnapshotStore _store;
  final BackendSource _backend;
  final _inFlight = InFlight();

  static const continueListeningId = 'continue-listening';
  static const recentlyAddedId = 'recently-added';
  static const _shelfSize = 10;

  /// How many in-progress books are looked at to pick the latest; backends
  /// can't sort by when progress last changed.
  static const _inProgressWindow = 100;

  Stream<List<Shelf>> watch(LibraryId library) => cachedThenFresh(
    _store.watch(SnapshotKind.shelves, library.value, _shelves),
    () => refresh(library),
    _logger,
  );

  Future<void> refresh(LibraryId library) => _inFlight(library.value, () async {
    final backend = await _backend();
    final shelves = switch (backend.home) {
      final home? => await home.shelves(library),
      null => await defaultShelves(backend, library),
    };
    await _store.put(SnapshotKind.shelves, library.value, shelves);
  });

  /// Continue listening (books only: podcast progress is per episode, which
  /// browsing doesn't return) and recently added. Empty shelves are left out.
  static Future<List<Shelf>> defaultShelves(
    MediaBackend backend,
    LibraryId library,
  ) async {
    final kind = (await backend.libraries.get(library)).mediaKind;
    final recent = await backend.libraries.browse(
      ItemQuery(
        libraryId: library,
        sort: const ItemSort(field: SortField.addedAt, descending: true),
        limit: _shelfSize,
      ),
    );
    final inProgress = kind == MediaKind.book
        ? await backend.libraries.browse(
            ItemQuery(
              libraryId: library,
              filter: const ItemFilter.progress(ProgressState.inProgress),
              limit: _inProgressWindow,
            ),
          )
        : null;
    final continueListening = [
      for (final item in inProgress?.items ?? const <ItemSummary>[])
        if (item case BookSummary(:final progress?)
            when !progress.hideFromContinueListening)
          (item, progress.lastUpdate),
    ]..sort((a, b) => b.$2.compareTo(a.$2));
    return [
      if (continueListening.isNotEmpty)
        Shelf.items(
          id: continueListeningId,
          label: 'Continue Listening',
          entries: [
            for (final (item, _) in continueListening.take(_shelfSize)) item,
          ],
        ),
      if (recent.items.isNotEmpty)
        Shelf.items(
          id: recentlyAddedId,
          label: 'Recently Added',
          entries: recent.items,
        ),
    ];
  }

  static List<Shelf> _shelves(Object? json) => [
    for (final shelf in json! as List)
      Shelf.fromJson(shelf as Map<String, dynamic>),
  ];
}
