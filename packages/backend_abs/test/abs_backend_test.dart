import 'dart:convert';
import 'dart:io';

import 'package:backend_abs/backend_abs.dart';
import 'package:http/http.dart' as http;
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';
import 'mock_adapter.dart';

const _version = '2.38.0';

typedef _Routes = Map<String, http.Response Function(http.Request)>;

/// A server that answers `/status` and `/api/me` from the fixtures, and
/// [routes] for anything else. [socket] stands in for the live connection.
abs.AbsClient _api([_Routes routes = const {}, abs.SocketConnector? socket]) {
  final adapter = MockAdapter((request) async {
    final path = request.url.path;
    if (routes[path] case final route?) return route(request);
    final name = switch (path) {
      '/status' => 'status',
      '/api/me' => 'me',
      _ => null,
    };
    if (name == null) return http.Response('not found', 404);
    return http.Response(fixture(_version, name).readAsStringSync(), 200);
  });
  return abs.AbsClient(
    abs.AbsHttp(
      baseUrl: Uri.parse('https://abs.test'),
      accessToken: 'token',
      adapter: adapter,
    ),
    socketConnector: socket,
  );
}

/// A socket the test sends events on.
final class _Socket implements abs.SocketTransport {
  final _handlers = <String, List<void Function(Object?)>>{};

  void send(String event, Object? data) {
    for (final handler in [...?_handlers[event]]) {
      handler(data);
    }
  }

  @override
  void on(String event, void Function(Object? data) handler) =>
      (_handlers[event] ??= []).add(handler);

  @override
  void off(String event, void Function(Object? data) handler) =>
      _handlers[event]?.remove(handler);

  @override
  void emit(String event, Object? data) {}

  @override
  void connect() {}

  @override
  void dispose() {}
}

Future<AbsBackend> _backend([_Routes routes = const {}]) =>
    AbsBackend.connect(_api(routes));

Map<String, dynamic> _json(String name) =>
    jsonDecode(fixture(_version, name).readAsStringSync())
        as Map<String, dynamic>;

http.Response _ok(Object body) => http.Response(jsonEncode(body), 200);

/// A book whose first audio file sits at [relPath].
http.Response _bookWithFileAt(String relPath) {
  final item = _json('item__book_multifile');
  final file = ((item['media'] as Map)['audioFiles'] as List).first as Map;
  (file['metadata'] as Map)['relPath'] = relPath;
  return _ok(item);
}

Map<String, Object?> _feedEpisode(String url) => {
  'title': 'Pilot',
  'subtitle': '',
  'description': '',
  'descriptionPlain': '',
  'pubDate': 'Mon, 01 Dec 2025 00:00:00 GMT',
  'episodeType': 'full',
  'season': '',
  'episode': '1',
  'author': '',
  'duration': '60',
  'explicit': '',
  'publishedAt': 1764547200000,
  'enclosure': {'url': url, 'type': 'audio/mpeg', 'length': '1'},
};

