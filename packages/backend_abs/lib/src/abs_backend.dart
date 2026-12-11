import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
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
    _api.onTokensChanged = (access, refresh) {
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
  static Future<ServerInfo?> probe(Uri baseUrl, {http.Client? client}) async {
    final api = abs.AudiobookshelfApi(baseUrl: baseUrl, client: client);
    try {
      final status = await absCall(
        (onResponse) => api.server.status(responseErrorHandler: onResponse),
      );
      if (status.app != 'audiobookshelf') return null;
      return mapServerInfo(AbsUrls(api.baseUrl), status);
    } on NotFoundException {
      return null;
    } on ServerException catch (e) {
      if (e.status >= 500) rethrow;
      return null;
    } finally {
      if (client == null) api.dispose();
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
    http.Client? client,
  }) async {
    final api = abs.AudiobookshelfApi(baseUrl: baseUrl, client: client);
    return _disposeOnError(api, client, () async {
      final server = await _serverInfo(api);
      final login = await absCall(
        (onResponse) => api.server.login(
          username: username,
          password: password,
          returnTokens: true,
          responseErrorHandler: onResponse,
        ),
      );
      return AbsBackend._(
        api,
        server,
        mapUser(login.user),
        _credentialsOf(api),
        onCredentialsChanged,
      );
    });
  }

  /// Frees [api] if [build] fails, unless the caller owns its [client].
  static Future<AbsBackend> _disposeOnError(
    abs.AudiobookshelfApi api,
    http.Client? client,
    Future<AbsBackend> Function() build,
  ) async {
    try {
      return await build();
    } catch (_) {
      if (client == null) api.dispose();
      rethrow;
    }
  }

  /// Opens a backend with stored [credentials], or an API key the user
  /// entered. Renewed tokens are reported through [onCredentialsChanged].
  static Future<AbsBackend> open(
    Uri baseUrl,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
    http.Client? client,
  }) {
    final api = abs.AudiobookshelfApi(
      baseUrl: baseUrl,
      token: switch (credentials) {
        TokenCredentials(:final accessToken) => accessToken,
        ApiKeyCredentials(:final key) => key,
      },
      refreshToken: switch (credentials) {
        TokenCredentials(:final refreshToken) => refreshToken,
        _ => null,
      },
      client: client,
    );
    return _disposeOnError(
      api,
      client,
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
    abs.AudiobookshelfApi api, {
    Credentials? credentials,
    CredentialsChanged? onCredentialsChanged,
  }) async {
    // The first request may already renew a stored, expired access token.
    var current = credentials ?? _credentialsOf(api);
    api.onTokensChanged = (access, refresh) {
      current = Credentials.tokens(accessToken: access, refreshToken: refresh);
      onCredentialsChanged?.call(current);
    };
    final server = await _serverInfo(api);
    final user = await absCall(
      (onResponse) => api.me.getUser(responseErrorHandler: onResponse),
    );
    return AbsBackend._(
      api,
      server,
      mapUser(user),
      current,
      onCredentialsChanged,
    );
  }

  static Future<ServerInfo> _serverInfo(abs.AudiobookshelfApi api) async =>
      mapServerInfo(
        AbsUrls(api.baseUrl),
        await absCall(
          (onResponse) => api.server.status(responseErrorHandler: onResponse),
        ),
      );

  /// A token without a refresh token is an API key.
  static Credentials _credentialsOf(abs.AudiobookshelfApi api) =>
      switch ((api.token, api.refreshToken)) {
        (final access?, final refresh?) => Credentials.tokens(
          accessToken: access,
          refreshToken: refresh,
        ),
        (final key?, null) => Credentials.apiKey(key),
        (null, _) => throw const UnauthorizedException('no token'),
      };

  final abs.AudiobookshelfApi _api;
  final AbsUrls _urls;
  User _user;
  Credentials _credentials;
  final CredentialsChanged? _onCredentialsChanged;

  /// What to store for this account. Changes when tokens are renewed.
  Credentials get credentials => _credentials;

  /// The shelfsdk client behind this backend, for app code that still calls
  /// shelfsdk directly. It shares this backend's tokens and their renewal;
  /// it is closed with the backend.
  abs.AudiobookshelfApi get legacyApi => _api;

  /// Feed episodes from the last [PodcastApi.checkNewEpisodes], by podcast and
  /// the id given to them there; downloading needs their enclosures.
  final _feedEpisodes = <(ItemId, EpisodeId), abs.PodcastFeedEpisode>{};

  StreamController<BackendEvent>? _events;

  @override
  BackendKind get kind => BackendKind.audiobookshelf;

  @override
  final ServerInfo server;

  @override
  Set<Capability> get capabilities => server.capabilities;

  Map<String, String> get _authHeaders => {
    'Authorization': 'Bearer ${_api.token}',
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
    _api.socket.dispose();
    _api.client.close();
    // Completes only once every listener takes the done event; a paused one
    // never does.
    unawaited(_events?.close());
  }

  Future<abs.User> _me() => absCall(
    (onResponse) => _api.me.getUser(responseErrorHandler: onResponse),
  );

  Future<abs.LibraryItem> _item(ItemId id) => absCall(
    (onResponse) => _api.items.get(
      libraryItemId: id.value,
      parameters: const abs.GetItemReqParams(
        expanded: true,
        include: [
          abs.GetItemIncludeOption.progress,
          abs.GetItemIncludeOption.authors,
        ],
      ),
      responseErrorHandler: onResponse,
    ),
  );

  /// For endpoints shelfsdk has no method for.
  Future<void> _post(String path, Object body) => absCallOrNull(
    (onResponse) => _api.post(
      path: path,
      jsonObject: body,
      requiresAuth: true,
      responseErrorHandler: onResponse,
    ),
  );
}

