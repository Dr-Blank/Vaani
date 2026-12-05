import 'dart:async';
import 'dart:math';

import 'package:vaani_domain/vaani_domain.dart';

import 'memory_seed.dart';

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
       _shelves = seed.shelves,
       _history = {for (final s in seed.sessions) s.id: s},
       _trackUris = seed.trackUris;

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

  String _newId(String prefix) => '${prefix}_${_nextId++}';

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
    for (final item in _itemsIn(library)) {
      for (final ref in _summary(item).authors) {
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
      hideFromContinueListening: old?.hideFromContinueListening ?? false,
      ebookLocation: old?.ebookLocation,
      ebookProgress: old?.ebookProgress,
    );
    _progress[key] = progress;
    _emit(ProgressChanged(progress));
  }
}

final class _OpenSession {
  _OpenSession({
    required this.item,
    required this.episode,
    required this.title,
    required this.author,
    required this.duration,
    required this.start,
    required this.startedAt,
  }) : position = start;

  final ItemId item;
  final EpisodeId? episode;
  final String title;
  final String? author;
  final Duration duration;
  final Duration start;
  final DateTime startedAt;
  Duration position;
  Duration listened = Duration.zero;
}

final class _Auth implements AuthApi {
  _Auth(this._b);
  final MemoryBackend _b;

  @override
  User get currentUser => _b._user;

  @override
  Future<User> refreshUser() => _b._call(() => _b._user);

  @override
  Future<Map<String, String>> requestHeaders() =>
      _b._call(() => const {'Authorization': 'Bearer memory'});

  @override
  Future<void> logout() => _b._call(() => _b._signedOut = true);
}

final class _Libraries implements LibraryApi {
  _Libraries(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Library>> list() => _b._call(() => _b._visibleLibraries);

  @override
  Future<Library> get(LibraryId id) => _b._call(() => _b._library(id));

  @override
  Future<Paged<ItemSummary>> browse(ItemQuery query) => _b._call(() {
    _b._library(query.libraryId);
    if (query.collapseSeries) _b._need(Capability.collapseSeries);
    final filter = query.filter;
    final matches = [
      for (final item in _b._itemsIn(query.libraryId))
        if (filter == null || _matches(item, filter)) item,
    ];
    _sort(matches, query.sort);
    var entries = [for (final item in matches) _b._summary(item)];
    if (query.collapseSeries && filter is! SeriesFilter) {
      entries = _collapse(entries);
    }
    return Paged(
      items: entries.skip(query.page * query.limit).take(query.limit).toList(),
      page: query.page,
      limit: query.limit,
      total: entries.length,
    );
  });

  bool _matches(ItemDetail item, ItemFilter filter) {
    final summary = _b._summary(item);
    final book = summary is BookSummary ? summary : null;
    bool has(Iterable<String> values, String name) =>
        values.any((v) => v.toLowerCase() == name.toLowerCase());
    return switch (filter) {
      AuthorFilter(:final author) => summary.authors.any(
        (a) => author.id != null
            ? a.id == author.id
            : a.name.toLowerCase() == author.name.toLowerCase(),
      ),
      SeriesFilter(:final series) =>
        book != null &&
            book.series.any(
              (s) => series.id != null
                  ? s.id == series.id
                  : s.name.toLowerCase() == series.name.toLowerCase(),
            ),
      NarratorFilter(:final name) => book != null && has(book.narrators, name),
      GenreFilter(:final name) => has(summary.genres, name),
      TagFilter(:final name) => has(summary.tags, name),
      LanguageFilter(:final name) => has(
        [
          switch (item) {
            BookDetail(:final language) => language,
            PodcastDetail(:final language) => language,
          },
        ].nonNulls,
        name,
      ),
      PublisherFilter(:final name) =>
        item is BookDetail && has([item.publisher].nonNulls, name),
      ProgressFilter(:final state) => _inState(book?.progress, state),
      IssuesFilter() => false,
    };
  }

  static bool _inState(Progress? progress, ProgressState state) {
    final finished = progress?.isFinished ?? false;
    final started = progress != null && progress.position > Duration.zero;
    return switch (state) {
      ProgressState.notStarted => !started && !finished,
      ProgressState.inProgress => started && !finished,
      ProgressState.finished => finished,
      ProgressState.notFinished => !finished,
    };
  }

  void _sort(List<ItemDetail> items, ItemSort sort) {
    if (sort.field == SortField.random) {
      items.shuffle();
      return;
    }
    Comparable<Object?> key(ItemDetail item) {
      final summary = item.summary;
      final author = summary.authors.firstOrNull?.name ?? '';
      return switch (sort.field) {
        SortField.title => (summary.sortTitle ?? summary.title).toLowerCase(),
        SortField.authorName => author.toLowerCase(),
        SortField.authorNameLastFirst => _lastFirst(author).toLowerCase(),
        SortField.publishedYear =>
          item is BookDetail ? item.publishedYear ?? '' : '',
        SortField.addedAt => summary.addedAt ?? DateTime(0),
        SortField.updatedAt => summary.updatedAt ?? DateTime(0),
        SortField.duration => _b._duration(item, null),
        SortField.size =>
          item is BookDetail
              ? item.tracks.fold<int>(0, (sum, t) => sum + (t.size ?? 0))
              : 0,
        SortField.random => 0,
      };
    }

    items.sort((a, b) {
      final order = key(a).compareTo(key(b));
      return sort.descending ? -order : order;
    });
  }

  static String _lastFirst(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) return name;
    return '${parts.last}, ${parts.sublist(0, parts.length - 1).join(' ')}';
  }

