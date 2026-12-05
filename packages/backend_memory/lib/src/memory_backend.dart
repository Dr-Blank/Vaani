import 'dart:async';
import 'dart:math';

import 'package:vaani_domain/vaani_domain.dart';

import 'memory_seed.dart';

part 'apis/auth.dart';
part 'apis/catalog.dart';
part 'apis/lists.dart';
part 'apis/media.dart';
part 'apis/people.dart';
part 'apis/playback.dart';

/// The optional sub-APIs of [MediaBackend], to leave some out and act like a
/// backend that lacks them.
enum OptionalApi {
  home,
  authors,
  series,
  narrators,
  bookmarks,
  collections,
  playlists,
  podcasts,
  ebooks,
  stats,
  events,
  admin,
}

/// A [MediaBackend] that keeps everything in memory, starting from a
/// [MemorySeed]. Changes stick for the backend's lifetime and show in later
/// reads, as on a real server.
class MemoryBackend implements MediaBackend {
  MemoryBackend(
    MemorySeed seed, {
    Set<OptionalApi>? optionalApis,
    Set<Capability>? capabilities,
    DateTime Function()? clock,
  }) : server = seed.server,
       _user = seed.user,
       _optional = optionalApis ?? OptionalApi.values.toSet(),
       capabilities = capabilities ?? Capability.values.toSet(),
       _now = clock ?? DateTime.now,
       _libraries = [...seed.libraries],
       _items = {for (final item in seed.items) item.summary.id: item},
       _progress = {
         for (final p in seed.progress) _key(p.itemId, p.episodeId): p,
       },
       _bookmarks = [...seed.bookmarks],
       _collections = {for (final c in seed.collections) c.id: c},
       _playlists = {for (final p in seed.playlists) p.id: p},
       _authorInfo = {for (final a in seed.authors) a.id: a},
       _seriesInfo = {for (final s in seed.series) s.id: s},
       _shelves = {
         for (final MapEntry(:key, :value) in seed.shelves.entries)
           key: List.unmodifiable(value),
       },
       _history = {for (final s in seed.sessions) s.id: s},
       _trackUris = {
         for (final MapEntry(:key, :value) in seed.trackUris.entries)
           key: List.unmodifiable(value),
       };

  @override
  BackendKind get kind => BackendKind.memory;

  @override
  final ServerInfo server;

  @override
  final Set<Capability> capabilities;

  /// While true, every call fails with [NetworkException], as when the
  /// device has no connection.
  bool offline = false;

  final User _user;
  final Set<OptionalApi> _optional;
  final DateTime Function() _now;
  final List<Library> _libraries;
  final Map<ItemId, ItemDetail> _items;
  final Map<String, Progress> _progress;
  final List<Bookmark> _bookmarks;
  final Map<CollectionId, Collection> _collections;
  final Map<PlaylistId, Playlist> _playlists;
  final Map<AuthorId, Author> _authorInfo;
  final Map<SeriesId, Series> _seriesInfo;
  final Map<String, List<Shelf>> _shelves;
  final Map<SessionId, ListeningSession> _history;
  final Map<String, List<Uri>> _trackUris;
  final Map<SessionId, _OpenSession> _open = {};
  final _events = StreamController<BackendEvent>.broadcast();
  var _nextId = 1;
  var _signedOut = false;

  static String _key(ItemId item, EpisodeId? episode) =>
      '${item.value}/${episode?.value ?? ''}';

  // ---- APIs ----

  @override
  late final AuthApi auth = _Auth(this);
  @override
  late final LibraryApi libraries = _Libraries(this);
  @override
  late final ItemApi items = _Items(this);
  @override
  late final SearchApi search = _Search(this);
  @override
  late final ProgressApi progress = _ProgressApi(this);
  @override
  late final PlaybackApi playback = _Playback(this);

  T? _ifHas<T>(OptionalApi api, T value) =>
      _optional.contains(api) ? value : null;

