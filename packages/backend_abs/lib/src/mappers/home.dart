import 'package:logging/logging.dart';
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';
import 'people.dart';

final _logger = Logger('AbsBackend');

/// Null for a shelf of a type this app does not know, or one without a
/// list of entries.
Shelf? mapShelf(AbsUrls urls, abs.Shelf shelf, LibraryId library) {
  if (shelf.raw['entities'] is! List) {
    _logger.warning('Skipping shelf ${shelf.id}: no entities');
    return null;
  }
  return switch (shelf.type) {
    abs.ShelfType.episode => EpisodeShelf(
      id: shelf.id,
      label: shelf.label,
      entries: mapEach(
        shelf.entities(abs.LibraryItem.new),
        (item) => switch ((item.recentEpisode, mapItemSummary(urls, item))) {
          (final episode?, final PodcastSummary podcast) => EpisodeEntry(
            podcast: podcast,
            episode: mapEpisode(episode),
          ),
          _ => null,
        },
      ),
    ),
    abs.ShelfType.book || abs.ShelfType.podcast => ItemShelf(
      id: shelf.id,
      label: shelf.label,
      entries: mapItemSummaries(urls, shelf.entities(abs.LibraryItem.new)),
    ),
    abs.ShelfType.series => SeriesShelf(
      id: shelf.id,
      label: shelf.label,
      entries: mapEach(
        shelf.entities(abs.Series.new),
        (series) => mapSeriesDetail(urls, series, library: library),
      ),
    ),
    abs.ShelfType.authors => AuthorShelf(
      id: shelf.id,
      label: shelf.label,
      entries: mapEach(
        shelf.entities(abs.Author.new),
        (author) => mapAuthor(urls, author, library: library),
      ),
    ),
    abs.ShelfType.unknown => null,
  };
}

/// A book library's reply fills `book`, a podcast library's `podcast`.
SearchResults mapSearch(
  AbsUrls urls,
  abs.SearchResponse response,
  LibraryId library,
) => response.raw.containsKey('book')
    ? SearchResults(
        books: mapItemSummaries(
          urls,
          response.book,
        ).whereType<BookSummary>().toList(),
        authors: [
          for (final author in response.authors)
            mapAuthor(urls, author, library: library),
        ],
        series: [
          for (final hit in response.series)
            mapSeriesDetail(
              urls,
              hit.series,
              library: library,
              books: hit.books,
            ),
        ],
        narrators: [
          for (final narrator in response.narrators) mapNarrator(narrator),
        ],
        tags: response.tags,
      )
    : response.raw.containsKey('podcast')
    ? SearchResults(
        podcasts: mapItemSummaries(
          urls,
          response.podcast,
        ).whereType<PodcastSummary>().toList(),
        tags: response.tags,
      )
    : const SearchResults();
