import '../ids.dart';
import '../models/item.dart';
import '../models/item_detail.dart';
import '../models/library.dart';
import '../models/lists.dart';
import '../models/media.dart';
import '../models/people.dart';
import '../models/playback.dart';
import '../models/progress.dart';
import '../models/query.dart';
import '../models/shelf.dart';
import '../models/user.dart';
import 'events.dart';

// Every method throws a `BackendException` on failure.

abstract interface class AuthApi {
  /// The user this backend was created for.
  User get currentUser;

  /// Fetches the user again, e.g. after permissions changed.
  Future<User> refreshUser();

  /// Headers that authenticate a request the app makes itself, such as a
  /// download or a cover fetch. Fetch them right before each request: tokens
  /// expire, and this renews one that is about to.
  Future<Map<String, String>> requestHeaders();

  /// Ends the session on the server. The backend is unusable afterwards.
  Future<void> logout();
}

abstract interface class LibraryApi {
  /// Libraries this user can open, in display order.
  Future<List<Library>> list();

  Future<Library> get(LibraryId id);

  Future<Paged<ItemSummary>> browse(ItemQuery query);

  Future<LibraryFilterValues> filterValues(LibraryId id);
}

abstract interface class ItemApi {
  Future<ItemDetail> get(ItemId id);

  /// Built locally, no request.
  ImageRef cover(ItemId id);
}

abstract interface class SearchApi {
  Future<SearchResults> search(LibraryId library, String query, {int limit});
}

abstract interface class ProgressApi {
  /// All progress of the current user.
  Future<List<Progress>> all();

  /// Null when the item was never started.
  Future<Progress?> get(ItemId item, {EpisodeId? episode});

  Future<void> update(Progress progress);

  /// One request with [Capability.batchProgressUpdate], one per entry without.
  Future<void> updateAll(List<Progress> progress);

  /// Needs [Capability.hideFromContinueListening].
  Future<void> hideFromContinueListening(ItemId item, {EpisodeId? episode});
}

abstract interface class PlaybackApi {
  Future<PlaybackSession> start(
    ItemId item, {
    EpisodeId? episode,
    required PlaybackClient client,
  });

  /// Reports position and time listened since the last sync.
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  });

  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  });

  /// Uploads sessions played offline. Needs [Capability.offlineSessionSync].
  Future<void> syncOffline(List<ListeningSession> sessions);

  /// Files to fetch so the item plays offline.
  Future<List<DownloadFile>> downloadFiles(ItemId item, {EpisodeId? episode});
}

abstract interface class HomeApi {
  Future<List<Shelf>> shelves(LibraryId library);
}

abstract interface class AuthorApi {
  Future<Paged<Author>> list(LibraryId library, {int page, int limit});

  Future<AuthorDetail> get(AuthorId id);
}

abstract interface class SeriesApi {
  Future<Paged<SeriesDetail>> list(LibraryId library, {int page, int limit});

  Future<SeriesDetail> get(SeriesId id);
}

abstract interface class NarratorApi {
  Future<List<Narrator>> list(LibraryId library);
}

abstract interface class BookmarkApi {
  Future<List<Bookmark>> all();

  Future<Bookmark> create(ItemId item, Duration time, String title);

  Future<Bookmark> rename(Bookmark bookmark, String title);

  Future<void> delete(Bookmark bookmark);
}

abstract interface class CollectionApi {
  Future<List<Collection>> list(LibraryId library);

  Future<Collection> get(CollectionId id);

  Future<Collection> create(
    LibraryId library,
    String name, {
    String? description,
    List<ItemId> items,
  });

  Future<Collection> addItem(CollectionId id, ItemId item);

  Future<Collection> removeItem(CollectionId id, ItemId item);

  Future<void> delete(CollectionId id);
}

abstract interface class PlaylistApi {
  Future<List<Playlist>> list(LibraryId library);

  Future<Playlist> get(PlaylistId id);

  Future<Playlist> create(
    LibraryId library,
    String name, {
    String? description,
  });

  Future<Playlist> addItem(PlaylistId id, ItemId item, {EpisodeId? episode});

  Future<Playlist> removeItem(PlaylistId id, ItemId item, {EpisodeId? episode});

  Future<void> delete(PlaylistId id);
}

abstract interface class PodcastApi {
  /// Episodes in the feed that the server has not downloaded yet.
  Future<List<Episode>> checkNewEpisodes(ItemId podcast);

  /// Asks the server to download [episodes] from the feed. Admin only.
  Future<void> downloadEpisodes(ItemId podcast, List<Episode> episodes);
}

abstract interface class EbookApi {
  Future<DownloadFile> file(ItemId item);
}

abstract interface class StatsApi {
  Future<ListeningStats> stats();

  /// Newest first.
  Future<Paged<ListeningSession>> sessions({int page, int limit});
}

abstract interface class EventsApi {
  /// Starts listening on first subscription; the backend reconnects itself.
  Stream<BackendEvent> get events;
}

/// Server administration. Small for now; grows when the app needs it.
abstract interface class AdminApi {
  Future<void> scanLibrary(LibraryId library);
}