  @override
  HomeApi? get home => _ifHas(OptionalApi.home, _home);
  late final _home = _Home(this);
  @override
  AuthorApi? get authors => _ifHas(OptionalApi.authors, _authorsApi);
  late final _authorsApi = _Authors(this);
  @override
  SeriesApi? get series => _ifHas(OptionalApi.series, _seriesApi);
  late final _seriesApi = _SeriesApi(this);
  @override
  NarratorApi? get narrators => _ifHas(OptionalApi.narrators, _narrators);
  late final _narrators = _Narrators(this);
  @override
  BookmarkApi? get bookmarks => _ifHas(OptionalApi.bookmarks, _bookmarksApi);
  late final _bookmarksApi = _Bookmarks(this);
  @override
  CollectionApi? get collections =>
      _ifHas(OptionalApi.collections, _collectionsApi);
  late final _collectionsApi = _Collections(this);
  @override
  PlaylistApi? get playlists => _ifHas(OptionalApi.playlists, _playlistsApi);
  late final _playlistsApi = _Playlists(this);
  @override
  PodcastApi? get podcasts => _ifHas(OptionalApi.podcasts, _podcasts);
  late final _podcasts = _Podcasts(this);
  @override
  EbookApi? get ebooks => _ifHas(OptionalApi.ebooks, _ebooks);
  late final _ebooks = _Ebooks(this);
  @override
  StatsApi? get stats => _ifHas(OptionalApi.stats, _stats);
  late final _stats = _Stats(this);
  @override
  EventsApi? get events => _ifHas(OptionalApi.events, _eventsApi);
  late final _eventsApi = _Events(this);
  @override
  AdminApi? get admin => _ifHas(OptionalApi.admin, _admin);
  late final _admin = _Admin(this);

  @override
  Future<void> close() async {
    _signedOut = true;
    await _events.close();
  }

  // ---- shared helpers ----

  /// Runs [body] as a server call: fails while offline or signed out.
  Future<T> _call<T>(T Function() body) async {
    if (_signedOut) throw const UnauthorizedException('signed out');
    if (offline) throw const NetworkException('offline');
    return body();
  }

  void _need(Capability capability) {
    if (!capabilities.contains(capability)) {
      throw UnsupportedException(capability: capability);
    }
  }

  void _needAdmin() {
    if (_user.type case UserType.user || UserType.guest) {
      throw const ForbiddenException('admin only');
    }
  }

  /// An id not in use yet; seeded records may already hold `prefix_n`.
  String _newId(String prefix, bool Function(String id) taken) {
    String id;
    do {
      id = '${prefix}_${_nextId++}';
    } while (taken(id));
    return id;
  }

  /// ABS answers 400 when a list gets an item from another library.
  ItemDetail _itemIn(LibraryId library, ItemId id) {
    final item = _item(id);
    if (item.summary.libraryId != library) {
      throw ServerException(
        status: 400,
        message: 'item ${id.value} is in another library',
      );
    }
    return item;
  }

