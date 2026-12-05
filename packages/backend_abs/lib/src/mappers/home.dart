import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';
import 'people.dart';

Shelf mapShelf(
  AbsUrls urls,
  abs.Shelf shelf,
  LibraryId library,
) => switch (shelf) {
  abs.LibraryItemShelf(:final entities)
      when shelf.type == abs.ShelfType.episode =>
    EpisodeShelf(
      id: shelf.id,
      label: shelf.label,
      entries: [
        for (final item in entities)
          if (_recentEpisode(item) case final episode?)
            if (mapItemSummary(urls, item) case final PodcastSummary podcast)
              EpisodeEntry(podcast: podcast, episode: mapEpisode(episode)),
      ],
    ),
  abs.LibraryItemShelf(:final entities) => ItemShelf(
    id: shelf.id,
    label: shelf.label,
    entries: [for (final item in entities) mapItemSummary(urls, item)],
  ),
  abs.SeriesShelf(:final entities) => SeriesShelf(
    id: shelf.id,
    label: shelf.label,
    entries: [
      for (final series in entities)
        mapSeriesDetail(urls, series, library: library),
    ],
  ),
  abs.AuthorShelf(:final entities) => AuthorShelf(
    id: shelf.id,
    label: shelf.label,
    entries: [
      for (final author in entities) mapAuthor(urls, author, library: library),
    ],
  ),
  _ => ItemShelf(id: shelf.id, label: shelf.label),
};

SearchResults mapSearch(
  AbsUrls urls,
  abs.LibrarySearchResponse response,
  LibraryId library,
) => switch (response) {
  abs.BookLibrarySearchResponse r => SearchResults(
    books: [for (final hit in r.book) mapItemSummary(urls, hit.libraryItem)]
        .whereType<BookSummary>()
        .toList(),
    authors: [
      for (final author in r.authors) mapAuthor(urls, author, library: library),
    ],
    series: [
      for (final series in r.series)
        mapSeriesDetail(urls, series, library: library),
    ],
    narrators: [for (final narrator in r.narrators) mapNarrator(narrator)],
    tags: [for (final tag in r.tags) tag.name],
  ),
  abs.PodcastLibrarySearchResponse r => SearchResults(
    podcasts: [
      for (final hit in r.podcast) mapItemSummary(urls, hit.libraryItem),
    ].whereType<PodcastSummary>().toList(),
    tags: [for (final tag in r.tags) tag.name],
  ),
  _ => const SearchResults(),
};

abs.PodcastEpisode? _recentEpisode(abs.LibraryItem item) =>
    item.mapOrNull(null, minified: (item) => item.recentEpisode);
