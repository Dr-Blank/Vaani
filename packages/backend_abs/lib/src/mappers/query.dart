import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

/// Throws [UnsupportedException] for filters ABS can't apply by name alone.
abs.ItemsQuery itemsRequest(ItemQuery query) => abs.ItemsQuery(
  limit: query.limit,
  page: query.page,
  sort: _sortKeys[query.sort.field],
  descending: query.sort.descending,
  filter: switch (query.filter) {
    null => null,
    final filter => _filter(filter),
  },
  collapseSeries: query.collapseSeries,
);

const _sortKeys = {
  SortField.title: 'media.metadata.title',
  SortField.authorName: 'media.metadata.authorName',
  SortField.authorNameLastFirst: 'media.metadata.authorNameLF',
  SortField.publishedYear: 'media.metadata.publishedYear',
  SortField.addedAt: 'addedAt',
  // ABS has no update-time sort; file modification time is closest.
  SortField.updatedAt: 'mtimeMs',
  SortField.duration: 'media.duration',
  SortField.size: 'size',
  SortField.random: 'random',
};

/// A filter by series id, as a series page lists its books.
String seriesFilter(SeriesId id) => abs.ItemsQuery.filterBy('series', id.value);

String _filter(ItemFilter filter) => switch (filter) {
  AuthorFilter(:final author) => abs.ItemsQuery.filterBy(
    'authors',
    (author.id ?? _unsupported('author filter needs an author id')).value,
  ),
  SeriesFilter(:final series) => seriesFilter(
    series.id ?? _unsupported('series filter needs a series id'),
  ),
  NarratorFilter(:final name) => abs.ItemsQuery.filterBy('narrators', name),
  GenreFilter(:final name) => abs.ItemsQuery.filterBy('genres', name),
  TagFilter(:final name) => abs.ItemsQuery.filterBy('tags', name),
  LanguageFilter(:final name) => abs.ItemsQuery.filterBy('languages', name),
  PublisherFilter() => _unsupported('publisher filter'),
  ProgressFilter(:final state) => abs.ItemsQuery.filterBy(
    'progress',
    switch (state) {
      ProgressState.notStarted => 'not-started',
      ProgressState.inProgress => 'in-progress',
      ProgressState.finished => 'finished',
      ProgressState.notFinished => 'not-finished',
    },
  ),
  IssuesFilter() => 'issues',
};

Never _unsupported(String what) =>
    throw UnsupportedException(message: '$what is not supported on ABS yet');
