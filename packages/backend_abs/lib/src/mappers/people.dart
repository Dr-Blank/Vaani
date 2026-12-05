import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';

/// [library] fills in when the payload has no library id.
Author mapAuthor(AbsUrls urls, abs.Author author, {LibraryId? library}) {
  final (description, imagePath, numBooks) = author.map(
    (author) => (
      author.description,
      author.imagePath,
      author.libraryItems?.length ?? 0,
    ),
    minified: (_) => (null, null, 0),
    expanded: (author) =>
        (author.description, author.imagePath, author.numBooks),
  );
  return Author(
    id: AuthorId(author.id),
    libraryId: _libraryId(author.libraryId, library),
    name: author.name,
    description: nonEmpty(description),
    image: imagePath == null ? null : urls.authorImage(author.id),
    numBooks: numBooks,
  );
}

/// From `GET /api/authors/:id?include=items,series`.
AuthorDetail mapAuthorDetail(AbsUrls urls, abs.Author author) {
  final (items, series) = author.map(
    (author) => (author.libraryItems ?? const [], author.series ?? const []),
    minified: (_) => (const <abs.LibraryItem>[], const <abs.Series>[]),
    expanded: (_) => (const <abs.LibraryItem>[], const <abs.Series>[]),
  );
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
      for (final s in series)
        mapSeriesDetail(urls, s, library: mapped.libraryId),
    ],
  );
}

/// [books] are used when the payload carries none, e.g. `GET /api/series/:id`.
SeriesDetail mapSeriesDetail(
  AbsUrls urls,
  abs.Series series, {
  LibraryId? library,
  List<abs.LibraryItem>? books,
}) {
  final (String? description, List<abs.LibraryItem> items) = switch (series) {
    abs.SeriesBooks(:final books) => (null, books),
    abs.ShelfSeries(:final description, :final books) => (description, books),
    abs.AuthorSeries(:final items) => (null, items ?? const []),
    _ => (
      series.mapOrNull((series) => series.description),
      const <abs.LibraryItem>[],
    ),
  };
  final summaries = _books(urls, books ?? items);
  return SeriesDetail(
    series: Series(
      id: SeriesId(series.id),
      libraryId: _libraryId(
        series.libraryId ?? summaries.firstOrNull?.libraryId.value,
        library,
      ),
      name: series.name,
      description: nonEmpty(description),
      numBooks: switch (series) {
        abs.SeriesNumBooks(:final numBooks) => numBooks,
        _ => summaries.length,
      },
      covers: [for (final book in summaries.take(4)) ?book.cover],
    ),
    books: summaries,
  );
}

Narrator mapNarrator(abs.Narrator narrator) =>
    Narrator(name: narrator.name, numBooks: narrator.numBooks.toInt());

List<BookSummary> _books(AbsUrls urls, List<abs.LibraryItem> items) =>
    [for (final item in items) mapItemSummary(urls, item)]
        .whereType<BookSummary>()
        .toList();

LibraryId _libraryId(String? id, LibraryId? fallback) =>
    LibraryId(nonEmpty(id) ?? fallback?.value ?? '');