  /// Shows each series once, in place of its first book in the list.
  static List<ItemSummary> _collapse(List<ItemSummary> entries) {
    final counts = <SeriesId, int>{};
    for (final entry in entries) {
      if (entry case BookSummary(:final series) when series.isNotEmpty) {
        final id = MemoryBackend._seriesId(series.first);
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    final seen = <SeriesId>{};
    return [
      for (final entry in entries)
        if (entry case BookSummary(:final series) when series.isNotEmpty) ...[
          if (seen.add(MemoryBackend._seriesId(series.first)))
            entry.copyWith(
              collapsedSeries: CollapsedSeries(
                id: MemoryBackend._seriesId(series.first),
                name: series.first.name,
                numBooks: counts[MemoryBackend._seriesId(series.first)]!,
              ),
            ),
        ] else
          entry,
    ];
  }

  @override
  Future<LibraryFilterValues> filterValues(LibraryId id) => _b._call(() {
    _b._library(id);
    final items = _b._itemsIn(id).toList();
    final books = _b._books(items);
    List<String> sorted(Iterable<String?> values) =>
        values.nonNulls.toSet().toList()
          ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return LibraryFilterValues(
      authors: sorted(
        items.expand((i) => i.summary.authors.map((a) => a.name)),
      ),
      series: sorted(books.expand((b) => b.series.map((s) => s.name))),
      narrators: sorted(books.expand((b) => b.narrators)),
      genres: sorted(items.expand((i) => i.summary.genres)),
      tags: sorted(items.expand((i) => i.summary.tags)),
      languages: sorted(
        items.map(
          (i) => switch (i) {
            BookDetail(:final language) => language,
            PodcastDetail(:final language) => language,
          },
        ),
      ),
      publishers: sorted(items.whereType<BookDetail>().map((b) => b.publisher)),
    );
  });
}

final class _Items implements ItemApi {
  _Items(this._b);
  final MemoryBackend _b;

  @override
  Future<ItemDetail> get(ItemId id) =>
      _b._call(() => _b._withProgress(_b._item(id)));

  @override
  ImageRef cover(ItemId id) =>
      _b._items[id]?.summary.cover ?? ImageRef(path: 'items/${id.value}/cover');
}

final class _Search implements SearchApi {
  _Search(this._b);
  final MemoryBackend _b;

  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) => _b._call(() {
    _b._library(library);
    final q = query.trim().toLowerCase();
    bool hit(String? text) => text != null && text.toLowerCase().contains(q);
    final items = _b._itemsIn(library).map(_b._summary).toList();
    final books = items.whereType<BookSummary>().where(
      (b) =>
          hit(b.title) ||
          hit(b.subtitle) ||
          b.authors.any((a) => hit(a.name)) ||
          b.series.any((s) => hit(s.name)) ||
          b.narrators.any(hit),
    );
    final podcasts = items.whereType<PodcastSummary>().where(
      (p) => hit(p.title) || p.authors.any((a) => hit(a.name)),
    );
    List<String> names(Iterable<String> values) =>
        values.where(hit).toSet().take(limit).toList();
    return SearchResults(
      books: books.take(limit).toList(),
      podcasts: podcasts.take(limit).toList(),
      authors: _b
          ._authorsIn(library)
          .where((a) => hit(a.name))
          .take(limit)
          .toList(),
      series: _b
          ._seriesIn(library)
          .where((s) => hit(s.series.name))
          .take(limit)
          .toList(),
      narrators: _b
          ._narratorsIn(library)
          .where((n) => hit(n.name))
          .take(limit)
          .toList(),
      tags: names(items.expand((i) => i.tags)),
      genres: names(items.expand((i) => i.genres)),
    );
  });
}

final class _ProgressApi implements ProgressApi {
  _ProgressApi(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Progress>> all() => _b._call(() => _b._progress.values.toList());

  @override
  Future<Progress?> get(ItemId item, {EpisodeId? episode}) =>
      _b._call(() => _b._progress[MemoryBackend._key(item, episode)]);

  @override
  Future<void> update(Progress progress) => _b._call(() => _save(progress));

  void _save(Progress progress) {
    _b._item(progress.itemId);
    _b._progress[MemoryBackend._key(progress.itemId, progress.episodeId)] =
        progress;
    _b._emit(ProgressChanged(progress));
  }

  @override
  Future<void> updateAll(List<Progress> progress) =>
      _b._call(() => progress.forEach(_save));

  @override
  Future<void> hideFromContinueListening(ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        _b._need(Capability.hideFromContinueListening);
        final key = MemoryBackend._key(item, episode);
        final progress = _b._progress[key];
        if (progress == null) {
          throw NotFoundException('no progress for ${item.value}');
        }
        _b._progress[key] = progress.copyWith(hideFromContinueListening: true);
      });
}

final class _Playback implements PlaybackApi {
  _Playback(this._b);
  final MemoryBackend _b;

