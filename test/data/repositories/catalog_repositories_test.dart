import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/home_repository.dart';
import 'package:vaani/data/repositories/item_repository.dart';
import 'package:vaani/data/repositories/library_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late SnapshotStore store;
  late MemoryBackend backend;

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
    backend = MemoryBackend(librarySeed());
  });

  Future<MediaBackend> source() async => backend;

  group('LibraryRepository', () {
    test('offline, shows the libraries fetched before', () async {
      final online = LibraryRepository(store, source);
      expect((await online.watchAll().first).map((l) => l.name), [
        'Books',
        'Podcasts',
      ]);

      backend.offline = true;
      final offline = LibraryRepository(store, source);

      expect((await offline.watchAll().first).map((l) => l.name), [
        'Books',
        'Podcasts',
      ]);
    });

    test('offline with nothing cached, says why', () {
      backend.offline = true;

      expect(
        LibraryRepository(store, source).watchAll(),
        emitsError(isA<NetworkException>()),
      );
    });

    test('caches each browse page on its own', () async {
      final repo = LibraryRepository(store, source);
      const first = ItemQuery(libraryId: books, limit: 1);
      const second = ItemQuery(libraryId: books, limit: 1, page: 1);
      await repo.refreshBrowse(first);
      await repo.refreshBrowse(second);

      backend.offline = true;

      expect((await repo.watchBrowse(first).first).items.single.title, 'Alpha');
      expect((await repo.watchBrowse(second).first).items.single.title, 'Beta');
    });
  });

  group('ItemRepository', () {
    test('offline, shows the detail fetched before', () async {
      final repo = ItemRepository(store, source);
      await repo.refresh(alpha);
      backend.offline = true;

      expect(await repo.watch(alpha).first, alphaDetail);
      expect(await repo.cached(alpha), alphaDetail);
    });

    test('a server change refetches only cached items', () async {
      final repo = ItemRepository(store, source);

      await repo.changed(alpha);

      expect(await repo.cached(alpha), isNull);
    });

    test('a removed item is dropped from the cache', () async {
      final repo = ItemRepository(store, source);
      await repo.refresh(alpha);

      await repo.removed(alpha);

      expect(await repo.cached(alpha), isNull);
    });
  });

  group('HomeRepository', () {
    test('uses the server home feed when there is one', () async {
      final repo = HomeRepository(store, source);

      final shelves = await repo.watch(books).first;

      expect(shelves, await backend.home!.shelves(books));
    });

    test('without a home feed: continue listening, latest first, without '
        'hidden items; then recently added', () async {
      backend = MemoryBackend(
        librarySeed(
          progress: [
            progressAt(alpha, const Duration(minutes: 5), t0),
            progressAt(
              beta,
              const Duration(minutes: 5),
              t0.add(const Duration(hours: 1)),
              duration: const Duration(hours: 2),
            ),
          ],
        ),
        optionalApis: OptionalApi.values.toSet()..remove(OptionalApi.home),
      );
      final repo = HomeRepository(store, source);

      var shelves = await repo.watch(books).first;

      expect(shelves.map((s) => s.id), [
        HomeRepository.continueListeningId,
        HomeRepository.recentlyAddedId,
      ]);
      expect(_titles(shelves[0]), ['Beta', 'Alpha']);
      expect(_titles(shelves[1]), ['Beta', 'Alpha']);

      await backend.progress.hideFromContinueListening(beta);
      await repo.refresh(books);
      shelves = (await repo.watch(books).first);
      expect(_titles(shelves[0]), ['Alpha']);
    });

    test(
      'without a home feed, a podcast library gets recently added only',
      () async {
        backend = MemoryBackend(
          librarySeed(),
          optionalApis: OptionalApi.values.toSet()..remove(OptionalApi.home),
        );

        final shelves = await HomeRepository(store, source).watch(pods).first;

        expect(shelves.map((s) => s.id), [HomeRepository.recentlyAddedId]);
        expect(_titles(shelves.single), ['Quiet Cast']);
      },
    );
  });
}

List<String> _titles(Shelf shelf) => [
  for (final item in (shelf as ItemShelf).entries) item.title,
];
