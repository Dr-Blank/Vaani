import 'package:freezed_annotation/freezed_annotation.dart';

import 'item.dart';
import 'people.dart';

part 'shelf.freezed.dart';
part 'shelf.g.dart';

/// A row on the home page. The kind of row decides what its entries are.
@Freezed(unionKey: 'kind')
sealed class Shelf with _$Shelf {
  const factory Shelf.items({
    required String id,
    required String label,
    @Default([]) List<ItemSummary> entries,
  }) = ItemShelf;

  const factory Shelf.series({
    required String id,
    required String label,
    @Default([]) List<SeriesDetail> entries,
  }) = SeriesShelf;

  const factory Shelf.authors({
    required String id,
    required String label,
    @Default([]) List<Author> entries,
  }) = AuthorShelf;

  const factory Shelf.episodes({
    required String id,
    required String label,
    @Default([]) List<EpisodeEntry> entries,
  }) = EpisodeShelf;

  const factory Shelf.narrators({
    required String id,
    required String label,
    @Default([]) List<Narrator> entries,
  }) = NarratorShelf;

  factory Shelf.fromJson(Map<String, dynamic> json) => _$ShelfFromJson(json);
}

@freezed
abstract class EpisodeEntry with _$EpisodeEntry {
  const factory EpisodeEntry({
    required PodcastSummary podcast,
    required Episode episode,
  }) = _EpisodeEntry;

  factory EpisodeEntry.fromJson(Map<String, dynamic> json) =>
      _$EpisodeEntryFromJson(json);
}
