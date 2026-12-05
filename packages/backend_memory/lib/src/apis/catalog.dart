part of '../memory_backend.dart';

final class _Libraries implements LibraryApi {
  _Libraries(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Library>> list() => _b._call(() => _b._visibleLibraries);

  @override
  Future<Library> get(LibraryId id) => _b._call(() => _b._library(id));

  @override
  Future<Paged<ItemSummary>> browse(ItemQuery query) => _b._call(() {
    _b._library(query.libraryId);
    if (query.collapseSeries) _b._need(Capability.collapseSeries);
    final filter = query.filter;
    final matches = [
      for (final item in _b._itemsIn(query.libraryId))
        if (filter == null || _matches(item, filter)) item,
    ];
    _sort(matches, query.sort);
    var entries = [for (final item in matches) _b._summary(item)];
    if (query.collapseSeries && filter is! SeriesFilter) {
      entries = _collapse(entries);
    }
    return Paged(
      items: entries.skip(query.page * query.limit).take(query.limit).toList(),
      page: query.page,
      limit: query.limit,
      total: entries.length,
    );
  });

  bool _matches(ItemDetail item, ItemFilter filter) {
    final summary = _b._summary(item);
    final book = summary is BookSummary ? summary : null;
    bool has(Iterable<String> values, String name) =>
        values.any((v) => v.toLowerCase() == name.toLowerCase());
    return switch (filter) {
      AuthorFilter(:final author) => summary.authors.any(
        (a) => author.id != null
            ? MemoryBackend._authorId(a) == author.id
            : a.name.toLowerCase() == author.name.toLowerCase(),
      ),
      SeriesFilter(:final series) =>
        book != null &&
            book.series.any(
              (s) => series.id != null
                  ? MemoryBackend._seriesId(s) == series.id
                  : s.name.toLowerCase() == series.name.toLowerCase(),
            ),
      NarratorFilter(:final name) => book != null && has(book.narrators, name),
      GenreFilter(:final name) => has(summary.genres, name),
      TagFilter(:final name) => has(summary.tags, name),
      LanguageFilter(:final name) => has(
        [
          switch (item) {
            BookDetail(:final language) => language,
            PodcastDetail(:final language) => language,
          },
        ].nonNulls,
        name,
      ),
      PublisherFilter(:final name) =>
        item is BookDetail && has([item.publisher].nonNulls, name),
      ProgressFilter(:final state) => _inState(book?.progress, state),
      IssuesFilter() => false,
    };
  }

  static bool _inState(Progress? progress, ProgressState state) {
    final finished = progress?.isFinished ?? false;
    final started = progress != null && progress.position > Duration.zero;
    return switch (state) {
      ProgressState.notStarted => !started && !finished,
      ProgressState.inProgress => started && !finished,
      ProgressState.finished => finished,
      ProgressState.notFinished => !finished,
    };
  }

  void _sort(List<ItemDetail> items, ItemSort sort) {
    if (sort.field == SortField.random) {
      items.shuffle();
      return;
    }
    Comparable<Object?> key(ItemDetail item) {
      final summary = item.summary;
      final author = summary.authors.firstOrNull?.name ?? '';
      return switch (sort.field) {
        SortField.title => (summary.sortTitle ?? summary.title).toLowerCase(),
        SortField.authorName => author.toLowerCase(),
        SortField.authorNameLastFirst => _lastFirst(author).toLowerCase(),
        SortField.publishedYear =>
          item is BookDetail ? item.publishedYear ?? '' : '',
        SortField.addedAt => summary.addedAt ?? DateTime(0),
        SortField.updatedAt => summary.updatedAt ?? DateTime(0),
        SortField.duration => _b._duration(item, null),
        SortField.size =>
          item is BookDetail
              ? item.tracks.fold<int>(0, (sum, t) => sum + (t.size ?? 0))
              : 0,
        SortField.random => 0,
      };
    }

    items.sort((a, b) {
      final order = key(a).compareTo(key(b));
      return sort.descending ? -order : order;
    });
  }

  static String _lastFirst(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) return name;
    return '${parts.last}, ${parts.sublist(0, parts.length - 1).join(' ')}';
  }

