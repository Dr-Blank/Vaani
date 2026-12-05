import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

/// Throws [UnsupportedException] for filters ABS can't apply by name alone.
abs.GetLibrarysItemsReqParams itemsRequest(ItemQuery query) =>
    abs.GetLibrarysItemsReqParams(
      limit: query.limit,
      page: query.page,
      sort: _sortKeys[query.sort.field],
      desc: query.sort.descending,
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

abs.Filter _filter(ItemFilter filter) => switch (filter) {
  AuthorFilter(:final author) => abs.AuthorFilter(
    (author.id ?? _unsupported('author filter needs an author id')).value,
  ),
  SeriesFilter(:final series) => abs.SeriesFilter(
    (series.id ?? _unsupported('series filter needs a series id')).value,
  ),
  NarratorFilter(:final name) => abs.NarratorFilter(name),
  GenreFilter(:final name) => abs.GenreFilter(name),
  TagFilter(:final name) => abs.TagFilter(name),
  LanguageFilter(:final name) => abs.LanguageFilter(name),
  PublisherFilter() => _unsupported('publisher filter'),
  ProgressFilter(:final state) => abs.ProgressFilter(switch (state) {
    ProgressState.notStarted => abs.ProgressFilterValue.notStarted,
    ProgressState.inProgress => abs.ProgressFilterValue.inProgress,
    ProgressState.finished => abs.ProgressFilterValue.finished,
    ProgressState.notFinished => abs.ProgressFilterValue.notFinished,
  }),
  IssuesFilter() => const abs.IssuesFilter(),
};

Never _unsupported(String what) =>
    throw UnsupportedException(message: '$what is not supported on ABS yet');
