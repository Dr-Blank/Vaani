import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';
import 'media.dart';
import 'progress.dart';

part 'item.freezed.dart';
part 'item.g.dart';

/// An item as lists, shelves and search show it.
@Freezed(unionKey: 'kind')
sealed class ItemSummary with _$ItemSummary {
  const factory ItemSummary.book({
    required ItemId id,
    required LibraryId libraryId,
    required String title,
    String? subtitle,
    String? sortTitle,
    @Default([]) List<AuthorRef> authors,
    @Default([]) List<String> narrators,
    @Default([]) List<SeriesRef> series,
    ImageRef? cover,
    Duration? duration,
    DateTime? addedAt,
    DateTime? updatedAt,
    @Default([]) List<String> genres,
    @Default([]) List<String> tags,
    @Default(false) bool explicit,
    @Default(false) bool hasEbook,

    /// Set when the server collapsed a series into this entry while browsing.
    CollapsedSeries? collapsedSeries,
    Progress? progress,
  }) = BookSummary;

  const factory ItemSummary.podcast({
    required ItemId id,
    required LibraryId libraryId,
    required String title,
    String? sortTitle,
    @Default([]) List<AuthorRef> authors,
    ImageRef? cover,
    DateTime? addedAt,
    DateTime? updatedAt,
    @Default([]) List<String> genres,
    @Default([]) List<String> tags,
    @Default(false) bool explicit,
    @Default(0) int numEpisodes,
  }) = PodcastSummary;

  factory ItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemSummaryFromJson(json);
}

@freezed
abstract class CollapsedSeries with _$CollapsedSeries {
  const factory CollapsedSeries({
    required SeriesId id,
    required String name,
    required int numBooks,
  }) = _CollapsedSeries;

  factory CollapsedSeries.fromJson(Map<String, dynamic> json) =>
      _$CollapsedSeriesFromJson(json);
}

enum EpisodeType { full, trailer, bonus }

@freezed
abstract class Episode with _$Episode {
  const factory Episode({
    required EpisodeId id,
    required ItemId itemId,
    required String title,
    String? subtitle,
    String? season,
    String? episode,
    EpisodeType? type,
    DateTime? publishedAt,
    Duration? duration,

    /// HTML.
    String? description,
    @Default([]) List<Chapter> chapters,
    TrackInfo? track,
  }) = _Episode;

  factory Episode.fromJson(Map<String, dynamic> json) =>
      _$EpisodeFromJson(json);
}
