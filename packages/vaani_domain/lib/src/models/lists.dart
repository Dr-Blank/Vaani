import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';
import 'item.dart';
import 'media.dart';

part 'lists.freezed.dart';
part 'lists.g.dart';

/// A server-wide list of items in one library.
@freezed
abstract class Collection with _$Collection {
  const factory Collection({
    required CollectionId id,
    required LibraryId libraryId,
    required String name,
    String? description,
    ImageRef? cover,
    @Default([]) List<ItemSummary> items,
    DateTime? updatedAt,
  }) = _Collection;

  factory Collection.fromJson(Map<String, dynamic> json) =>
      _$CollectionFromJson(json);
}

/// A user's own list; entries can be single podcast episodes.
@freezed
abstract class Playlist with _$Playlist {
  const factory Playlist({
    required PlaylistId id,
    required LibraryId libraryId,
    required String name,
    String? description,
    ImageRef? cover,
    @Default([]) List<PlaylistEntry> entries,
    DateTime? updatedAt,
  }) = _Playlist;

  factory Playlist.fromJson(Map<String, dynamic> json) =>
      _$PlaylistFromJson(json);
}

@freezed
abstract class PlaylistEntry with _$PlaylistEntry {
  const factory PlaylistEntry({required ItemSummary item, Episode? episode}) =
      _PlaylistEntry;

  factory PlaylistEntry.fromJson(Map<String, dynamic> json) =>
      _$PlaylistEntryFromJson(json);
}

/// Keyed by item and time: ABS gives bookmarks no id of their own.
@freezed
abstract class Bookmark with _$Bookmark {
  const factory Bookmark({
    required ItemId itemId,
    required Duration time,
    required String title,
    DateTime? createdAt,
  }) = _Bookmark;

  factory Bookmark.fromJson(Map<String, dynamic> json) =>
      _$BookmarkFromJson(json);
}