final class _Auth implements AuthApi {
  _Auth(this._b);
  final AbsBackend _b;

  @override
  User get currentUser => _b._user;

  @override
  Future<User> refreshUser() async => _b._user = mapUser(await _b._me());

  /// Renews an access token this close to expiry before handing it out.
  static const _renewWithin = Duration(minutes: 1);

  @override
  Future<Map<String, String>> requestHeaders() async {
    final api = _b._api;
    final token = api.token;
    if (token == null) throw const UnauthorizedException('signed out');
    final expiry = jwtExpiry(token);
    if (api.refreshToken != null &&
        expiry != null &&
        expiry.difference(DateTime.now().toUtc()) < _renewWithin) {
      final renewed = await absCallOrNull<bool>((_) => api.refresh());
      if (renewed != true) {
        throw const UnauthorizedException('refresh token refused');
      }
    }
    return _b._authHeaders;
  }

  @override
  Future<void> logout() => absCallOrNull(
    (onResponse) => _b._api.server.logout(responseErrorHandler: onResponse),
  );
}

final class _Libraries implements LibraryApi {
  _Libraries(this._b);
  final AbsBackend _b;

  @override
  Future<List<Library>> list() async {
    final libraries = await absCall(
      (onResponse) => _b._api.libraries.getAll(
        responseErrorHandler: onResponse,
        onLibraryError: (json, error) => _logger.warning(
          'Skipping library ${json['id']}: failed to parse',
          error,
        ),
      ),
    );
    return [for (final library in libraries) mapLibrary(library)]
      ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
  }

  @override
  Future<Library> get(LibraryId id) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.get(
        libraryId: id.value,
        responseErrorHandler: onResponse,
      ),
    );
    return mapLibrary(response.library);
  }

  @override
  Future<Paged<ItemSummary>> browse(ItemQuery query) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.getItems(
        libraryId: query.libraryId.value,
        parameters: itemsRequest(query),
        responseErrorHandler: onResponse,
      ),
    );
    return Paged(
      items: [
        for (final item in response.results) mapItemSummary(_b._urls, item),
      ],
      page: response.page,
      limit: response.limit,
      total: response.total,
    );
  }

  @override
  Future<LibraryFilterValues> filterValues(LibraryId id) async =>
      mapFilterValues(
        await absCall(
          (onResponse) => _b._api.libraries.getFilterData(
            libraryId: id.value,
            responseErrorHandler: onResponse,
          ),
        ),
      );
}

final class _Items implements ItemApi {
  _Items(this._b);
  final AbsBackend _b;

