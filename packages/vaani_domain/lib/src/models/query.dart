import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';
import 'item.dart';
import 'media.dart';
import 'people.dart';

part 'query.freezed.dart';
part 'query.g.dart';

enum ProgressState { notStarted, inProgress, finished, notFinished }

/// One filter for browsing a library. Backends that can't apply a filter
/// throw `UnsupportedException`.
@Freezed(unionKey: 'by')
sealed class ItemFilter with _$ItemFilter {
  const factory ItemFilter.author(AuthorRef author) = AuthorFilter;
  const factory ItemFilter.series(SeriesRef series) = SeriesFilter;
  const factory ItemFilter.narrator(String name) = NarratorFilter;
  const factory ItemFilter.genre(String name) = GenreFilter;
  const factory ItemFilter.tag(String name) = TagFilter;
  const factory ItemFilter.language(String name) = LanguageFilter;
  const factory ItemFilter.publisher(String name) = PublisherFilter;
  const factory ItemFilter.progress(ProgressState state) = ProgressFilter;

  /// Items with missing or broken files.
  const factory ItemFilter.issues() = IssuesFilter;

  factory ItemFilter.fromJson(Map<String, dynamic> json) =>
      _$ItemFilterFromJson(json);
}

enum SortField {
  title,
  authorName,
  authorNameLastFirst,
  publishedYear,
  addedAt,
  updatedAt,
  duration,
  size,
  random,
}

@freezed
abstract class ItemSort with _$ItemSort {
  const factory ItemSort({
    required SortField field,
    @Default(false) bool descending,
  }) = _ItemSort;

  factory ItemSort.fromJson(Map<String, dynamic> json) =>
      _$ItemSortFromJson(json);
}

@freezed
abstract class ItemQuery with _$ItemQuery {
  const factory ItemQuery({
    required LibraryId libraryId,
    ItemFilter? filter,
    @Default(ItemSort(field: SortField.title)) ItemSort sort,

    /// Zero-based.
    @Default(0) int page,
    @Default(50) int limit,
    @Default(false) bool collapseSeries,
  }) = _ItemQuery;

  factory ItemQuery.fromJson(Map<String, dynamic> json) =>
      _$ItemQueryFromJson(json);
}

/// One page of results. [total] is null when the backend doesn't count.
@Freezed(genericArgumentFactories: true)
abstract class Paged<T> with _$Paged<T> {
  const Paged._();

  const factory Paged({
    required List<T> items,
    required int page,
    required int limit,
    int? total,
  }) = _Paged<T>;

  factory Paged.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PagedFromJson(json, fromJsonT);

  bool get hasMore =>
      total == null ? items.length == limit : (page + 1) * limit < total!;
}

@freezed
abstract class SearchResults with _$SearchResults {
  const factory SearchResults({
    @Default([]) List<BookSummary> books,
    @Default([]) List<PodcastSummary> podcasts,
    @Default([]) List<Author> authors,
    @Default([]) List<SeriesDetail> series,
    @Default([]) List<Narrator> narrators,
    @Default([]) List<String> tags,
    @Default([]) List<String> genres,
  }) = _SearchResults;

  factory SearchResults.fromJson(Map<String, dynamic> json) =>
      _$SearchResultsFromJson(json);
}
