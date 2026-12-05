part of '../memory_backend.dart';

final class _Authors implements AuthorApi {
  _Authors(this._b);
  final MemoryBackend _b;

  @override
  Future<Paged<Author>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => _b._call(() {
    _b._library(library);
    return _page(_b._authorsIn(library), page, limit);
  });

  @override
  Future<AuthorDetail> get(AuthorId id) => _b._call(() {
    for (final library in _b._visibleLibraries) {
      final author = _b._authorsIn(library.id).where((a) => a.id == id);
      if (author.isEmpty) continue;
      final books = _b
          ._books(_b._itemsIn(library.id))
          .where((b) => b.authors.any((a) => MemoryBackend._authorId(a) == id))
          .toList();
      final bookIds = {for (final b in books) b.id};
      return AuthorDetail(
        author: author.first,
        books: books,
        series: [
          for (final series in _b._seriesIn(library.id))
            if (series.books.any((b) => bookIds.contains(b.id))) series,
        ],
      );
    }
    throw NotFoundException('author ${id.value}');
  });
}

final class _SeriesApi implements SeriesApi {
  _SeriesApi(this._b);
  final MemoryBackend _b;

  @override
  Future<Paged<SeriesDetail>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => _b._call(() {
    _b._library(library);
    return _page(_b._seriesIn(library), page, limit);
  });

  @override
  Future<SeriesDetail> get(SeriesId id) => _b._call(() {
    for (final library in _b._visibleLibraries) {
      for (final series in _b._seriesIn(library.id)) {
        if (series.series.id == id) return series;
      }
    }
    throw NotFoundException('series ${id.value}');
  });
}

final class _Narrators implements NarratorApi {
  _Narrators(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Narrator>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return _b._narratorsIn(library);
  });
}