  @override
  Future<ItemDetail> get(ItemId id) async =>
      mapItemDetail(_b._urls, await _b._item(id));

  @override
  ImageRef cover(ItemId id) => _b._urls.itemCover(id.value);
}

final class _Search implements SearchApi {
  _Search(this._b);
  final AbsBackend _b;

  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.search(
        libraryId: library.value,
        query: query,
        limit: limit,
        responseErrorHandler: onResponse,
      ),
    );
    return mapSearch(_b._urls, response, library);
  }
}

final class _Progress implements ProgressApi {
  _Progress(this._b);
  final AbsBackend _b;

  @override
  Future<List<Progress>> all() async => [
    for (final progress in (await _b._me()).mediaProgress ?? const [])
      mapProgress(progress),
  ];

  @override
  Future<Progress?> get(ItemId item, {EpisodeId? episode}) async {
    final progress = await _raw(item, episode);
    return progress == null ? null : mapProgress(progress);
  }

  Future<abs.MediaProgress?> _raw(ItemId item, EpisodeId? episode) =>
      absCallOrNotFound(
        (onResponse) => _b._api.me.getMediaProgress(
          libraryItemId: item.value,
          episodeId: episode?.value,
          responseErrorHandler: onResponse,
        ),
      );

  @override
  Future<void> update(Progress progress) => absCallOrNull(
    (onResponse) => _b._api.me.createUpdateMediaProgress(
      libraryItemId: progress.itemId.value,
      episodeId: progress.episodeId?.value,
      parameters: progressRequest(progress),
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<void> updateAll(List<Progress> progress) => absCallOrNull(
    (onResponse) => _b._api.me.batchCreateUpdateMediaProgress(
      parameters: [
        for (final p in progress)
          abs.BatchCreateUpdateProgressReqParams(
            libraryItemId: p.itemId.value,
            episodeId: p.episodeId?.value,
            parameters: progressRequest(p),
          ),
      ],
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<void> hideFromContinueListening(
    ItemId item, {
    EpisodeId? episode,
  }) async {
    final progress = await _raw(item, episode);
    if (progress == null) return;
    await absCallOrNull(
      (onResponse) => _b._api.me.removeFromContinueListening(
        mediaProgressId: progress.id,
        responseErrorHandler: onResponse,
      ),
    );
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
      (onResponse) => _b._api.items.play(
        libraryItemId: item.value,
        episodeId: episode?.value,
        parameters: playRequest(client),
        responseErrorHandler: onResponse,
      ),
    );
    if (session is! abs.PlaybackSessionExpanded) {
      throw const ServerException(
        status: 200,
        message: 'session has no tracks',
      );
    }
    return mapPlaybackSession(_b._urls, session, authHeaders: _b._authHeaders);
  }

  @override
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._post('/api/session/${session.value}/sync', {
    'currentTime': position.inMicroseconds / 1e6,
    'timeListened': timeListened.inMicroseconds / 1e6,
  });

  @override
  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._post('/api/session/${session.value}/close', {
    'currentTime': position.inMicroseconds / 1e6,
    'timeListened': timeListened.inMicroseconds / 1e6,
  });

  @override
  Future<void> syncOffline(List<ListeningSession> sessions) =>
      _b._post('/api/session/local-all', {
        'sessions': [for (final session in sessions) localSessionJson(session)],
      });

  @override
  Future<List<DownloadFile>> downloadFiles(
    ItemId item, {
    EpisodeId? episode,
  }) async {
    final media = (await _b._item(item)).media;
    final files = switch (media) {
      abs.BookExpanded(:final audioFiles) ||
      abs.Book(:final audioFiles) => audioFiles.where((file) => !file.exclude),
      abs.PodcastExpanded(:final episodes) || abs.Podcast(:final episodes) => [
        for (final e in episodes)
          if (episode == null || e.id == episode.value) e.audioFile,
      ],
      _ => const <abs.AudioFile>[],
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
  }
}

final class _Home implements HomeApi {
  _Home(this._b);
  final AbsBackend _b;

  @override
  Future<List<Shelf>> shelves(LibraryId library) async {
    final shelves = await absCall(
      (onResponse) => _b._api.libraries.getPersonalized(
        libraryId: library.value,
        responseErrorHandler: onResponse,
        onItemError: (json, error) => _logger.warning(
          'Skipping shelf entry ${json['id']}: failed to parse',
          error,
        ),
      ),
    );
    return [for (final shelf in shelves) mapShelf(_b._urls, shelf, library)];
  }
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
  }) async {
    final authors = await absCall(
      (onResponse) => _b._api.libraries.getAuthors(
        libraryId: library.value,
        responseErrorHandler: onResponse,
      ),
    );
    return Paged(
      items: [
        for (final author in authors.skip(page * limit).take(limit))
          mapAuthor(_b._urls, author, library: library),
      ],
      page: page,
      limit: limit,
      total: authors.length,
    );
  }

  @override
  Future<AuthorDetail> get(AuthorId id) async {
    final author = await absCall(
      (onResponse) => _b._api.authors.get(
        authorId: id.value,
        parameters: const abs.GetAuthorReqParams(
          include: [
            abs.GetAuthorIncludeOption.items,
            abs.GetAuthorIncludeOption.series,
          ],
        ),
        responseErrorHandler: onResponse,
      ),
    );
    return mapAuthorDetail(_b._urls, author);
  }
}

final class _Series implements SeriesApi {
  _Series(this._b);
  final AbsBackend _b;

  @override
  Future<Paged<SeriesDetail>> list(
    LibraryId library, {
    int page = 0,
    int limit = 50,
  }) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.getSeries(
        libraryId: library.value,
        parameters: abs.GetLibrarysSeriesReqParams(limit: limit, page: page),
        responseErrorHandler: onResponse,
      ),
    );
    return Paged(
      items: [
        for (final series in response.results)
          mapSeriesDetail(_b._urls, series, library: library),
      ],
      page: response.page,
      limit: response.limit,
      total: response.total,
    );
  }

