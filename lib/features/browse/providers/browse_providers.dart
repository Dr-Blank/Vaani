import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show
        activeLibraryProvider,
        libraryRepositoryProvider,
        noRetry,
        peopleRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani/shared/paging/pager.dart';
import 'package:vaani_domain/vaani_domain.dart';

export 'package:vaani/shared/paging/pager.dart' show Pages;

part 'browse_providers.g.dart';

final _logger = Logger('Browse');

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

  /// [refresh], finishing once the server has answered; throws when it
  /// could not.
  Future<void> refreshFromServer() async {
    final library = ref.read(activeLibraryProvider);
    final repository = ref.read(libraryRepositoryProvider.future);
    refresh();
    if (library != null) await (await repository).refreshFilterValues(library);
  }
}

/// The loaded pages of a browse list.
typedef BrowsePages = Pages<ItemSummary>;

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.
@Riverpod(retry: noRetry)
class BrowsedItems extends _$BrowsedItems {
  final _pager = Pager<ItemSummary>(idOf: (item) => item.id);

  @override
  Stream<BrowsePages> build(ItemQuery first) async* {
    _pager.reset();
    final repository = await ref.watch(libraryRepositoryProvider.future);
    await for (final page in repository.watchBrowse(first)) {
      yield _pager.showFirst(page);
    }
  }

  /// The next page; see [Pager.loadMore].
  Future<void> loadMore({bool retry = false}) => _pager.loadMore(
    retry: retry,
    refreshing: state.isLoading,
    fetch: _fetch,
    emit: (pages) {
      if (ref.mounted) state = AsyncData(pages);
    },
  );

  /// The server's page, not a cached one that may be stale; the cached one
  /// only when the server can't be reached.
  Future<Paged<ItemSummary>> _fetch(int page) async {
    final repository = await ref.read(libraryRepositoryProvider.future);
    final query = first.copyWith(page: page);
    try {
      await repository.refreshBrowse(query);
    } on Object catch (e, st) {
      _logger.info('Browse page $page not refreshed', e, st);
      if (await repository.cachedBrowse(query) == null) rethrow;
    }
    return (await repository.cachedBrowse(query))!;
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }

  /// [refresh], finishing once the server has answered page 0; throws when
  /// it could not.
  Future<void> refreshFromServer() async {
    final query = first;
    final repository = ref.read(libraryRepositoryProvider.future);
    refresh();
    await (await repository).refreshBrowse(query);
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

  /// [refresh], finishing once the server has answered; throws when it
  /// could not.
  Future<void> refreshFromServer() async {
    final series = id;
    final repository = ref.read(peopleRepositoryProvider.future);
    refresh();
    await (await repository).refreshSeries(series);
  }
}
