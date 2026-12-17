import 'dart:async';

import 'package:dio/dio.dart' show HttpClientAdapter;
import 'package:logging/logging.dart';
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'call.dart';
import 'jwt.dart';
import 'mappers/common.dart';
import 'mappers/home.dart';
import 'mappers/item.dart';
import 'mappers/lists.dart';
import 'mappers/people.dart';
import 'mappers/progress.dart';
import 'mappers/query.dart';
import 'mappers/server.dart';
import 'mappers/sessions.dart';

final _logger = Logger('AbsBackend');

// Every call maps its reply inside `absCall`: a view throws only when a
// required id is missing, and that must reach the app as a ServerException.

/// [MediaBackend] for Audiobookshelf, on top of shelfsdk. Implements every
/// optional API: ABS is the reference backend.
final class AbsBackend implements MediaBackend {
  AbsBackend._(
    this._api,
    this.server,
    User user,
    this._credentials,
    this._onCredentialsChanged,
  ) : _urls = AbsUrls(_api.baseUrl),
      _user = user {
    _api.http.onTokensChanged = (access, refresh) {
      _credentials = Credentials.tokens(
        accessToken: access,
        refreshToken: refresh,
      );
      _onCredentialsChanged?.call(_credentials);
    };
  }

  /// The server at [baseUrl], or null when it is not Audiobookshelf. Throws
  /// [TooOldException] for servers below 2.26.0, [NetworkException] when
  /// nothing answers and [ServerException] for a 5xx, which says nothing
  /// about what runs behind it.
  static Future<ServerInfo?> probe(
    Uri baseUrl, {
    HttpClientAdapter? adapter,
  }) async {
    final api = absClient(baseUrl, adapter: adapter);
    try {
      final status = await absCall(api.auth.status);
      if (status.app != 'audiobookshelf') return null;
      return mapServerInfo(AbsUrls(api.baseUrl), status);
    } on NotFoundException {
      return null;
    } on ServerException catch (e) {
      if (e.status >= 500) rethrow;
      return null;
    } finally {
      api.close();
    }
  }

  /// Signs in with a username and password. Throws [TooOldException] for
  /// servers below 2.26.0 before sending the password, and
  /// [UnauthorizedException] when the server refuses it.
  static Future<AbsBackend> signIn(
    Uri baseUrl, {
    required String username,
    required String password,
    CredentialsChanged? onCredentialsChanged,
    HttpClientAdapter? adapter,
  }) async {
    final api = absClient(baseUrl, adapter: adapter);
    return _closeOnError(api, () async {
      final server = await _serverInfo(api);
      final user = await absCall(
        () async => mapUser((await api.auth.login(username, password)).user),
      );
      return AbsBackend._(
        api,
        server,
        user,
        _credentialsOf(api),
        onCredentialsChanged,
      );
    });
  }

  static Future<AbsBackend> _closeOnError(
    abs.AbsClient api,
    Future<AbsBackend> Function() build,
  ) async {
    try {
      return await build();
    } catch (_) {
      api.close();
      rethrow;
    }
  }