  /// Two requests: the series, then its books in sequence order.
  @override
  Future<SeriesDetail> get(SeriesId id) async {
    final series = await absCall(
      (onResponse) => _b._api.series.get(
        seriesId: id.value,
        responseErrorHandler: onResponse,
      ),
    );
    final library = series.libraryId;
    if (library == null) {
      throw const ServerException(
        status: 200,
        message: 'series has no library',
      );
    }
    final books = await absCall(
      (onResponse) => _b._api.libraries.getItems(
        libraryId: library,
        parameters: abs.GetLibrarysItemsReqParams(
          filter: abs.SeriesFilter(id.value),
          sort: 'sequence',
        ),
        responseErrorHandler: onResponse,
      ),
    );
    return mapSeriesDetail(
      _b._urls,
      series,
      library: LibraryId(library),
      books: books.results,
    );
  }
}

final class _Narrators implements NarratorApi {
  _Narrators(this._b);
  final AbsBackend _b;

  @override
  Future<List<Narrator>> list(LibraryId library) => absCall(
    (onResponse) => _b._api.getJson(
      path: '/api/libraries/${library.value}/narrators',
      requiresAuth: true,
      responseErrorHandler: onResponse,
      fromJson: (json) => [
        for (final narrator in (json as Map)['narrators'] as List)
          mapNarrator(abs.Narrator.fromJson(narrator as Map<String, dynamic>)),
      ],
    ),
  );
}

final class _Bookmarks implements BookmarkApi {
  _Bookmarks(this._b);
  final AbsBackend _b;

  @override
  Future<List<Bookmark>> all() async {
    final user = await _b._me();
    return [
      for (final bookmark
          in user.mapOrNull((user) => user.bookmarks) ?? const [])
        mapBookmark(bookmark),
    ];
  }

  @override
  Future<Bookmark> create(ItemId item, Duration time, String title) async =>
      mapBookmark(
        await absCall(
          (onResponse) => _b._api.me.createBookmark(
            libraryItemId: item.value,
            time: time,
            title: title,
            responseErrorHandler: onResponse,
          ),
        ),
      );

  @override
  Future<Bookmark> rename(Bookmark bookmark, String title) async => mapBookmark(
    await absCall(
      (onResponse) => _b._api.me.updateBookmark(
        libraryItemId: bookmark.itemId.value,
        time: bookmark.time,
        title: title,
        responseErrorHandler: onResponse,
      ),
    ),
  );

