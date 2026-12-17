import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';

/// [library] fills in when the payload has no library id.
Author mapAuthor(AbsUrls urls, abs.Author author, {LibraryId? library}) =>
    Author(
      id: AuthorId(author.id),
      libraryId: _libraryId(author.libraryId, library),
      name: author.name,
      description: nonEmpty(author.description),
      image: author.imagePath == null ? null : urls.authorImage(author.id),
      // Library lists count the books; an author's own page lists them.
      numBooks: author.numBooks ?? author.libraryItems.length,
    );

/// From `GET /api/authors/:id?include=items,series`.
AuthorDetail mapAuthorDetail(AbsUrls urls, abs.Author author) {
  final items = author.libraryItems;
  final mapped = mapAuthor(urls, author);
  return AuthorDetail(
    author: mapped.copyWith(
      numBooks: items.length,
      libraryId: mapped.libraryId.value.isEmpty && items.isNotEmpty
          ? LibraryId(items.first.libraryId)
          : mapped.libraryId,
    ),
    books: _books(urls, items),
    series: [
      for (final s in author.series)
        mapSeriesDetail(urls, s, library: mapped.libraryId),
    ],
  );
}

/// [books] are used when the payload carries none, e.g. `GET /api/series/:id`
/// or a search hit, which lists them beside the series.
SeriesDetail mapSeriesDetail(
  AbsUrls urls,
  abs.Series series, {
  LibraryId? library,
  List<abs.LibraryItem>? books,
}) {
  // Library lists and shelves name them `books`, an author's page `items`.
  final items = series.raw['books'] is List ? series.books : series.items;
  final summaries = _books(urls, books ?? items);
  return SeriesDetail(
    series: Series(
      id: SeriesId(series.id),
      libraryId: _libraryId(
        series.libraryId ?? summaries.firstOrNull?.libraryId.value,
        library,
      ),
      name: series.name,
      description: nonEmpty(series.description),
      numBooks: series.numBooks ?? summaries.length,
      covers: [for (final book in summaries.take(4)) ?book.cover],
    ),
    books: summaries,
  );
}

Narrator mapNarrator(abs.Narrator narrator) =>
    Narrator(name: narrator.name, numBooks: narrator.numBooks);

List<BookSummary> _books(AbsUrls urls, List<abs.LibraryItem> items) =>
    mapItemSummaries(urls, items).whereType<BookSummary>().toList();

LibraryId _libraryId(String? id, LibraryId? fallback) =>
    LibraryId(nonEmpty(id) ?? fallback?.value ?? '');
