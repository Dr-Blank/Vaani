import 'package:freezed_annotation/freezed_annotation.dart';

import 'item.dart';
import 'media.dart';

part 'item_detail.freezed.dart';
part 'item_detail.g.dart';

enum PodcastType { episodic, serial }

/// An item as the item page and the player need it.
// The summary field is named per case: freezed can't type a shared field whose
// type differs between cases when those types are generated too.
@Freezed(unionKey: 'kind')
sealed class ItemDetail with _$ItemDetail {
  const ItemDetail._();

  const factory ItemDetail.book({
    required BookSummary book,

    /// HTML.
    String? description,
    String? publisher,
    String? publishedYear,
    DateTime? publishedDate,
    String? language,
    String? isbn,
    String? asin,
    @Default(false) bool abridged,

    /// May be empty; the player then treats each track as a chapter.
    @Default([]) List<Chapter> chapters,
    @Default([]) List<TrackInfo> tracks,
    EbookFile? ebook,
    @Default([]) List<LibraryFile> files,
  }) = BookDetail;

  const factory ItemDetail.podcast({
    required PodcastSummary podcast,

    /// HTML.
    String? description,
    String? language,
    Uri? feedUrl,
    PodcastType? podcastType,
    @Default(false) bool autoDownload,
    @Default([]) List<Episode> episodes,
    @Default([]) List<LibraryFile> files,
  }) = PodcastDetail;

  factory ItemDetail.fromJson(Map<String, dynamic> json) =>
      _$ItemDetailFromJson(json);

  ItemSummary get summary => switch (this) {
    BookDetail(:final book) => book,
    PodcastDetail(:final podcast) => podcast,
  };

  /// Bytes of the media files (audio, and a book's ebook); null when no
  /// file's size is known.
  int? get mediaSize {
    final sizes = switch (this) {
      BookDetail(:final tracks, :final ebook) => [
        for (final track in tracks) track.size,
        ebook?.size,
      ],
      PodcastDetail(:final episodes) => [
        for (final episode in episodes) episode.track?.size,
      ],
    }.nonNulls;
    return sizes.isEmpty ? null : sizes.reduce((a, b) => a + b);
  }
}
