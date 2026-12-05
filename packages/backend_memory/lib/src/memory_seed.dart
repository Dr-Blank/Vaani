import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'memory_seed.freezed.dart';
part 'memory_seed.g.dart';

/// The data a `MemoryBackend` starts with. Anything left empty that the
/// items already describe (authors, series, narrators, filter values, home
/// shelves, stats) is derived from the items.
@freezed
abstract class MemorySeed with _$MemorySeed {
  const factory MemorySeed({
    required ServerInfo server,
    required User user,
    @Default([]) List<Library> libraries,
    @Default([]) List<ItemDetail> items,
    @Default([]) List<Progress> progress,
    @Default([]) List<Bookmark> bookmarks,
    @Default([]) List<Collection> collections,
    @Default([]) List<Playlist> playlists,

    /// Richer author records (description, image); others come from items.
    @Default([]) List<Author> authors,

    /// Series descriptions; membership and order come from items.
    @Default([]) List<Series> series,

    /// Home shelves by library id. A library without an entry gets
    /// continue-listening and recently-added shelves.
    @Default({}) Map<String, List<Shelf>> shelves,

    /// Past listening, newest or oldest first.
    @Default([]) List<ListeningSession> sessions,

    /// Audio to play, by item id (or episode id for podcasts), one URI per
    /// track in track order. Items without an entry get `memory:` URIs.
    @Default({}) Map<String, List<Uri>> trackUris,
  }) = _MemorySeed;

  factory MemorySeed.fromJson(Map<String, dynamic> json) =>
      _$MemorySeedFromJson(json);
}
