import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';
import 'item.dart';
import 'media.dart';

part 'people.freezed.dart';
part 'people.g.dart';

@freezed
abstract class Author with _$Author {
  const factory Author({
    required AuthorId id,
    required LibraryId libraryId,
    required String name,
    String? description,
    ImageRef? image,
    @Default(0) int numBooks,
  }) = _Author;

  factory Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);
}

/// The author page: the author, their books, and the series they wrote in.
@freezed
abstract class AuthorDetail with _$AuthorDetail {
  const factory AuthorDetail({
    required Author author,
    @Default([]) List<BookSummary> books,
    @Default([]) List<SeriesDetail> series,
  }) = _AuthorDetail;

  factory AuthorDetail.fromJson(Map<String, dynamic> json) =>
      _$AuthorDetailFromJson(json);
}

@freezed
abstract class Series with _$Series {
  const factory Series({
    required SeriesId id,
    required LibraryId libraryId,
    required String name,
    String? description,
    @Default(0) int numBooks,

    /// Covers of the first few books, for a stacked series tile.
    @Default([]) List<ImageRef> covers,
  }) = _Series;

  factory Series.fromJson(Map<String, dynamic> json) => _$SeriesFromJson(json);
}

/// A series with its books in sequence order.
@freezed
abstract class SeriesDetail with _$SeriesDetail {
  const factory SeriesDetail({
    required Series series,
    @Default([]) List<BookSummary> books,
  }) = _SeriesDetail;

  factory SeriesDetail.fromJson(Map<String, dynamic> json) =>
      _$SeriesDetailFromJson(json);
}

/// Narrators are names, not records, on every backend.
@freezed
abstract class Narrator with _$Narrator {
  const factory Narrator({required String name, @Default(0) int numBooks}) =
      _Narrator;

  factory Narrator.fromJson(Map<String, dynamic> json) =>
      _$NarratorFromJson(json);
}
