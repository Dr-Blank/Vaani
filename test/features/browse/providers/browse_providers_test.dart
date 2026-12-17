import 'dart:async';
import 'dart:convert';

import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/library_repository.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

void main() {
  late VaaniDatabase db;
  late SnapshotStore store;
  late MemoryBackend backend;
  late ProviderContainer container;
  Object? fail;

  /// Holds back every server request made while it is set.
  Future<void>? gate;

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
    backend = MemoryBackend(librarySeed());
    fail = null;
    gate = null;
    container = ProviderContainer.test(
      overrides: [
        libraryRepositoryProvider.overrideWith(
          (ref) async => LibraryRepository(store, () async {
            if (gate case final held?) await held;
            if (fail case final error?) throw error;
            return backend;
          }),
        ),
      ],
    );
  });

  const firstPage = ItemQuery(libraryId: books, limit: 1);

  Future<BrowsePages> loaded() async {
    container.listen(browsedItemsProvider(firstPage), (_, _) {});
    return container.read(browsedItemsProvider(firstPage).future);
  }

  List<String> titles() => [
    for (final item
        in container.read(browsedItemsProvider(firstPage)).value!.items)
      item.title,
  ];

  test('more pages add to the list until there are no more', () async {
    final first = await loaded();
    expect(first.items.single.title, 'Alpha');
    expect(first.hasMore, isTrue);

    await container.read(browsedItemsProvider(firstPage).notifier).loadMore();

    expect(titles(), ['Alpha', 'Beta']);
    expect(
      container.read(browsedItemsProvider(firstPage)).value!.hasMore,
      isFalse,
    );
  });

  test(
    'a next page cached earlier is fetched fresh, not shown stale',
    () async {
      await store.put(
        SnapshotKind.browse,
        jsonEncode(firstPage.copyWith(page: 1)),
        Paged<ItemSummary>(
          items: [
            const BookSummary(
              id: ItemId('old'),
              libraryId: books,
              title: 'Old',
            ),
          ],
          page: 1,
          limit: 1,
          total: 2,
        ).toJson((item) => item.toJson()),
      );
      await loaded();

      await container.read(browsedItemsProvider(firstPage).notifier).loadMore();

      expect(titles(), ['Alpha', 'Beta']);
    },
  );

  test('offline, a next page cached earlier still shows', () async {
    await store.put(
      SnapshotKind.browse,
      jsonEncode(firstPage.copyWith(page: 1)),
      Paged<ItemSummary>(
        items: [
          const BookSummary(id: ItemId('old'), libraryId: books, title: 'Old'),
        ],
        page: 1,
        limit: 1,
        total: 2,
      ).toJson((item) => item.toJson()),
    );
    await loaded();
    backend.offline = true;

    await container.read(browsedItemsProvider(firstPage).notifier).loadMore();

    expect(titles(), ['Alpha', 'Old']);
  });

  test(
    'a page failing with an Error ends loading, not spins forever',
    () async {
      await loaded();
      final notifier = container.read(browsedItemsProvider(firstPage).notifier);
      fail = StateError('broken');

      await notifier.loadMore();

      final pages = container.read(browsedItemsProvider(firstPage)).value!;
      expect(pages.loadingMore, isFalse);
      expect(pages.moreError, isA<StateError>());
    },
  );

  test('a fresh first page during loadMore keeps the later pages', () async {
    await loaded();
    final notifier = container.read(browsedItemsProvider(firstPage).notifier);
    final more = notifier.loadMore();
    // The first page changes on the server while the next page loads.
    await store.put(
      SnapshotKind.browse,
      jsonEncode(firstPage),
      Paged<ItemSummary>(
        items: [
          const BookSummary(id: alpha, libraryId: books, title: 'Alpha 2'),
        ],
        page: 0,
        limit: 1,
        total: 2,
      ).toJson((item) => item.toJson()),
    );
    await more;
    await pumpEventQueue();

    expect(titles(), ['Alpha 2', 'Beta']);
  });

  test('a failed page keeps the pages before it', () async {
    await loaded();
    backend.offline = true;

    await container.read(browsedItemsProvider(firstPage).notifier).loadMore();

    final pages = container.read(browsedItemsProvider(firstPage)).value!;
    expect(titles(), ['Alpha']);
    expect(pages.moreError, isA<NetworkException>());
    expect(pages.loadingMore, isFalse);
  });

  test(
    'after a failed page, scrolling does not ask again; Retry does',
    () async {
      await loaded();
      final notifier = container.read(browsedItemsProvider(firstPage).notifier);
      fail = const NetworkException('offline');
      await notifier.loadMore();
      fail = null;

      await notifier.loadMore();
      expect(titles(), ['Alpha']);

      await notifier.loadMore(retry: true);
      expect(titles(), ['Alpha', 'Beta']);
    },
  );

  test('a book that slid onto the next page shows once', () async {
    await loaded();
    // A book added at the front pushes Alpha onto page 1.
    await store.put(
      SnapshotKind.browse,
      jsonEncode(firstPage.copyWith(page: 1)),
      Paged<ItemSummary>(
        items: [const BookSummary(id: alpha, libraryId: books, title: 'Alpha')],
        page: 1,
        limit: 1,
        total: 3,
      ).toJson((item) => item.toJson()),
    );
    backend.offline = true;

    await container.read(browsedItemsProvider(firstPage).notifier).loadMore();

    expect(titles(), ['Alpha']);
  });

  test('a page that lands after a refresh is dropped', () async {
    await loaded();
    final notifier = container.read(browsedItemsProvider(firstPage).notifier);
    final held = Completer<void>();
    gate = held.future;

    final late = notifier.loadMore();
    await pumpEventQueue();
    gate = null;
    notifier.refresh();
    await container.read(browsedItemsProvider(firstPage).future);
    await pumpEventQueue();
    held.complete();
    await late;
    await pumpEventQueue();

    expect(titles(), ['Alpha'], reason: 'stale page added');
    final fresh = container.read(browsedItemsProvider(firstPage)).value!;
    expect(fresh.hasMore, isTrue);
    expect(fresh.loadingMore, isFalse);
  });

  test('pull to refresh finishes when the server answers, not when the '
      'cached list shows', () async {
    await loaded();
    final held = Completer<void>();
    gate = held.future;
    var done = false;

    final refreshing = container
        .read(browsedItemsProvider(firstPage).notifier)
        .refreshFromServer()
        .whenComplete(() => done = true);
    await pumpEventQueue();
    expect(titles(), ['Alpha'], reason: 'cached list shows');
    expect(done, isFalse);

    gate = null;
    held.complete();
    await refreshing;
    expect(done, isTrue);
  });

  test('pull to refresh fails when the server cannot be reached, while the '
      'cached list stays', () async {
    await loaded();
    fail = const NetworkException('offline');

    await expectLater(
      container
          .read(browsedItemsProvider(firstPage).notifier)
          .refreshFromServer(),
      throwsA(isA<NetworkException>()),
    );
    await pumpEventQueue();
    expect(titles(), ['Alpha']);
  });
}