  /// Opens a backend with stored [credentials], or an API key the user
  /// entered. Renewed tokens are reported through [onCredentialsChanged].
  static Future<AbsBackend> open(
    Uri baseUrl,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
    HttpClientAdapter? adapter,
  }) {
    final api = absClient(
      baseUrl,
      accessToken: switch (credentials) {
        TokenCredentials(:final accessToken) => accessToken,
        ApiKeyCredentials(:final key) => key,
      },
      refreshToken: switch (credentials) {
        TokenCredentials(:final refreshToken) => refreshToken,
        _ => null,
      },
      adapter: adapter,
    );
    return _closeOnError(
      api,
      () => connect(
        api,
        credentials: credentials,
        onCredentialsChanged: onCredentialsChanged,
      ),
    );
  }

  /// Builds a backend for an [api] that is already signed in, e.g. after the
  /// OIDC callback. [credentials] defaults to what [api] holds. Throws
  /// [TooOldException] for servers below 2.26.0.
  static Future<AbsBackend> connect(
    abs.AbsClient api, {
    Credentials? credentials,
    CredentialsChanged? onCredentialsChanged,
  }) async {
    // The first request may already renew a stored, expired access token.
    var current = credentials ?? _credentialsOf(api);
    api.http.onTokensChanged = (access, refresh) {
      current = Credentials.tokens(accessToken: access, refreshToken: refresh);
      onCredentialsChanged?.call(current);
    };
    final server = await _serverInfo(api);
    final user = await absCall(() async => mapUser(await api.me.get()));
    return AbsBackend._(api, server, user, current, onCredentialsChanged);
  }

  static Future<ServerInfo> _serverInfo(abs.AbsClient api) async =>
      mapServerInfo(AbsUrls(api.baseUrl), await absCall(api.auth.status));

  /// A token without a refresh token is an API key.
  static Credentials _credentialsOf(abs.AbsClient api) =>
      switch ((api.http.accessToken, api.http.refreshToken)) {
        (final access?, final refresh?) => Credentials.tokens(
          accessToken: access,
          refreshToken: refresh,
        ),
        (final key?, null) => Credentials.apiKey(key),
        (null, _) => throw const UnauthorizedException('no token'),
      };

  final abs.AbsClient _api;
  final AbsUrls _urls;
  User _user;
  Credentials _credentials;
  final CredentialsChanged? _onCredentialsChanged;

  /// What to store for this account. Changes when tokens are renewed.
  Credentials get credentials => _credentials;

  /// Feed episodes from the last [PodcastApi.checkNewEpisodes], by podcast and
  /// the id given to them there; downloading sends them back as they came.
  final _feedEpisodes = <(ItemId, EpisodeId), abs.PodcastEpisode>{};

  StreamController<BackendEvent>? _events;

  @override
  BackendKind get kind => BackendKind.audiobookshelf;

  @override
  final ServerInfo server;

  @override
  Set<Capability> get capabilities => server.capabilities;

  Map<String, String> get _authHeaders => {
    'Authorization': 'Bearer ${_api.http.accessToken}',
  };

  @override
  late final AuthApi auth = _Auth(this);
  @override
  late final LibraryApi libraries = _Libraries(this);
  @override
  late final ItemApi items = _Items(this);
  @override
  late final SearchApi search = _Search(this);
  @override
  late final ProgressApi progress = _Progress(this);
  @override
  late final PlaybackApi playback = _Playback(this);
  @override
  late final HomeApi home = _Home(this);
  @override
  late final AuthorApi authors = _Authors(this);
  @override
  late final SeriesApi series = _Series(this);
  @override
  late final NarratorApi narrators = _Narrators(this);
  @override
  late final BookmarkApi bookmarks = _Bookmarks(this);
  @override
  late final CollectionApi collections = _Collections(this);
  @override
  late final PlaylistApi playlists = _Playlists(this);
  @override
  late final PodcastApi podcasts = _Podcasts(this);
  @override
  late final EbookApi ebooks = _Ebooks(this);
  @override
  late final StatsApi stats = _Stats(this);
  @override
  late final EventsApi events = _Events(this);
  @override
  late final AdminApi admin = _Admin(this);

  @override
  Future<void> close() async {
    _api.close();
    // Completes only once every listener takes the done event; a paused one
    // never does.
    unawaited(_events?.close());
  }

  Future<abs.LibraryItem> _item(ItemId id) => _api.items.get(
    id.value,
    expanded: true,
    include: ['progress', 'authors'],
  );
}

final class _Auth implements AuthApi {
  _Auth(this._b);
  final AbsBackend _b;

  @override
  User get currentUser => _b._user;

  @override
  Future<User> refreshUser() =>
      absCall(() async => _b._user = mapUser(await _b._api.me.get()));

  /// Renews an access token this close to expiry before handing it out.
  static const _renewWithin = Duration(minutes: 1);

  @override
  Future<Map<String, String>> requestHeaders() async {
    final http = _b._api.http;
    final token = http.accessToken;
    if (token == null) throw const UnauthorizedException('signed out');
    final expiry = jwtExpiry(token);
    if (http.refreshToken != null &&
        expiry != null &&
        expiry.difference(DateTime.now().toUtc()) < _renewWithin) {
      await absCall(http.refresh);
    }
    return _b._authHeaders;
  }

