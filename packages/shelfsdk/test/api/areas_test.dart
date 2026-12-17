import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

import '../support/fake_server.dart';

/// A fixture of the newest stable corpus version.
Object? _fixture(String name) =>
    jsonDecode(File('test/fixtures/abs/2.38.0/$name.json').readAsStringSync());

/// What a request carried, in the shape the backend's e2e goldens record.
Map<String, Object?> _seen(RequestOptions r) => {
  'method': r.method,
  'path': r.uri.path.replaceFirst('/abs/', ''),
  if (r.uri.queryParameters.isNotEmpty) 'query': r.uri.queryParameters,
  if (r.data != null) 'body': jsonDecode(jsonEncode(r.data)),
};

void main() {
  late FakeServer server;
  late AbsClient client;
  Object? reply = 'OK';

  setUp(() {
    reply = 'OK';
    server = FakeServer(
      (_) => reply is String
          ? ResponseBody.fromString(reply! as String, 200)
          : json(reply!),
    );
    client = AbsClient(
      AbsHttp(
        baseUrl: Uri.parse('https://host/abs'),
        adapter: server,
        accessToken: 'a1',
        refreshToken: 'r1',
      ),
    );
  });

  /// Runs [call] and checks the one request it sent.
  Future<T> sent<T>(
    Future<T> Function() call,
    Map<String, Object?> expected,
  ) async {
    final result = await call();
    expect(server.requests, hasLength(1));
    expect(_seen(server.requests.single), expected);
    return result;
  }

  group('auth', () {
    test('status goes without a token', () async {
      reply = _fixture('status');
      final status = await sent(client.auth.status, {
        'method': 'GET',
        'path': 'status',
      });
      expect(status.app, 'audiobookshelf');
      expect(server.requests.single.headers, isNot(contains('Authorization')));
    });

    test('login asks for tokens and keeps them', () async {
      reply = _fixture('login');
      final user = (reply! as Map)['user'] as Map;
      final (access, refresh) = (user['accessToken'], user['refreshToken']);
      await sent(() => client.auth.login('listener', 'pw'), {
        'method': 'POST',
        'path': 'login',
        'body': {'username': 'listener', 'password': 'pw'},
      });
      expect(server.requests.single.headers['x-return-tokens'], 'true');
      expect(client.http.accessToken, access);
      expect(client.http.refreshToken, refresh);
    });

    test('a sign-in reply printed to a log shows no token', () async {
      reply = _fixture('login');
      final user = (reply! as Map)['user'] as Map;
      final secrets = [
        user['accessToken'],
        user['refreshToken'],
        user['token'],
      ].whereType<String>().toList();
      expect(secrets, isNotEmpty);

      final printed = '${await client.auth.login('listener', 'pw')}';

      expect(printed, contains('listener'));
      for (final secret in secrets) {
        expect(printed, isNot(contains(secret)));
      }
    });

    test(
      'an old server without a refresh token signs in with its token',
      () async {
        reply = {
          'user': {'id': 'u1', 'username': 'old', 'token': 'legacy'},
        };
        await client.auth.login('old', 'pw');
        expect(client.http.accessToken, 'legacy');
        expect(client.http.refreshToken, isNull);
      },
    );

    test('logout names the refresh token', () async {
      await sent(client.auth.logout, {'method': 'POST', 'path': 'logout'});
      expect(server.requests.single.headers['x-refresh-token'], 'r1');
    });
  });

  group('libraries', () {
    test('items with every query field', () async {
      reply = _fixture('library_items__book');
      final page = await sent(
        () => client.libraries.items(
          'lib',
          ItemsQuery(
            limit: 10,
            page: 2,
            sort: 'addedAt',
            descending: true,
            filter: ItemsQuery.filterBy('genres', 'Fiction'),
            collapseSeries: false,
          ),
        ),
        {
          'method': 'GET',
          'path': 'api/libraries/lib/items',
          'query': {
            'limit': '10',
            'page': '2',
            'sort': 'addedAt',
            'desc': '1',
            'filter': 'genres.RmljdGlvbg==',
            'collapseseries': '0',
          },
        },
      );
      expect(page.results(LibraryItem.new), isNotEmpty);
      expect(page.total, greaterThan(0));
    });

    test('items leaves unset fields out', () async {
      reply = _fixture('library_items__book_by_series');
      await sent(
        () => client.libraries.items(
          'lib',
          const ItemsQuery(filter: 'series.eA==', sort: 'sequence'),
        ),
        {
          'method': 'GET',
          'path': 'api/libraries/lib/items',
          'query': {'filter': 'series.eA==', 'sort': 'sequence'},
        },
      );
    });

    test('personalized reads an array of shelves', () async {
      reply = _fixture('personalized__book');
      final shelves = await sent(() => client.libraries.personalized('lib'), {
        'method': 'GET',
        'path': 'api/libraries/lib/personalized',
      });
      expect(shelves.map((s) => s.id), contains('continue-listening'));
    });

    test('get with filter data, search, series page', () async {
      reply = _fixture('library__book');
      final lib = await sent(
        () => client.libraries.get('lib', filterData: true),
        {
          'method': 'GET',
          'path': 'api/libraries/lib',
          'query': {'include': 'filterdata'},
        },
      );
      expect(lib.filterData, isNotNull);

      server.requests.clear();
      reply = _fixture('search__podcast');
      await sent(() => client.libraries.search('lib', 'quiet', limit: 5), {
        'method': 'GET',
        'path': 'api/libraries/lib/search',
        'query': {'q': 'quiet', 'limit': '5'},
      });

      server.requests.clear();
      reply = _fixture('series_list');
      await sent(() => client.libraries.series('lib', page: 0, limit: 10), {
        'method': 'GET',
        'path': 'api/libraries/lib/series',
        'query': {'limit': '10', 'page': '0'},
      });
    });
  });

  group('items and sessions', () {
    test('get expanded with includes', () async {
      reply = _fixture('item__book_chapters');
      final item = await sent(
        () => client.items.get(
          'li',
          expanded: true,
          include: ['progress', 'authors'],
        ),
        {
          'method': 'GET',
          'path': 'api/items/li',
          'query': {'expanded': '1', 'include': 'progress,authors'},
        },
      );
      expect(item.media.chapters, isNotEmpty);
    });

    test('play an episode sends device info', () async {
      reply = _fixture('play__episode');
      final session = await sent(
        () => client.items.play(
          'li',
          const PlayRequest(
            deviceId: 'device-1',
            clientName: 'Vaani',
            clientVersion: '1.0.0',
            deviceName: 'Test phone',
            mediaPlayer: 'Vaani',
          ),
          episodeId: 'ep',
        ),
        {
          'method': 'POST',
          'path': 'api/items/li/play/ep',
          'body': {
            'deviceInfo': {
              'deviceId': 'device-1',
              'clientName': 'Vaani',
              'clientVersion': '1.0.0',
              'deviceName': 'Test phone',
            },
            'mediaPlayer': 'Vaani',
          },
        },
      );
      expect(session.audioTracks, isNotEmpty);
    });

    test('sync sends fractional seconds', () async {
      await sent(
        () => client.sessions.sync(
          's1',
          currentTime: const Duration(minutes: 1, milliseconds: 500),
          timeListened: const Duration(seconds: 15),
        ),
        {
          'method': 'POST',
          'path': 'api/session/s1/sync',
          'body': {'currentTime': 60.5, 'timeListened': 15.0},
        },
      );
    });
  });

  group('me', () {
    const update = ProgressUpdate(
      duration: Duration(minutes: 30),
      progress: 0.1,
      currentTime: Duration(minutes: 3, milliseconds: 250),
    );

    test('progress update and batch', () async {
      await sent(
        () => client.me.updateProgress('li', update, episodeId: 'ep'),
        {
          'method': 'PATCH',
          'path': 'api/me/progress/li/ep',
          'body': {
            'duration': 1800.0,
            'progress': 0.1,
            'currentTime': 180.25,
            'isFinished': false,
            'hideFromContinueListening': false,
          },
        },
      );

      server.requests.clear();
      await sent(
        () => client.me.updateProgressBatch([
          const ProgressUpdate(
            duration: Duration(minutes: 30),
            progress: 0.1,
            currentTime: Duration(minutes: 3, milliseconds: 250),
            libraryItemId: 'li',
            episodeId: 'ep',
          ),
        ]),
        {
          'method': 'PATCH',
          'path': 'api/me/progress/batch/update',
          'body': [
            {
              'libraryItemId': 'li',
              'episodeId': 'ep',
              'duration': 1800.0,
              'progress': 0.1,
              'currentTime': 180.25,
              'isFinished': false,
              'hideFromContinueListening': false,
            },
          ],
        },
      );
    });

    test('bookmarks are keyed by whole seconds', () async {
      reply = {'libraryItemId': 'li', 'time': 42, 'title': 'Mark'};
      final mark = await sent(
        () => client.me.createBookmark(
          'li',
          const Duration(seconds: 42, milliseconds: 700),
          'Mark',
        ),
        {
          'method': 'POST',
          'path': 'api/me/item/li/bookmark',
          'body': {'time': 42, 'title': 'Mark'},
        },
      );
      expect(mark.time, const Duration(seconds: 42));

      server.requests.clear();
      reply = 'OK';
      await sent(
        () => client.me.deleteBookmark('li', const Duration(seconds: 42)),
        {'method': 'DELETE', 'path': 'api/me/item/li/bookmark/42'},
      );
    });

    test('listening sessions page', () async {
      reply = _fixture('listening_sessions');
      await sent(() => client.me.listeningSessions(page: 1, itemsPerPage: 20), {
        'method': 'GET',
        'path': 'api/me/listening-sessions',
        'query': {'itemsPerPage': '20', 'page': '1'},
      });
    });
  });

  group('collections and playlists', () {
    test('create a collection with books', () async {
      reply = _fixture('collection');
      await sent(
        () => client.collections.create(
          libraryId: 'lib',
          name: 'New',
          description: 'About',
          books: ['li'],
        ),
        {
          'method': 'POST',
          'path': 'api/collections',
          'body': {
            'libraryId': 'lib',
            'name': 'New',
            'description': 'About',
            'books': ['li'],
          },
        },
      );
    });

    test('remove an episode from a playlist', () async {
      reply = _fixture('playlist');
      await sent(
        () => client.playlists.removeItem('pl', 'li', episodeId: 'ep'),
        {'method': 'DELETE', 'path': 'api/playlists/pl/item/li/ep'},
      );
    });
  });

  test('a reply that is not a JSON object is a parse error', () async {
    reply = [1, 2];
    await expectLater(client.me.get(), throwsA(isA<AbsParseException>()));
  });
}