  Uri _trackUri(String owner, int position, int index) {
    final uris = _b._trackUris[owner];
    if (uris != null && position < uris.length) return uris[position];
    return Uri(scheme: 'memory', path: '$owner/track/$index');
  }

  @override
  Future<PlaybackSession> start(
    ItemId item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) => _b._call(() {
    final detail = _b._item(item);
    final Episode? ep;
    final List<TrackInfo> tracks;
    final List<Chapter> chapters;
    switch (detail) {
      case BookDetail():
        ep = null;
        tracks = detail.tracks;
        chapters = detail.chapters;
      case PodcastDetail():
        if (episode == null) {
          throw const NotFoundException('podcast needs an episode');
        }
        ep = _b._episode(detail, episode);
        tracks = [?ep.track];
        chapters = ep.chapters;
    }
    if (tracks.isEmpty) throw NotFoundException('no audio in ${item.value}');

    final progress = _b._progress[MemoryBackend._key(item, episode)];
    final start = progress == null || progress.isFinished
        ? Duration.zero
        : progress.position;
    final id = SessionId(_b._newId('ses'));
    final owner = episode?.value ?? item.value;
    _b._open[id] = _OpenSession(
      item: item,
      episode: episode,
      title: ep?.title ?? detail.summary.title,
      author: detail.summary.authors.map((a) => a.name).join(', '),
      duration: _b._duration(detail, ep),
      start: start,
      startedAt: _b._now(),
    );
    return PlaybackSession(
      id: id,
      itemId: item,
      episodeId: episode,
      tracks: [
        for (final (i, track) in tracks.indexed)
          PlayableTrack(
            index: track.index,
            uri: _trackUri(owner, i, track.index),
            startOffset: track.startOffset,
            duration: track.duration,
            mimeType: track.mimeType,
          ),
      ],
      chapters: chapters,
      startPosition: start,
      playMethod: PlayMethod.directPlay,
    );
  });

  _OpenSession _session(SessionId id) =>
      _b._open[id] ?? (throw NotFoundException('session ${id.value}'));

  void _sync(_OpenSession session, Duration position, Duration listened) {
    session
      ..position = position
      ..listened += listened;
    _b._savePosition(
      session.item,
      session.episode,
      position,
      session.duration,
      _b._now(),
    );
  }

  @override
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._call(() => _sync(_session(session), position, timeListened));

  @override
  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._call(() {
    final open = _session(session);
    _sync(open, position, timeListened);
    _b._open.remove(session);
    _b._history[session] = ListeningSession(
      id: session,
      itemId: open.item,
      episodeId: open.episode,
      displayTitle: open.title,
      displayAuthor: open.author,
      duration: open.duration,
      startPosition: open.start,
      currentPosition: open.position,
      timeListening: open.listened,
      startedAt: open.startedAt,
      updatedAt: _b._now(),
      playMethod: PlayMethod.directPlay,
    );
  });