  @override
  Future<void> logout() => absCall(_b._api.auth.logout);
}

final class _Libraries implements LibraryApi {
  _Libraries(this._b);
  final AbsBackend _b;

  @override
  Future<List<Library>> list() => absCall(
    () async =>
        mapEach(await _b._api.libraries.all(), mapLibrary)
          ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder)),
  );

  @override
  Future<Library> get(LibraryId id) => absCall(
    () async =>
        mapLibrary((await _b._api.libraries.get(id.value)).library) ??
        (throw ServerException(
          status: 200,
          message: 'library ${id.value} has an unknown media type',
        )),
  );

  @override
  Future<Paged<ItemSummary>> browse(ItemQuery query) => absCall(() async {
    final page = await _b._api.libraries.items(
      query.libraryId.value,
      itemsRequest(query),
    );
    return Paged(
      items: mapItemSummaries(_b._urls, page.results(abs.LibraryItem.new)),
      page: page.page,
      limit: page.limit,
      total: page.total,
    );
  });

  @override
  Future<LibraryFilterValues> filterValues(LibraryId id) => absCall(
    () async => mapFilterValues(await _b._api.libraries.filterData(id.value)),
  );
}

final class _Items implements ItemApi {
  _Items(this._b);
  final AbsBackend _b;

  @override
  Future<ItemDetail> get(ItemId id) =>
      absCall(() async => mapItemDetail(_b._urls, await _b._item(id)));

  @override
  ImageRef cover(ItemId id) => _b._urls.itemCover(id.value);
}

final class _Search implements SearchApi {
  _Search(this._b);
  final AbsBackend _b;

  /// What ABS uses when the request names no limit.
  static const _serverDefault = 12;

  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) => absCall(
    () async => mapSearch(
      _b._urls,
      await _b._api.libraries.search(
        library.value,
        query,
        limit: limit == _serverDefault ? null : limit,
      ),
      library,
    ),
  );
}

final class _Progress implements ProgressApi {
  _Progress(this._b);
  final AbsBackend _b;

  @override
  Future<List<Progress>> all() => absCall(
    () async => [
      for (final progress in (await _b._api.me.get()).mediaProgress)
        mapProgress(progress),
    ],
  );

  @override
  Future<Progress?> get(ItemId item, {EpisodeId? episode}) =>
      absCallOrNotFound(() async => mapProgress(await _raw(item, episode)));

  Future<abs.MediaProgress> _raw(ItemId item, EpisodeId? episode) =>
      _b._api.me.progress(item.value, episodeId: episode?.value);

  @override
  Future<void> update(Progress progress) => absCall(
    () => _b._api.me.updateProgress(
      progress.itemId.value,
      progressRequest(progress),
      episodeId: progress.episodeId?.value,
    ),
  );

  @override
  Future<void> updateAll(List<Progress> progress) => absCall(
    () => _b._api.me.updateProgressBatch([
      for (final p in progress) progressRequest(p, item: true),
    ]),
  );

  @override
  Future<void> hideFromContinueListening(
    ItemId item, {
    EpisodeId? episode,
  }) async {
    final progress = await absCallOrNotFound(() => _raw(item, episode));
    if (progress == null) return;
    await absCall(() => _b._api.me.removeFromContinueListening(progress.id));
  }
}

final class _Playback implements PlaybackApi {
  _Playback(this._b);
  final AbsBackend _b;

  @override
  Future<PlaybackSession> start(
    ItemId item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) async {
    final session = await absCall(
      () => _b._api.items.play(
        item.value,
        playRequest(client),
        episodeId: episode?.value,
      ),
    );
    if (session.raw['audioTracks'] is! List) {
      throw const ServerException(
        status: 200,
        message: 'session has no tracks',
      );
    }
    final authHeaders = session.playMethod == abs.PlayMethod.transcode
        ? await _b.auth.requestHeaders()
        : const <String, String>{};
    return absCall(
      () async =>
          mapPlaybackSession(_b._urls, session, authHeaders: authHeaders),
    );
  }