  /// Shows each series once, in place of its first book in the list.
  static List<ItemSummary> _collapse(List<ItemSummary> entries) {
    final counts = <SeriesId, int>{};
    for (final entry in entries) {
      if (entry case BookSummary(:final series) when series.isNotEmpty) {
        final id = MemoryBackend._seriesId(series.first);
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    final seen = <SeriesId>{};
    return [
      for (final entry in entries)
        if (entry case BookSummary(:final series) when series.isNotEmpty) ...[
          if (seen.add(MemoryBackend._seriesId(series.first)))
            entry.copyWith(
              collapsedSeries: CollapsedSeries(
                id: MemoryBackend._seriesId(series.first),
                name: series.first.name,
                numBooks: counts[MemoryBackend._seriesId(series.first)]!,
              ),
            ),
        ] else
          entry,
    ];
  }

  @override
  Future<LibraryFilterValues> filterValues(LibraryId id) => _b._call(() {
    _b._library(id);
    final items = _b._itemsIn(id).toList();
    final books = _b._books(items);
    List<String> sorted(Iterable<String?> values) =>
        values.nonNulls.toSet().toList()
          ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return LibraryFilterValues(
      authors: sorted(
        items.expand((i) => i.summary.authors.map((a) => a.name)),
      ),
      series: sorted(books.expand((b) => b.series.map((s) => s.name))),
      narrators: sorted(books.expand((b) => b.narrators)),
      genres: sorted(items.expand((i) => i.summary.genres)),
      tags: sorted(items.expand((i) => i.summary.tags)),
      languages: sorted(
        items.map(
          (i) => switch (i) {
            BookDetail(:final language) => language,
            PodcastDetail(:final language) => language,
          },
        ),
      ),
      publishers: sorted(items.whereType<BookDetail>().map((b) => b.publisher)),
    );
  });
}

final class _Items implements ItemApi {
  _Items(this._b);
  final MemoryBackend _b;

  @override
  Future<ItemDetail> get(ItemId id) =>
      _b._call(() => _b._withProgress(_b._item(id)));

  @override
  ImageRef cover(ItemId id) =>
      _b._items[id]?.summary.cover ?? ImageRef(path: 'items/${id.value}/cover');
}

final class _Search implements SearchApi {
  _Search(this._b);
  final MemoryBackend _b;

  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) => _b._call(() {
    _b._library(library);
    final q = query.trim().toLowerCase();
    bool hit(String? text) => text != null && text.toLowerCase().contains(q);
    final items = _b._itemsIn(library).map(_b._summary).toList();
    final books = items.whereType<BookSummary>().where(
      (b) =>
          hit(b.title) ||
          hit(b.subtitle) ||
          b.authors.any((a) => hit(a.name)) ||
          b.series.any((s) => hit(s.name)) ||
          b.narrators.any(hit),
    );
    final podcasts = items.whereType<PodcastSummary>().where(
      (p) => hit(p.title) || p.authors.any((a) => hit(a.name)),
    );
    List<String> names(Iterable<String> values) =>
        values.where(hit).toSet().take(limit).toList();
    return SearchResults(
      books: books.take(limit).toList(),
      podcasts: podcasts.take(limit).toList(),
      authors: _b
          ._authorsIn(library)
          .where((a) => hit(a.name))
          .take(limit)
          .toList(),
      series: _b
          ._seriesIn(library)
          .where((s) => hit(s.series.name))
          .take(limit)
          .toList(),
      narrators: _b
          ._narratorsIn(library)
          .where((n) => hit(n.name))
          .take(limit)
          .toList(),
      tags: names(items.expand((i) => i.tags)),
      genres: names(items.expand((i) => i.genres)),
    );
  });
}

final class _Home implements HomeApi {
  _Home(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Shelf>> shelves(LibraryId library) => _b._call(() {
    _b._library(library);
    if (_b._shelves[library.value] case final shelves?) return [...shelves];
    final items = _b._itemsIn(library).map(_b._summary).toList();
    final listening = [
      for (final item in items)
        if (item case BookSummary(:final progress?)
            when progress.position > Duration.zero &&
                !progress.isFinished &&
                !progress.hideFromContinueListening)
          item,
    ]..sort((a, b) => b.progress!.lastUpdate.compareTo(a.progress!.lastUpdate));
    final recent = [...items]
      ..sort(
        (a, b) =>
            (b.addedAt ?? DateTime(0)).compareTo(a.addedAt ?? DateTime(0)),
      );
    return [
      if (listening.isNotEmpty)
        Shelf.items(
          id: 'continue-listening',
          label: 'Continue Listening',
          entries: listening,
        ),
      if (recent.isNotEmpty)
        Shelf.items(
          id: 'recently-added',
          label: 'Recently Added',
          entries: recent.take(10).toList(),
        ),
    ];
  });
}