  /// Listening time always counts. The position only moves when the session
  /// is newer than the progress on the server, so a later update made
  /// elsewhere wins.
  @override
  Future<void> syncOffline(List<ListeningSession> sessions) => _b._call(() {
    _b._need(Capability.offlineSessionSync);
    for (final session in sessions) {
      final detail = _b._item(session.itemId);
      _b._history[session.id] = session;
      final key = MemoryBackend._key(session.itemId, session.episodeId);
      final current = _b._progress[key];
      if (current == null || session.updatedAt.isAfter(current.lastUpdate)) {
        final episode = switch ((detail, session.episodeId)) {
          (final PodcastDetail podcast, final EpisodeId id) => _b._episode(
            podcast,
            id,
          ),
          _ => null,
        };
        _b._savePosition(
          session.itemId,
          session.episodeId,
          session.currentPosition,
          _b._duration(detail, episode),
          session.updatedAt,
        );
      }
    }
  });

  @override
  Future<List<DownloadFile>> downloadFiles(ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        if (!_b._user.permissions.download) {
          throw const ForbiddenException('no download permission');
        }
        final detail = _b._item(item);
        final tracks = switch (detail) {
          BookDetail(:final tracks) => tracks,
          final PodcastDetail podcast when episode != null => [
            ?_b._episode(podcast, episode).track,
          ],
          PodcastDetail() => const <TrackInfo>[],
        };
        final owner = episode?.value ?? item.value;
        return [
          for (final (i, track) in tracks.indexed)
            DownloadFile(
              uri: _trackUri(owner, i, track.index),
              relativePath: track.fileName ?? 'track-${track.index}',
              size: track.size,
            ),
        ];
      });
}

final class _Home implements HomeApi {
  _Home(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Shelf>> shelves(LibraryId library) => _b._call(() {
    _b._library(library);
    if (_b._shelves[library.value] case final shelves?) return shelves;
    final items = _b._itemsIn(library).map(_b._summary).toList();
    final listening = [
      for (final item in items)
        if (item case BookSummary(:final progress?)
            when progress.position > Duration.zero &&
                !progress.isFinished &&
                !progress.hideFromContinueListening)
          item,
    ]..sort((a, b) => b.progress!.lastUpdate.compareTo(a.progress!.lastUpdate));
    final recent = [...items]
      ..sort(
        (a, b) =>
            (b.addedAt ?? DateTime(0)).compareTo(a.addedAt ?? DateTime(0)),
      );
    return [
      if (listening.isNotEmpty)
        Shelf.items(
          id: 'continue-listening',
          label: 'Continue Listening',
          entries: listening,
        ),
      if (recent.isNotEmpty)
        Shelf.items(
          id: 'recently-added',
          label: 'Recently Added',
          entries: recent.take(10).toList(),
        ),
    ];
  });
}

Paged<T> _page<T>(List<T> all, int page, int limit) => Paged(
  items: all.skip(page * limit).take(limit).toList(),
  page: page,
  limit: limit,
  total: all.length,
);

final class _Authors implements AuthorApi {
  _Authors(this._b);
  final MemoryBackend _b;

  @override
  Future<Paged<Author>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => _b._call(() {
    _b._library(library);
    return _page(_b._authorsIn(library), page, limit);
  });

  @override
  Future<AuthorDetail> get(AuthorId id) => _b._call(() {
    for (final library in _b._visibleLibraries) {
      final author = _b._authorsIn(library.id).where((a) => a.id == id);
      if (author.isEmpty) continue;
      final books = _b
          ._books(_b._itemsIn(library.id))
          .where((b) => b.authors.any((a) => MemoryBackend._authorId(a) == id))
          .toList();
      final bookIds = {for (final b in books) b.id};
      return AuthorDetail(
        author: author.first,
        books: books,
        series: [
          for (final series in _b._seriesIn(library.id))
            if (series.books.any((b) => bookIds.contains(b.id))) series,
        ],
      );
    }
    throw NotFoundException('author ${id.value}');
  });
}

final class _SeriesApi implements SeriesApi {
  _SeriesApi(this._b);
  final MemoryBackend _b;