  @override
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => absCall(
    () => _b._api.sessions.sync(
      session.value,
      currentTime: position,
      timeListened: timeListened,
    ),
  );

  @override
  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => absCall(
    () => _b._api.sessions.close(
      session.value,
      currentTime: position,
      timeListened: timeListened,
    ),
  );

  @override
  Future<void> syncOffline(List<ListeningSession> sessions) => absCall(
    () => _b._api.sessions.syncLocal([
      for (final session in sessions) localSessionJson(session),
    ]),
  );

  @override
  Future<List<DownloadFile>> downloadFiles(ItemId item, {EpisodeId? episode}) =>
      absCall(() async {
        final libraryItem = await _b._item(item);
        final media = libraryItem.media;
        final files = switch (libraryItem.mediaType) {
          abs.MediaType.book => media.audioFiles.where((file) => !file.exclude),
          abs.MediaType.podcast => [
            for (final e in media.episodes)
              if (episode == null || e.id == episode.value) ?e.audioFile,
          ],
          abs.MediaType.unknown => const <abs.AudioFile>[],
        };
        return [
          for (final file in files)
            DownloadFile(
              uri: _b._urls.fileDownload(item.value, file.ino),
              headers: _b._authHeaders,
              relativePath: itemRelativePath(file.metadata.relPath),
              size: file.metadata.size,
            ),
        ];
      });
}

final class _Home implements HomeApi {
  _Home(this._b);
  final AbsBackend _b;

  @override
  Future<List<Shelf>> shelves(LibraryId library) => absCall(
    () async => mapEach(
      await _b._api.libraries.personalized(library.value),
      (shelf) => mapShelf(_b._urls, shelf, library),
    ),
  );
}

final class _Authors implements AuthorApi {
  _Authors(this._b);
  final AbsBackend _b;

  /// ABS returns every author at once; paging happens here.
  @override
  Future<Paged<Author>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => absCall(() async {
    final authors = await _b._api.libraries.authors(library.value);
    return Paged(
      items: mapEach(
        authors.skip(page * limit).take(limit),
        (author) => mapAuthor(_b._urls, author, library: library),
      ),
      page: page,
      limit: limit,
      total: authors.length,
    );
  });

  @override
  Future<AuthorDetail> get(AuthorId id) => absCall(
    () async => mapAuthorDetail(
      _b._urls,
      await _b._api.authors.get(id.value, include: ['items', 'series']),
    ),
  );
}

final class _Series implements SeriesApi {
  _Series(this._b);
  final AbsBackend _b;

  @override
  Future<Paged<SeriesDetail>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) => absCall(() async {
    final response = await _b._api.libraries.series(
      library.value,
      page: page,
      limit: limit,
    );
    return Paged(
      items: mapEach(
        response.results(abs.Series.new),
        (series) => mapSeriesDetail(_b._urls, series, library: library),
      ),
      page: response.page,
      limit: response.limit,
      total: response.total,
    );
  });

  /// Two requests: the series, then its books in sequence order.
  @override
  Future<SeriesDetail> get(SeriesId id) => absCall(() async {
    final series = await _b._api.series.get(id.value);
    final library = series.libraryId;
    if (library == null) {
      throw const ServerException(
        status: 200,
        message: 'series has no library',
      );
    }
    final books = await _b._api.libraries.items(
      library,
      abs.ItemsQuery(filter: seriesFilter(id), sort: 'sequence'),
    );
    return mapSeriesDetail(
      _b._urls,
      series,
      library: LibraryId(library),
      books: books.results(abs.LibraryItem.new),
    );
  });
}

final class _Narrators implements NarratorApi {
  _Narrators(this._b);
  final AbsBackend _b;

  @override
  Future<List<Narrator>> list(LibraryId library) => absCall(
    () async => [
      for (final narrator in await _b._api.libraries.narrators(library.value))
        mapNarrator(narrator),
    ],
  );
}