  void _emit(BackendEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  bool _canOpen(LibraryId id) =>
      _user.permissions.accessAllLibraries || _user.libraryIds.contains(id);

  List<Library> get _visibleLibraries => [
    for (final library in _libraries)
      if (_canOpen(library.id)) library,
  ]..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));

  Library _library(LibraryId id) {
    for (final library in _libraries) {
      if (library.id == id && _canOpen(id)) return library;
    }
    throw NotFoundException('library ${id.value}');
  }

  ItemDetail _item(ItemId id) {
    final item = _items[id];
    if (item == null || !_canOpen(item.summary.libraryId)) {
      throw NotFoundException('item ${id.value}');
    }
    return item;
  }

  Iterable<ItemDetail> _itemsIn(LibraryId library) =>
      _items.values.where((item) => item.summary.libraryId == library);

  /// The item as lists show it, with the user's current progress.
  ItemSummary _summary(ItemDetail item) => switch (item) {
    BookDetail(:final book) => book.copyWith(
      progress: _progress[_key(book.id, null)],
    ),
    PodcastDetail(:final podcast) => podcast,
  };

  ItemDetail _withProgress(ItemDetail item) => switch (item) {
    final BookDetail book => book.copyWith(book: _summary(book) as BookSummary),
    final PodcastDetail podcast => podcast,
  };

  Episode _episode(PodcastDetail podcast, EpisodeId id) =>
      podcast.episodes.firstWhere(
        (e) => e.id == id,
        orElse: () => throw NotFoundException('episode ${id.value}'),
      );

  List<BookSummary> _books(Iterable<ItemDetail> items) => [
    for (final item in items)
      if (_summary(item) case final BookSummary book) book,
  ];

  static AuthorId _authorId(AuthorRef ref) => ref.id ?? AuthorId(ref.name);

  static SeriesId _seriesId(SeriesRef ref) => ref.id ?? SeriesId(ref.name);

  static double _sequence(BookSummary book, SeriesId series) {
    final ref = book.series.firstWhere((s) => _seriesId(s) == series);
    return double.tryParse(ref.sequence ?? '') ?? double.infinity;
  }

  List<Author> _authorsIn(LibraryId library) {
    final counts = <AuthorId, (String, int)>{};
    for (final book in _books(_itemsIn(library))) {
      for (final ref in book.authors) {
        final id = _authorId(ref);
        final (_, n) = counts[id] ?? (ref.name, 0);
        counts[id] = (ref.name, n + 1);
      }
    }
    final authors = {
      for (final MapEntry(key: id, value: (name, n)) in counts.entries)
        id:
            _authorInfo[id]?.copyWith(numBooks: n) ??
            Author(id: id, libraryId: library, name: name, numBooks: n),
      for (final author in _authorInfo.values)
        if (author.libraryId == library && !counts.containsKey(author.id))
          author.id: author,
    };
    return authors.values.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }

  List<SeriesDetail> _seriesIn(LibraryId library) {
    final members = <SeriesId, (String, List<BookSummary>)>{};
    for (final book in _books(_itemsIn(library))) {
      for (final ref in book.series) {
        final id = _seriesId(ref);
        (members[id] ??= (ref.name, [])).$2.add(book);
      }
    }
    final details = [
      for (final MapEntry(key: id, value: (name, books)) in members.entries)
        _seriesDetail(library, id, name, books),
    ];
    return details..sort(
      (a, b) =>
          a.series.name.toLowerCase().compareTo(b.series.name.toLowerCase()),
    );
  }

  SeriesDetail _seriesDetail(
    LibraryId library,
    SeriesId id,
    String name,
    List<BookSummary> books,
  ) {
    books.sort((a, b) => _sequence(a, id).compareTo(_sequence(b, id)));
    final info = _seriesInfo[id];
    return SeriesDetail(
      series: Series(
        id: id,
        libraryId: library,
        name: info?.name ?? name,
        description: info?.description,
        numBooks: books.length,
        covers: [for (final book in books.take(4)) ?book.cover],
      ),
      books: books,
    );
  }

  List<Narrator> _narratorsIn(LibraryId library) {
    final counts = <String, int>{};
    for (final book in _books(_itemsIn(library))) {
      for (final name in book.narrators) {
        counts[name] = (counts[name] ?? 0) + 1;
      }
    }
    return [
      for (final MapEntry(:key, :value) in counts.entries)
        Narrator(name: key, numBooks: value),
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }

  Duration _duration(ItemDetail item, Episode? episode) {
    if (episode != null) {
      return episode.duration ?? episode.track?.duration ?? Duration.zero;
    }
    return switch (item) {
      BookDetail(:final book, :final tracks) =>
        book.duration ??
            tracks.fold(Duration.zero, (sum, t) => sum + t.duration),
      PodcastDetail() => Duration.zero,
    };
  }

  /// Saves where the user is, as a session sync or an offline upload does.
  void _savePosition(
    ItemId item,
    EpisodeId? episode,
    Duration position,
    Duration duration,
    DateTime at,
  ) {
    final key = _key(item, episode);
    final old = _progress[key];
    final finished = duration > Duration.zero && position >= duration;
    final progress = Progress(
      itemId: item,
      episodeId: episode,
      position: position,
      duration: duration,
      fraction: duration == Duration.zero
          ? 0
          : min(1, position.inMicroseconds / duration.inMicroseconds),
      isFinished: finished || (old?.isFinished ?? false),
      finishedAt: old?.finishedAt ?? (finished ? at : null),
      lastUpdate: at,
      // As on ABS: moving the position brings a hidden item back.
      hideFromContinueListening:
          old != null &&
          old.hideFromContinueListening &&
          old.position == position,
      ebookLocation: old?.ebookLocation,
      ebookProgress: old?.ebookProgress,
    );
    _progress[key] = progress;
    _emit(ProgressChanged(progress));
  }
}

Paged<T> _page<T>(List<T> all, int page, int limit) => Paged(
  items: all.skip(page * limit).take(limit).toList(),
  page: page,
  limit: limit,
  total: all.length,
);
