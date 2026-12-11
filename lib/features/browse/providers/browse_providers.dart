import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show
        activeLibraryProvider,
        libraryRepositoryProvider,
        noRetry,
        peopleRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani_domain/vaani_domain.dart';

part 'browse_providers.freezed.dart';
part 'browse_providers.g.dart';

/// Genres, tags and narrators of the active library: cached first, then the
/// server's. Null with no library chosen.
@Riverpod(retry: noRetry)
class ActiveFilterValues extends _$ActiveFilterValues {
  @override
  Stream<LibraryFilterValues?> build() async* {
    final library = ref.watch(activeLibraryProvider);
    if (library == null) {
      yield null;
      return;
    }
    final repository = await ref.watch(libraryRepositoryProvider.future);
    yield* repository.watchFilterValues(library);
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// The loaded pages of a browse list.
@freezed
abstract class BrowsePages with _$BrowsePages {
  const factory BrowsePages({
    required List<ItemSummary> items,

    /// Null when the backend does not count.
    required int? total,
    required bool hasMore,
    @Default(false) bool loadingMore,

    /// Why the last page failed; the pages before it stay.
    Object? moreError,
  }) = _BrowsePages;
}

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.
@Riverpod(retry: noRetry)
class BrowsedItems extends _$BrowsedItems {
  /// Page 0 as last emitted; it can change (server answer after the cache)
  /// while later pages load, so the list is rebuilt from both.
  Paged<ItemSummary>? _first;
  final _later = <ItemSummary>[];
  var _nextPage = 1;
  var _laterHasMore = true;

  @override
  Stream<BrowsePages> build(ItemQuery first) async* {
    _first = null;
    _later.clear();
    _nextPage = 1;
    _laterHasMore = true;
    final repository = await ref.watch(libraryRepositoryProvider.future);
    await for (final page in repository.watchBrowse(first)) {
      _first = page;
      final previous = state.value;
      yield _pages(
        loadingMore: previous?.loadingMore ?? false,
        moreError: previous?.moreError,
      );
    }
  }

  BrowsePages _pages({required bool loadingMore, Object? moreError}) {
    final first = _first!;
    // Pages are offsets: a book added or removed while paging slides others
    // across a page edge, and the same book would show twice.
    final seen = <ItemId>{};
    return BrowsePages(
      items: [
        for (final item in [...first.items, ..._later])
          if (seen.add(item.id)) item,
      ],
      total: first.total,
      hasMore: _nextPage == 1 ? first.hasMore : _laterHasMore,
      loadingMore: loadingMore,
      moreError: moreError,
    );
  }

  /// The next page. After one failed, only a [retry] (the Retry button)
  /// asks again; scrolling would otherwise ask on every frame.
  Future<void> loadMore({bool retry = false}) async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    if (current.moreError != null && !retry) return;
    state = AsyncData(_pages(loadingMore: true));
    try {
      final repository = await ref.read(libraryRepositoryProvider.future);
      final query = first.copyWith(page: _nextPage);
      // The server's page, not a cached one that may be stale; the cached
      // one only when the server can't be reached.
      try {
        await repository.refreshBrowse(query);
      } on Object {
        if (await repository.cachedBrowse(query) == null) rethrow;
      }
      final page = (await repository.cachedBrowse(query))!;
      if (!ref.mounted) return;
      _later.addAll(page.items);
      _nextPage++;
      _laterHasMore = page.hasMore && page.items.isNotEmpty;
      state = AsyncData(_pages(loadingMore: false));
    } on Object catch (error) {
      // Not only Exceptions: anything left uncaught here would leave the
      // list loading forever.
      if (!ref.mounted) return;
      state = AsyncData(_pages(loadingMore: false, moreError: error));
    }
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// An author with their books and series: cached first, then the server's.
@Riverpod(retry: noRetry)
class AuthorDetails extends _$AuthorDetails {
  @override
  Stream<AuthorDetail> build(AuthorId id) async* {
    final repository = await ref.watch(peopleRepositoryProvider.future);
    yield* repository.watchAuthor(id);
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// A series with its books in order: cached first, then the server's.
@Riverpod(retry: noRetry)
class SeriesDetails extends _$SeriesDetails {
  @override
  Stream<SeriesDetail> build(SeriesId id) async* {
    final repository = await ref.watch(peopleRepositoryProvider.future);
    yield* repository.watchSeries(id);
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}