  @override
  Future<Paged<SeriesDetail>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => _b._call(() {
    _b._library(library);
    return _page(_b._seriesIn(library), page, limit);
  });

  @override
  Future<SeriesDetail> get(SeriesId id) => _b._call(() {
    for (final library in _b._visibleLibraries) {
      for (final series in _b._seriesIn(library.id)) {
        if (series.series.id == id) return series;
      }
    }
    throw NotFoundException('series ${id.value}');
  });
}

final class _Narrators implements NarratorApi {
  _Narrators(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Narrator>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return _b._narratorsIn(library);
  });
}

final class _Bookmarks implements BookmarkApi {
  _Bookmarks(this._b);
  final MemoryBackend _b;

  int _index(Bookmark bookmark) {
    final i = _b._bookmarks.indexWhere(
      (b) => b.itemId == bookmark.itemId && b.time == bookmark.time,
    );
    if (i < 0) throw NotFoundException('bookmark at ${bookmark.time}');
    return i;
  }

  @override
  Future<List<Bookmark>> all() => _b._call(() => [..._b._bookmarks]);

  @override
  Future<Bookmark> create(ItemId item, Duration time, String title) =>
      _b._call(() {
        _b._item(item);
        final bookmark = Bookmark(
          itemId: item,
          time: time,
          title: title,
          createdAt: _b._now(),
        );
        _b._bookmarks.add(bookmark);
        return bookmark;
      });

  @override
  Future<Bookmark> rename(Bookmark bookmark, String title) => _b._call(() {
    final i = _index(bookmark);
    return _b._bookmarks[i] = _b._bookmarks[i].copyWith(title: title);
  });

  @override
  Future<void> delete(Bookmark bookmark) =>
      _b._call(() => _b._bookmarks.removeAt(_index(bookmark)));
}

final class _Collections implements CollectionApi {
  _Collections(this._b);
  final MemoryBackend _b;

  Collection _get(CollectionId id) {
    final collection = _b._collections[id];
    if (collection == null || !_b._canOpen(collection.libraryId)) {
      throw NotFoundException('collection ${id.value}');
    }
    return collection;
  }

  Collection _put(Collection collection) => _b._collections[collection.id] =
      collection.copyWith(updatedAt: _b._now());

  @override
  Future<List<Collection>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return [
      for (final c in _b._collections.values)
        if (c.libraryId == library) c,
    ];
  });

  @override
  Future<Collection> get(CollectionId id) => _b._call(() => _get(id));

  @override
  Future<Collection> create(
    LibraryId library,
    String name, {
    String? description,
    List<ItemId> items = const [],
  }) => _b._call(() {
    _b._library(library);
    return _put(
      Collection(
        id: CollectionId(_b._newId('col')),
        libraryId: library,
        name: name,
        description: description,
        items: [for (final id in items) _b._summary(_b._item(id))],
      ),
    );
  });

  @override
  Future<Collection> addItem(CollectionId id, ItemId item) => _b._call(() {
    final collection = _get(id);
    if (collection.items.any((i) => i.id == item)) return collection;
    return _put(
      collection.copyWith(
        items: [...collection.items, _b._summary(_b._item(item))],
      ),
    );
  });

  @override
  Future<Collection> removeItem(CollectionId id, ItemId item) => _b._call(() {
    final collection = _get(id);
    return _put(
      collection.copyWith(
        items: [
          for (final i in collection.items)
            if (i.id != item) i,
        ],
      ),
    );
  });

  @override
  Future<void> delete(CollectionId id) =>
      _b._call(() => _b._collections.remove(_get(id).id));
}

final class _Playlists implements PlaylistApi {
  _Playlists(this._b);
  final MemoryBackend _b;

  Playlist _get(PlaylistId id) {
    final playlist = _b._playlists[id];
    if (playlist == null || !_b._canOpen(playlist.libraryId)) {
      throw NotFoundException('playlist ${id.value}');
    }
    return playlist;
  }

  Playlist _put(Playlist playlist) =>
      _b._playlists[playlist.id] = playlist.copyWith(updatedAt: _b._now());

