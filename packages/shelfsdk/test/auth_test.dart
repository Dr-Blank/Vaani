import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:test/test.dart';

/// A server whose `/api/me` accepts only the bearer token in [valid], and
/// whose `/auth/refresh` swaps refresh token `r<n>` for `a<n+1>`/`r<n+1>`.
class _Server {
  _Server({this.refreshWorks = true});

  final bool refreshWorks;
  String valid = 'a1';
  final requests = <http.Request>[];
  int get refreshCalls =>
      requests.where((r) => r.url.path == '/auth/refresh').length;

  /// Holds `/auth/refresh` until completed, to line up concurrent requests.
  Completer<void>? holdRefresh;

  late final client = MockClient((request) async {
    requests.add(request);
    switch (request.url.path) {
      case '/auth/refresh':
        await holdRefresh?.future;
        final sent = request.headers['x-refresh-token']!;
        if (!refreshWorks) return http.Response('{"error":"bad"}', 401);
        final n = int.parse(sent.substring(1)) + 1;
        valid = 'a$n';
        return http.Response(
          jsonEncode({
            'user': {'accessToken': 'a$n', 'refreshToken': 'r$n'},
          }),
          200,
        );
      case '/api/me' || '/logout':
        return request.headers['authorization'] == 'Bearer $valid'
            ? http.Response('{}', 200)
            : http.Response('Unauthorized', 401);
      case '/login':
        return http.Response('Unauthorized', 401);
    }
    return http.Response('not found', 404);
  });

  AudiobookshelfApi api({String? token = 'a0', String? refreshToken = 'r0'}) =>
      AudiobookshelfApi(
        baseUrl: Uri.parse('https://abs.test'),
        token: token,
        refreshToken: refreshToken,
        client: client,
      );
}

Future<http.Response> _me(AudiobookshelfApi api) =>
    api.get(path: 'api/me', requiresAuth: true);

Map<String, dynamic> _fixture(String version, String name) =>
    jsonDecode(File('test/fixtures/abs/$version/$name.json').readAsStringSync())
        as Map<String, dynamic>;

void main() {
  group('login', () {
    for (final version in ['2.26.0', '3.0.0-beta']) {
      test('on $version asks for and keeps the token pair', () async {
        final login = _fixture(version, 'login');
        final user = login['user'] as Map<String, dynamic>;
        user['accessToken'] = 'access';
        user['refreshToken'] = 'refresh';
        late http.Request sent;
        final api = AudiobookshelfApi(
          baseUrl: Uri.parse('https://abs.test'),
          client: MockClient((request) async {
            sent = request;
            return http.Response(jsonEncode(login), 200);
          }),
        );

        final response = await api.login(
          username: 'u',
          password: 'p',
          returnTokens: true,
        );

        expect(response, isNotNull);
        expect((sent.method, sent.url.path), ('POST', '/login'));
        expect(sent.headers['x-return-tokens'], 'true');
        expect(api.token, 'access');
        expect(api.refreshToken, 'refresh');
      });
    }

    // The app before phase 5 stores api.token and can't renew it.
    test('without returnTokens keeps the legacy token', () async {
      final login = _fixture('2.38.0', 'login');
      (login['user'] as Map<String, dynamic>)
        ..['token'] = 'legacy'
        ..['accessToken'] = 'access'
        ..['refreshToken'] = 'refresh';
      late http.Request sent;
      final api = AudiobookshelfApi(
        baseUrl: Uri.parse('https://abs.test'),
        client: MockClient((request) async {
          sent = request;
          return http.Response(jsonEncode(login), 200);
        }),
      );

      await api.login(username: 'u', password: 'p');

      expect(sent.headers, isNot(contains('x-return-tokens')));
      expect(api.token, 'legacy');
      expect(api.refreshToken, isNull);
    });

    test('falls back to the legacy token when no pair is sent', () async {
      final login = _fixture('2.26.0', 'login');
      (login['user'] as Map<String, dynamic>)
        ..remove('accessToken')
        ..remove('refreshToken')
        ..['token'] = 'legacy';
      final api = AudiobookshelfApi(
        baseUrl: Uri.parse('https://abs.test'),
        client: MockClient((_) async => http.Response(jsonEncode(login), 200)),
      );

      await api.login(username: 'u', password: 'p');

      expect(api.token, 'legacy');
      expect(api.refreshToken, isNull);
    });

    test('a refused login does not try to refresh', () async {
      final server = _Server();
      final api = server.api();

      final response = await api.login(username: 'u', password: 'wrong');

      expect(response, isNull);
      expect(server.requests.map((r) => r.url.path), ['/login']);
      expect(server.refreshCalls, 0);
    });
  });

  group('401', () {
    test('refreshes once, retries, and reports the new pair', () async {
      final server = _Server();
      final changed = <(String, String)>[];
      final api = server.api()..onTokensChanged = (a, r) => changed.add((a, r));

      final response = await _me(api);

      expect(response.statusCode, 200);
      expect(server.refreshCalls, 1);
      expect(api.token, 'a1');
      expect(api.refreshToken, 'r1');
      expect(changed, [('a1', 'r1')]);
    });

    test('concurrent 401s share one refresh', () async {
      final server = _Server()..holdRefresh = Completer();
      final api = server.api();

      final calls = [_me(api), _me(api), _me(api)];
      await pumpEventQueue();
      server.holdRefresh!.complete();
      final responses = await Future.wait(calls);

      expect(responses.map((r) => r.statusCode), everyElement(200));
      expect(server.refreshCalls, 1);
    });

    test('a refused refresh returns the 401 and keeps the tokens', () async {
      final server = _Server(refreshWorks: false);
      final api = server.api();
      http.Response? reported;

      final response = await api.get(
        path: 'api/me',
        requiresAuth: true,
        responseErrorHandler: (r, [_]) => reported = r,
      );

      expect(response.statusCode, 401);
      expect(reported?.statusCode, 401);
      expect(server.refreshCalls, 1);
      expect(api.token, 'a0');
      expect(api.refreshToken, 'r0');
    });

    test('without a refresh token (API key) is returned as is', () async {
      final server = _Server();
      final api = server.api(token: 'key', refreshToken: null);

      final response = await _me(api);

      expect(response.statusCode, 401);
      expect(server.requests.map((r) => r.url.path), ['/api/me']);
    });
  });

  test('logout sends the refresh token and forgets both tokens', () async {
    final server = _Server()..valid = 'a0';
    final api = server.api();

    await api.server.logout();

    final logout = server.requests.singleWhere((r) => r.url.path == '/logout');
    expect(logout.headers['x-refresh-token'], 'r0');
    expect(api.token, isNull);
    expect(api.refreshToken, isNull);
  });

  test('logout after a renewal names the renewed refresh token', () async {
    final server = _Server();
    final api = server.api();

    await api.server.logout();

    final logouts = server.requests.where((r) => r.url.path == '/logout');
    expect(logouts.map((r) => r.headers['x-refresh-token']), ['r0', 'r1']);
    expect(api.token, isNull);
  });

  test('a refresh does not overwrite tokens set while it ran', () async {
    final server = _Server()..holdRefresh = Completer();
    final api = server.api();

    final refreshing = api.refresh();
    await pumpEventQueue();
    api
      ..token = 'other-user'
      ..refreshToken = 'other-refresh';
    server.holdRefresh!.complete();
    await refreshing;

    expect(api.token, 'other-user');
    expect(api.refreshToken, 'other-refresh');
  });
}