  @override
  Future<void> delete(Bookmark bookmark) => absCallOrNull(
    (onResponse) => _b._api.me.removeBookmark(
      libraryItemId: bookmark.itemId.value,
      time: bookmark.time,
      responseErrorHandler: onResponse,
    ),
  );
}

final class _Collections implements CollectionApi {
  _Collections(this._b);
  final AbsBackend _b;

  Future<Collection> _map(
    Future<abs.Collection?> Function(abs.ResponseErrorHandler) request,
  ) async => mapCollection(_b._urls, await absCall(request));

  @override
  Future<List<Collection>> list(LibraryId library) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.getCollections(
        libraryId: library.value,
        responseErrorHandler: onResponse,
      ),
    );
    return [for (final c in response.results) mapCollection(_b._urls, c)];
  }

  @override
  Future<Collection> get(CollectionId id) => _map(
    (onResponse) => _b._api.collections.get(
      collectionId: id.value,
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<Collection> create(
    LibraryId library,
    String name, {
    String? description,
    List<ItemId> items = const [],
  }) => _map(
    (onResponse) => _b._api.collections.create(
      parameters: abs.CreateCollectionReqParams(
        libraryId: library.value,
        name: name,
        description: description,
        books: [for (final item in items) item.value],
      ),
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<Collection> addItem(CollectionId id, ItemId item) => _map(
    (onResponse) => _b._api.collections.addBook(
      collectionId: id.value,
      libraryItemId: item.value,
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<Collection> removeItem(CollectionId id, ItemId item) => _map(
    (onResponse) => _b._api.collections.removeBook(
      collectionId: id.value,
      libraryItemId: item.value,
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<void> delete(CollectionId id) => absCallOrNull(
    (onResponse) => _b._api.collections.delete(
      collectionId: id.value,
      responseErrorHandler: onResponse,
    ),
  );
}

final class _Playlists implements PlaylistApi {
  _Playlists(this._b);
  final AbsBackend _b;

  Future<Playlist> _map(
    Future<abs.Playlist?> Function(abs.ResponseErrorHandler) request,
  ) async => mapPlaylist(_b._urls, await absCall(request));

  @override
  Future<List<Playlist>> list(LibraryId library) async {
    final response = await absCall(
      (onResponse) => _b._api.libraries.getUserPlaylists(
        libraryId: library.value,
        responseErrorHandler: onResponse,
      ),
    );
    return [for (final p in response.results) mapPlaylist(_b._urls, p)];
  }

  @override
  Future<Playlist> get(PlaylistId id) => _map(
    (onResponse) => _b._api.playlists.get(
      playlistId: id.value,
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<Playlist> create(
    LibraryId library,
    String name, {
    String? description,
  }) => _map(
    (onResponse) => _b._api.playlists.create(
      parameters: abs.CreatePlaylistReqParams(
        libraryId: library.value,
        name: name,
        description: description,
      ),
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<Playlist> addItem(PlaylistId id, ItemId item, {EpisodeId? episode}) =>
      _map(
        (onResponse) => _b._api.playlists.addItem(
          playlistId: id.value,
          libraryItemId: item.value,
          episodeId: episode?.value,
          responseErrorHandler: onResponse,
        ),
      );

  @override
  Future<Playlist> removeItem(
    PlaylistId id,
    ItemId item, {
    EpisodeId? episode,
  }) => _map(
    (onResponse) => _b._api.playlists.removeItem(
      playlistId: id.value,
      libraryItemId: item.value,
      episodeId: episode?.value,
      responseErrorHandler: onResponse,
    ),
  );

  @override
  Future<void> delete(PlaylistId id) => absCallOrNull(
    (onResponse) => _b._api.playlists.delete(
      playlistId: id.value,
      responseErrorHandler: onResponse,
    ),
  );
}

final class _Podcasts implements PodcastApi {
  _Podcasts(this._b);
  final AbsBackend _b;

  @override
  Future<List<Episode>> checkNewEpisodes(ItemId podcast) async {
    final episodes = await absCall(
      (onResponse) => _b._api.podcasts.checkForNewEpisodes(
        libraryItemId: podcast.value,
        responseErrorHandler: onResponse,
      ),
    );
    for (final episode in episodes) {
      _b._feedEpisodes[(podcast, feedEpisodeId(episode))] = episode;
    }
    return [for (final episode in episodes) mapFeedEpisode(podcast, episode)];
  }

  /// Takes episodes from [checkNewEpisodes] on this backend.
  @override
  Future<void> downloadEpisodes(ItemId podcast, List<Episode> episodes) =>
      absCallOrNull(
        (onResponse) => _b._api.podcasts.downloadEpisodes(
          libraryItemId: podcast.value,
          parameters: [
            for (final episode in episodes)
              if (_b._feedEpisodes[(podcast, episode.id)] case final feed?)
                abs.DownloadPodcastEpisodesReqParams(
                  season: feed.season,
                  episode: feed.episode,
                  episodeType: feed.episodeType,
                  title: feed.title,
                  subtitle: feed.subtitle,
                  description: feed.description,
                  enclosure: feed.enclosure,
                  pubDate: feed.pubDate,
                  publishedAt: feed.publishedAt,
                )
              else
                throw NotFoundException(
                  'episode ${episode.id.value} not from checkNewEpisodes',
                ),
          ],
          responseErrorHandler: onResponse,
        ),
      );
}

final class _Ebooks implements EbookApi {
  _Ebooks(this._b);
  final AbsBackend _b;

  @override
  Future<DownloadFile> file(ItemId item) async {
    final ebook = switch ((await _b._item(item)).media) {
      abs.BookExpanded(:final ebookFile) ||
      abs.Book(:final ebookFile) => ebookFile,
      _ => null,
    };
    if (ebook == null) {
      throw NotFoundException('item ${item.value} has no ebook');
    }
    return DownloadFile(
      uri: _b._urls.ebook(item.value),
      headers: _b._authHeaders,
      relativePath: itemRelativePath(ebook.metadata.relPath),
      size: ebook.metadata.size,
    );
  }
}

final class _Stats implements StatsApi {
  _Stats(this._b);
  final AbsBackend _b;

  @override
  Future<ListeningStats> stats() async => mapListeningStats(
    await absCall(
      (onResponse) => _b._api.me.getStats(responseErrorHandler: onResponse),
    ),
  );

  @override
  Future<Paged<ListeningSession>> sessions({
    int page = 0,
    int limit = 10,
  }) async {
    final response = await absCall(
      (onResponse) => _b._api.me.getSessions(
        parameters: abs.GetUserSessionsReqParams(
          itemsPerPage: limit,
          page: page,
        ),
        responseErrorHandler: onResponse,
      ),
    );
    return Paged(
      items: [
        for (final session in response.sessions) mapListeningSession(session),
      ],
      page: page,
      limit: limit,
      total: response.total,
    );
  }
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
          if (toEvent(value) case final event?) controller.add(event);
        }),
      );
    }

    controller = StreamController.broadcast(
      onListen: () {
        final socket = _b._api.socket..init();
        forward(
          socket.userEvents.onUserItemProgressUpdated,
          (e) => ProgressChanged(mapProgress(e.data)),
        );
        forward(socket.userEvents.onUserUpdated, (user) {
          if (user.id != _b._user.id) return null;
          return UserChanged(_b._user = mapUser(user));
        });
        forward(
          socket.itemEvents.onItemUpdated,
          (item) => ItemChanged(ItemId(item.id), LibraryId(item.libraryId)),
        );
        forward(
          socket.itemEvents.onItemRemoved,
          (item) => ItemRemoved(ItemId(item.id), LibraryId(item.libraryId)),
        );
        for (final stream in [
          socket.libraryEvents.onLibraryAdded,
          socket.libraryEvents.onLibraryUpdated,
          socket.libraryEvents.onLibraryRemoved,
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
  Future<void> scanLibrary(LibraryId library) => absCallOrNull(
    (onResponse) => _b._api.libraries.scanFolders(
      libraryId: library.value,
      responseErrorHandler: onResponse,
    ),
  );
}
