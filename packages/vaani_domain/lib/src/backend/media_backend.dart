import 'apis.dart';
import 'server_info.dart';

/// One signed-in connection to one server. The app talks to servers only
/// through this.
abstract interface class MediaBackend {
  BackendKind get kind;
  ServerInfo get server;
  Set<Capability> get capabilities;

  // Every backend has these.
  AuthApi get auth;
  LibraryApi get libraries;
  ItemApi get items;
  SearchApi get search;
  ProgressApi get progress;
  PlaybackApi get playback;

  // Null when the backend lacks the feature; the app hides it.
  HomeApi? get home;
  AuthorApi? get authors;
  SeriesApi? get series;
  NarratorApi? get narrators;
  BookmarkApi? get bookmarks;
  CollectionApi? get collections;
  PlaylistApi? get playlists;
  PodcastApi? get podcasts;
  EbookApi? get ebooks;
  StatsApi? get stats;
  EventsApi? get events;
  AdminApi? get admin;

  /// Closes connections and streams. The backend is unusable afterwards.
  Future<void> close();
}