final class _Bookmarks implements BookmarkApi {
  _Bookmarks(this._b);
  final AbsBackend _b;

  @override
  Future<List<Bookmark>> all() => absCall(
    () async => [
      for (final bookmark in (await _b._api.me.get()).bookmarks)
        mapBookmark(bookmark),
    ],
  );

  @override
  Future<Bookmark> create(ItemId item, Duration time, String title) => absCall(
    () async =>
        mapBookmark(await _b._api.me.createBookmark(item.value, time, title)),
  );

  @override
  Future<Bookmark> rename(Bookmark bookmark, String title) => absCall(
    () async => mapBookmark(
      await _b._api.me.updateBookmark(
        bookmark.itemId.value,
        bookmark.time,
        title,
      ),
    ),
  );

  @override
  Future<void> delete(Bookmark bookmark) => absCall(
    () => _b._api.me.deleteBookmark(bookmark.itemId.value, bookmark.time),
  );
}

final class _Collections implements CollectionApi {
  _Collections(this._b);
  final AbsBackend _b;

  Future<Collection> _map(Future<abs.Collection> Function() request) =>
      absCall(() async => mapCollection(_b._urls, await request()));

  @override
  Future<List<Collection>> list(LibraryId library) => absCall(
    () async => mapEach(
      (await _b._api.libraries.collections(library.value))
          .results(abs.Collection.new),
      (c) => mapCollection(_b._urls, c),
    ),
  );

  @override
  Future<Collection> get(CollectionId id) =>
      _map(() => _b._api.collections.get(id.value));

  @override
  Future<Collection> create(
    LibraryId library,
    String name, {
    String? description,
    List<ItemId> items = const [],
  }) => _map(
    () => _b._api.collections.create(
      libraryId: library.value,
      name: name,
      description: description,
      books: [for (final item in items) item.value],
    ),
  );

  @override
  Future<Collection> addItem(CollectionId id, ItemId item) =>
      _map(() => _b._api.collections.addBook(id.value, item.value));

  @override
  Future<Collection> removeItem(CollectionId id, ItemId item) =>
      _map(() => _b._api.collections.removeBook(id.value, item.value));

  @override
  Future<void> delete(CollectionId id) =>
      absCall(() => _b._api.collections.delete(id.value));
}

final class _Playlists implements PlaylistApi {
  _Playlists(this._b);
  final AbsBackend _b;

  Future<Playlist> _map(Future<abs.Playlist> Function() request) =>
      absCall(() async => mapPlaylist(_b._urls, await request()));

  @override
  Future<List<Playlist>> list(LibraryId library) => absCall(
    () async => mapEach(
      (await _b._api.libraries.playlists(library.value))
          .results(abs.Playlist.new),
      (p) => mapPlaylist(_b._urls, p),
    ),
  );

  @override
  Future<Playlist> get(PlaylistId id) =>
      _map(() => _b._api.playlists.get(id.value));

  @override
  Future<Playlist> create(
    LibraryId library,
    String name, {
    String? description,
  }) => _map(
    () => _b._api.playlists.create(
      libraryId: library.value,
      name: name,
      description: description,
    ),
  );

  @override
  Future<Playlist> addItem(PlaylistId id, ItemId item, {EpisodeId? episode}) =>
      _map(
        () => _b._api.playlists.addItem(
          id.value,
          item.value,
          episodeId: episode?.value,
        ),
      );

  @override
  Future<Playlist> removeItem(
    PlaylistId id,
    ItemId item, {
    EpisodeId? episode,
  }) => _map(
    () => _b._api.playlists.removeItem(
      id.value,
      item.value,
      episodeId: episode?.value,
    ),
  );

  @override
  Future<void> delete(PlaylistId id) =>
      absCall(() => _b._api.playlists.delete(id.value));
}

final class _Podcasts implements PodcastApi {
  _Podcasts(this._b);
  final AbsBackend _b;

  @override
  Future<List<Episode>> checkNewEpisodes(ItemId podcast) => absCall(() async {
    final episodes = await _b._api.podcasts.checkNew(podcast.value);
    for (final episode in episodes) {
      _b._feedEpisodes[(podcast, feedEpisodeId(episode))] = episode;
    }
    return [for (final episode in episodes) mapFeedEpisode(podcast, episode)];
  });