  @override
  Future<List<Playlist>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return [
      for (final p in _b._playlists.values)
        if (p.libraryId == library) p,
    ];
  });

  @override
  Future<Playlist> get(PlaylistId id) => _b._call(() => _get(id));

  @override
  Future<Playlist> create(
    LibraryId library,
    String name, {
    String? description,
  }) => _b._call(() {
    _b._library(library);
    return _put(
      Playlist(
        id: PlaylistId(_b._newId('pl')),
        libraryId: library,
        name: name,
        description: description,
      ),
    );
  });

  @override
  Future<Playlist> addItem(PlaylistId id, ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        final playlist = _get(id);
        final detail = _b._item(item);
        final ep = switch ((detail, episode)) {
          (final PodcastDetail podcast, final EpisodeId e) => _b._episode(
            podcast,
            e,
          ),
          _ => null,
        };
        final entry = PlaylistEntry(item: _b._summary(detail), episode: ep);
        return _put(playlist.copyWith(entries: [...playlist.entries, entry]));
      });

  @override
  Future<Playlist> removeItem(
    PlaylistId id,
    ItemId item, {
    EpisodeId? episode,
  }) => _b._call(() {
    final playlist = _get(id);
    return _put(
      playlist.copyWith(
        entries: [
          for (final e in playlist.entries)
            if (e.item.id != item || e.episode?.id != episode) e,
        ],
      ),
    );
  });

  @override
  Future<void> delete(PlaylistId id) =>
      _b._call(() => _b._playlists.remove(_get(id).id));
}

final class _Podcasts implements PodcastApi {
  _Podcasts(this._b);
  final MemoryBackend _b;

  PodcastDetail _podcast(ItemId id) => switch (_b._item(id)) {
    final PodcastDetail podcast => podcast,
    BookDetail() => throw NotFoundException('${id.value} is not a podcast'),
  };

  /// Memory has no feeds, so nothing is ever new.
  @override
  Future<List<Episode>> checkNewEpisodes(ItemId podcast) => _b._call(() {
    _podcast(podcast);
    return const [];
  });

  @override
  Future<void> downloadEpisodes(ItemId podcast, List<Episode> episodes) =>
      _b._call(() {
        _b._needAdmin();
        _podcast(podcast);
      });
}

final class _Ebooks implements EbookApi {
  _Ebooks(this._b);
  final MemoryBackend _b;

  @override
  Future<DownloadFile> file(ItemId item) => _b._call(() {
    if (_b._item(item) case BookDetail(:final ebook?)) {
      return DownloadFile(
        uri: Uri(scheme: 'memory', path: '${item.value}/ebook'),
        relativePath: ebook.fileName ?? 'ebook.${ebook.format}',
        size: ebook.size,
      );
    }
    throw NotFoundException('no ebook in ${item.value}');
  });
}

final class _Stats implements StatsApi {
  _Stats(this._b);
  final MemoryBackend _b;

  List<ListeningSession> get _newestFirst =>
      _b._history.values.toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  static String _day(DateTime time) {
    final local = time.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${local.year}-${two(local.month)}-${two(local.day)}';
  }

  @override
  Future<ListeningStats> stats() => _b._call(() {
    final sessions = _newestFirst;
    final days = <String, Duration>{};
    final weekdays = <int, Duration>{};
    final items = <ItemId, ItemListening>{};
    var total = Duration.zero;
    for (final s in sessions) {
      total += s.timeListening;
      final day = _day(s.startedAt);
      days[day] = (days[day] ?? Duration.zero) + s.timeListening;
      final weekday = s.startedAt.toLocal().weekday;
      weekdays[weekday] =
          (weekdays[weekday] ?? Duration.zero) + s.timeListening;
      final item = items[s.itemId];
      items[s.itemId] = ItemListening(
        itemId: s.itemId,
        title: s.displayTitle,
        timeListening: (item?.timeListening ?? Duration.zero) + s.timeListening,
      );
    }
    return ListeningStats(
      totalTime: total,
      days: days,
      dayOfWeek: weekdays,
      items: items.values.toList(),
      recentSessions: sessions.take(10).toList(),
    );
  });

  @override
  Future<Paged<ListeningSession>> sessions({int page = 0, int limit = 10}) =>
      _b._call(() => _page(_newestFirst, page, limit));
}

final class _Events implements EventsApi {
  _Events(this._b);
  final MemoryBackend _b;

  @override
  Stream<BackendEvent> get events => _b._events.stream;
}

final class _Admin implements AdminApi {
  _Admin(this._b);
  final MemoryBackend _b;

  @override
  Future<void> scanLibrary(LibraryId library) => _b._call(() {
    _b._needAdmin();
    _b._library(library);
  });
}