void main() {
  test('implements every optional API', () async {
    final backend = await _backend();

    final optional = <String, Object?>{
      'home': backend.home,
      'authors': backend.authors,
      'series': backend.series,
      'narrators': backend.narrators,
      'bookmarks': backend.bookmarks,
      'collections': backend.collections,
      'playlists': backend.playlists,
      'podcasts': backend.podcasts,
      'ebooks': backend.ebooks,
      'stats': backend.stats,
      'events': backend.events,
      'admin': backend.admin,
    };
    for (final MapEntry(:key, :value) in optional.entries) {
      expect(value, isNotNull, reason: key);
    }
  });

  test('reports the server version and its capabilities', () async {
    final backend = await _backend();

    expect(backend.server.version, _version);
    expect(backend.capabilities, Capability.values.toSet());
    expect(backend.server.authMethods, contains(AuthMethod.apiKey));
  });

  test('refuses servers older than 2.26.0', () {
    final status = jsonDecode(
      fixture(_version, 'status').readAsStringSync(),
    ) as Map<String, dynamic>;

    expect(
      _backend({
        '/status': (_) => http.Response(
          jsonEncode({...status, 'serverVersion': '2.25.0'}),
          200,
        ),
      }),
      throwsA(isA<TooOldException>()),
    );
  });

  group('probe', () {
    Future<ServerInfo?> probe(http.Response Function() status) =>
        AbsBackend.probe(
          Uri.parse('https://abs.test'),
          adapter: MockAdapter((request) async {
            expect(request.url.path, '/status');
            return status();
          }),
        );

    test('recognises an Audiobookshelf server', () async {
      final info = await probe(() => _ok(_json('status')));

      expect(info?.backendKind, BackendKind.audiobookshelf);
      expect(info?.version, _version);
    });

    test('is null for another app answering /status', () async {
      expect(
        await probe(() => _ok({..._json('status'), 'app': 'jellyfin'})),
        isNull,
      );
    });

    test('is null when /status is missing or not JSON', () async {
      expect(await probe(() => http.Response('nope', 404)), isNull);
      expect(await probe(() => http.Response('<html>', 200)), isNull);
    });

    test('a 5xx is an error, not a verdict on the server', () {
      expect(
        probe(() => http.Response('Bad Gateway', 502)),
        throwsA(isA<ServerException>()),
      );
    });

    test('refuses servers older than 2.26.0', () {
      expect(
        probe(() => _ok({..._json('status'), 'serverVersion': '2.25.0'})),
        throwsA(isA<TooOldException>()),
      );
    });
  });

  test('cover resolves against whichever server URL the account has', () async {
    final backend = await _backend();
    final cover = backend.items.cover(const ItemId('li_1'));

    expect(
      cover.resolve(Uri.parse('https://abs.test'), width: 400).toString(),
      'https://abs.test/api/items/li_1/cover?width=400',
    );
    expect(
      cover.resolve(Uri.parse('http://10.0.0.2:8080/abs/')).toString(),
      'http://10.0.0.2:8080/abs/api/items/li_1/cover',
    );
  });

  test('one unreadable library does not hide the others', () async {
    final body = _json('libraries');
    final libraries = body['libraries'] as List;
    final broken = {...libraries.first as Map}..remove('id');
    final backend = await _backend({
      '/api/libraries': (_) => _ok({
        ...body,
        'libraries': [broken, ...libraries.skip(1)],
      }),
    });

    final ids = [for (final l in await backend.libraries.list()) l.id.value];

    expect(ids, hasLength(libraries.length - 1));
    expect(ids, isNot(contains((libraries.first as Map)['id'])));
  });

  test('a library of an unknown media type is left out', () async {
    final body = _json('libraries');
    final libraries = body['libraries'] as List;
    final backend = await _backend({
      '/api/libraries': (_) => _ok({
        ...body,
        'libraries': [
          {...libraries.first as Map, 'mediaType': 'comics'},
          ...libraries.skip(1),
        ],
      }),
    });

    expect(await backend.libraries.list(), hasLength(libraries.length - 1));
  });

  test('a broken shelf or book does not blank the home page', () async {
    Map<String, Object> shelf(String id, List<Object> entities) => {
      'id': id,
      'label': id,
      'labelStringKey': id,
      'type': 'book',
      'entities': entities,
      'total': entities.length,
    };
    final backend = await _backend({
      '/api/libraries/lib/personalized': (_) => _ok([
        shelf('continue-listening', [
          {'id': 'li_broken', 'mediaType': 'not a type'},
        ]),
        {'id': 'broken-shelf', 'type': 'book'},
        shelf('recently-added', []),
      ]),
    });

    final shelves = await backend.home.shelves(const LibraryId('lib'));

    expect(shelves.map((s) => s.id), ['continue-listening', 'recently-added']);
    expect((shelves.first as ItemShelf).entries, isEmpty);
  });

  group('errors', () {
    test('401 is UnauthorizedException', () async {
      final backend = await _backend({
        '/api/libraries': (_) => http.Response('Unauthorized', 401),
      });

      expect(backend.libraries.list(), throwsA(isA<UnauthorizedException>()));
    });

    test('a 5xx keeps status and body', () async {
      final backend = await _backend({
        '/api/libraries': (_) => http.Response('boom', 500),
      });

      expect(
        backend.libraries.list(),
        throwsA(
          isA<ServerException>()
              .having((e) => e.status, 'status', 500)
              .having((e) => e.body, 'body', 'boom'),
        ),
      );
    });

    test('a body shelfsdk cannot read is ServerException', () async {
      final backend = await _backend({
        '/api/items/x': (_) => http.Response('{"id": 1}', 200),
      });

      expect(
        backend.items.get(const ItemId('x')),
        throwsA(isA<ServerException>()),
      );
    });

    test('progress of an item never started is null, not an error', () async {
      final backend = await _backend();

      expect(await backend.progress.get(const ItemId('new')), isNull);
    });

    test('a reply without the id it needs is ServerException', () async {
      final backend = await _backend({
        '/api/items/x': (_) =>
            _ok({..._json('item__book_chapters')}..remove('id')),
      });

      expect(
        backend.items.get(const ItemId('x')),
        throwsA(isA<ServerException>()),
      );
    });

    test('a listed item without an id is left out', () async {
      final page = _json('library_items__book');
      final items = page['results'] as List;
      final backend = await _backend({
        '/api/libraries/lib/items': (_) => _ok({
          ...page,
          'results': [
            {...items.first as Map}..remove('id'),
            ...items.skip(1),
          ],
        }),
      });

      final browsed = await backend.libraries.browse(
        const ItemQuery(libraryId: LibraryId('lib')),
      );

      expect(browsed.items, hasLength(items.length - 1));
    });

    test('an item of an unknown media type is ServerException', () async {
      final backend = await _backend({
        '/api/items/x': (_) =>
            _ok({..._json('item__book_chapters'), 'mediaType': 'comics'}),
      });

      expect(
        backend.items.get(const ItemId('x')),
        throwsA(isA<ServerException>()),
      );
    });

    test('a dropped connection is NetworkException', () async {
      final backend = await _backend({
        '/api/libraries': (_) => throw http.ClientException('reset'),
      });

      expect(backend.libraries.list(), throwsA(isA<NetworkException>()));
      expect(
        backend.libraries.list(),
        throwsA(isNot(isA<ConnectionRefusedException>())),
      );
    });

    test('a refused connection says so', () async {
      final backend = await _backend({
        '/api/libraries': (_) => throw const SocketException(
          'Connection refused',
          osError: OSError('Connection refused', 111),
        ),
      });

      expect(
        backend.libraries.list(),
        throwsA(isA<ConnectionRefusedException>()),
      );
    });

    test('a failed TLS handshake is NetworkException, not refused', () async {
      final backend = await _backend({
        '/api/libraries': (_) =>
            throw const HandshakeException('CERTIFICATE_VERIFY_FAILED'),
      });

      expect(
        backend.libraries.list(),
        throwsA(
          isA<NetworkException>().having(
            (e) => e,
            'refused',
            isNot(isA<ConnectionRefusedException>()),
          ),
        ),
      );
    });

    test('a body that is not JSON is ServerException', () async {
      final backend = await _backend({
        '/api/libraries': (_) => http.Response('<html>proxy error</html>', 200),
      });

      expect(backend.libraries.list(), throwsA(isA<ServerException>()));
    });
  });

  group('download paths', () {
    test('keep sub-folders inside the item folder', () async {
      final backend = await _backend({
        '/api/items/x': (_) => _bookWithFileAt('CD 1/Part 01.mp3'),
      });

      final files = await backend.playback.downloadFiles(const ItemId('x'));

      expect(files.first.relativePath, 'CD 1/Part 01.mp3');
    });

    for (final path in [
      '../../.bashrc',
      'CD 1/../../x.mp3',
      '/etc/passwd',
      r'..\..\x.mp3',
      r'C:\Users\x.mp3',
      '',
    ]) {
      test('refuse "$path" from the server', () async {
        final backend = await _backend({
          '/api/items/x': (_) => _bookWithFileAt(path),
        });

        expect(
          backend.playback.downloadFiles(const ItemId('x')),
          throwsA(isA<ServerException>()),
        );
      });
    }
  });

  group('ebook progress', () {
    test('is read from the server', () async {
      final backend = await _backend({
        '/api/me/progress/x': (_) => _ok({
          ..._json('progress__book'),
          'ebookLocation': 'epubcfi(/6/4)',
          'ebookProgress': 0.25,
        }),
      });

      final progress = await backend.progress.get(const ItemId('x'));

      expect(progress?.ebookLocation, 'epubcfi(/6/4)');
      expect(progress?.ebookProgress, 0.25);
    });

    test('is sent to the server', () async {
      Map<String, dynamic>? sent;
      final backend = await _backend({
        '/api/me/progress/x': (request) {
          sent = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response('', 200);
        },
      });

      await backend.progress.update(
        Progress(
          itemId: const ItemId('x'),
          position: Duration.zero,
          duration: const Duration(hours: 1),
          fraction: 0,
          lastUpdate: DateTime.utc(2026),
          ebookLocation: 'epubcfi(/6/4)',
          ebookProgress: 0.25,
        ),
      );

      expect(sent, containsPair('ebookLocation', 'epubcfi(/6/4)'));
      expect(sent, containsPair('ebookProgress', 0.25));
    });
  });

  group('podcast downloads', () {
    const url = 'https://feed.test/pilot.mp3';
    _Routes routes(List<String> downloaded) => {
      '/api/podcasts/a/checknew': (_) => _ok({
        'episodes': [_feedEpisode(url)],
      }),
      '/api/podcasts/a/download-episodes': (_) {
        downloaded.add('a');
        return http.Response('', 200);
      },
      '/api/podcasts/b/download-episodes': (_) {
        downloaded.add('b');
        return http.Response('', 200);
      },
    };

    test('download an episode found on the same podcast', () async {
      final downloaded = <String>[];
      final backend = await _backend(routes(downloaded));
      final episodes = await backend.podcasts.checkNewEpisodes(
        const ItemId('a'),
      );

      await backend.podcasts.downloadEpisodes(const ItemId('a'), episodes);

      expect(downloaded, ['a']);
    });

    test('refuse an episode found on another podcast', () async {
      final downloaded = <String>[];
      final backend = await _backend(routes(downloaded));
      final episodes = await backend.podcasts.checkNewEpisodes(
        const ItemId('a'),
      );

      await expectLater(
        backend.podcasts.downloadEpisodes(const ItemId('b'), episodes),
        throwsA(isA<NotFoundException>()),
      );
      expect(downloaded, isEmpty);
    });
  });

  group('events', () {
    test(
      'keep arriving after a listener re-subscribes during cancel',
      () async {
        final socket = _Socket();
        final backend = await AbsBackend.connect(_api(const {}, (_) => socket));
        final events = backend.events.events;

        final cancelling = events.listen((_) {}).cancel();
        final received = <BackendEvent>[];
        final second = events.listen(received.add);
        await cancelling;
        socket.send(
          'library_added',
          (_json('libraries')['libraries'] as List).first,
        );
        await pumpEventQueue();

        expect(received, [isA<LibrariesChanged>()]);
        await second.cancel();
        await backend.close();
      },
    );

    test('a paused listener does not hold up close', () async {
      final backend = await _backend();
      final subscription = backend.events.events.listen((_) {})..pause();

      await backend.close().timeout(const Duration(seconds: 2));

      await subscription.cancel();
    });
  });
}