  /// Takes episodes from [checkNewEpisodes] on this backend.
  @override
  Future<void> downloadEpisodes(ItemId podcast, List<Episode> episodes) async {
    final feed = [
      for (final episode in episodes)
        if (_b._feedEpisodes[(podcast, episode.id)] case final found?)
          found.raw
        else
          throw NotFoundException(
            'episode ${episode.id.value} not from checkNewEpisodes',
          ),
    ];
    await absCall(() => _b._api.podcasts.downloadEpisodes(podcast.value, feed));
  }
}

final class _Ebooks implements EbookApi {
  _Ebooks(this._b);
  final AbsBackend _b;

  @override
  Future<DownloadFile> file(ItemId item) => absCall(() async {
    final libraryItem = await _b._item(item);
    final ebook = libraryItem.mediaType == abs.MediaType.book
        ? libraryItem.media.ebookFile
        : null;
    if (ebook == null) {
      throw NotFoundException('item ${item.value} has no ebook');
    }
    return DownloadFile(
      uri: _b._urls.ebook(item.value),
      headers: _b._authHeaders,
      relativePath: itemRelativePath(ebook.metadata.relPath),
      size: ebook.metadata.size,
    );
  });
}

final class _Stats implements StatsApi {
  _Stats(this._b);
  final AbsBackend _b;

  @override
  Future<ListeningStats> stats() =>
      absCall(() async => mapListeningStats(await _b._api.me.listeningStats()));

  @override
  Future<Paged<ListeningSession>> sessions({int page = 0, int limit = 10}) =>
      absCall(() async {
        final response = await _b._api.me.listeningSessions(
          page: page,
          itemsPerPage: limit,
        );
        return Paged(
          items: [
            for (final session in response.sessions)
              mapListeningSession(session),
          ],
          page: page,
          limit: limit,
          total: response.total,
        );
      });
}

final class _Events implements EventsApi {
  _Events(this._b);
  final AbsBackend _b;

  @override
  Stream<BackendEvent> get events => (_b._events ??= _controller()).stream;

  StreamController<BackendEvent> _controller() {
    final subscriptions = <StreamSubscription<Object?>>[];
    late final StreamController<BackendEvent> controller;
    void forward<T>(Stream<T> stream, BackendEvent? Function(T) toEvent) {
      subscriptions.add(
        stream.listen((value) {
          try {
            if (toEvent(value) case final event?) controller.add(event);
          } on abs.AbsParseException catch (e) {
            _logger.warning('Skipping a live event: ${e.message}');
          }
        }),
      );
    }

    controller = StreamController.broadcast(
      onListen: () {
        final socket = _b._api.socket;
        forward(
          socket.progressUpdated,
          (e) => ProgressChanged(mapProgress(e.data)),
        );
        forward(socket.userUpdated, (user) {
          if (user.id != _b._user.id) return null;
          return UserChanged(_b._user = mapUser(user));
        });
        forward(
          socket.itemUpdated,
          (item) => ItemChanged(ItemId(item.id), LibraryId(item.libraryId)),
        );
        forward(
          socket.itemRemoved,
          (item) => ItemRemoved(ItemId(item.id), LibraryId(item.libraryId)),
        );
        for (final stream in [
          socket.libraryAdded,
          socket.libraryUpdated,
          socket.libraryRemoved,
        ]) {
          forward(stream, (_) => const LibrariesChanged());
        }
      },
      onCancel: () {
        // A new listener may subscribe before these finish cancelling.
        final cancelling = [...subscriptions];
        subscriptions.clear();
        for (final subscription in cancelling) {
          unawaited(subscription.cancel());
        }
      },
    );
    return controller;
  }
}

final class _Admin implements AdminApi {
  _Admin(this._b);
  final AbsBackend _b;

  @override
  Future<void> scanLibrary(LibraryId library) =>
      absCall(() => _b._api.libraries.scan(library.value));
}
