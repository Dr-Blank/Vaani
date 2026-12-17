import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

import '../support/fake_server.dart';

AbsHttp client(
  FakeServer server, {
  String base = 'https://host/abs',
  String? access = 'a1',
  String? refresh = 'r1',
  Map<String, String> extraHeaders = const {},
  TokensChanged? onTokensChanged,
}) => AbsHttp(
  baseUrl: Uri.parse(base),
  adapter: server,
  extraHeaders: extraHeaders,
  accessToken: access,
  refreshToken: refresh,
  onTokensChanged: onTokensChanged,
  retryDelay: Duration.zero,
);

/// Server where `a2` is the only valid access token and `auth/refresh`
/// trades `r1` for `a2`/`r2`.
Reply rotatingServer({Duration refreshDelay = Duration.zero}) => (r) async {
  if (r.uri.path.endsWith('auth/refresh')) {
    await Future<void>.delayed(refreshDelay);
    return r.headers['x-refresh-token'] == 'r1'
        ? json({
            'user': {'accessToken': 'a2', 'refreshToken': 'r2'},
          })
        : status(401);
  }
  return r.headers['Authorization'] == 'Bearer a2'
      ? json({'ok': true})
      : status(401);
};

void main() {
  test(
    'keeps a reverse-proxy subpath, with or without a leading slash',
    () async {
      final server = FakeServer((_) => json({}));
      final http = client(server);
      await http.send('GET', 'api/me');
      await http.send('GET', '/api/libraries');
      expect(server.paths, ['/abs/api/me', '/abs/api/libraries']);
    },
  );

  test('serverRoot keeps user info, drops query, adds the trailing slash', () {
    expect(
      serverRoot(Uri.parse('https://u:p@host:8443/abs?x=1#f')).toString(),
      'https://u:p@host:8443/abs/',
    );
    expect(serverRoot(Uri.parse('http://host')).toString(), 'http://host/');
  });

  test('sends extra headers on every request, the refresh included', () async {
    final server = FakeServer(rotatingServer());
    final http = client(server, extraHeaders: {'CF-Access-Client-Id': 'cid'});
    await http.send('GET', 'api/me');
    expect(server.requests, hasLength(3));
    for (final r in server.requests) {
      expect(r.headers['CF-Access-Client-Id'], 'cid');
    }
  });

  test('adds the bearer token, but not to sign-in or refresh paths', () async {
    final server = FakeServer((_) => json({}));
    final http = client(server);
    await http.send('GET', 'api/me');
    await http.send('POST', 'login', body: {'username': 'u'});
    await http.send('GET', 'auth/openid/callback');
    expect(server.requests[0].headers['Authorization'], 'Bearer a1');
    expect(server.requests[1].headers, isNot(contains('Authorization')));
    expect(server.requests[2].headers, isNot(contains('Authorization')));
  });

  test('on 401 refreshes, stores the new pair and retries once', () async {
    final server = FakeServer(rotatingServer());
    final changed = <(String, String)>[];
    final http = client(server, onTokensChanged: (a, r) => changed.add((a, r)));
    final res = await http.send('GET', 'api/me');
    expect(res.data, {'ok': true});
    expect(server.paths, ['/abs/api/me', '/abs/auth/refresh', '/abs/api/me']);
    expect(server.requests[1].headers['x-refresh-token'], 'r1');
    expect(changed, [('a2', 'r2')]);
    expect((http.accessToken, http.refreshToken), ('a2', 'r2'));
  });

  test('requests failing with 401 together share one refresh', () async {
    final server = FakeServer(
      rotatingServer(refreshDelay: const Duration(milliseconds: 20)),
    );
    final http = client(server);
    await Future.wait([
      for (var i = 0; i < 3; i++) http.send('GET', 'api/items/$i'),
    ]);
    expect(server.paths.where((p) => p.endsWith('auth/refresh')), hasLength(1));
  });

  test('a retried logout names the renewed refresh token', () async {
    final server = FakeServer(rotatingServer());
    final http = client(server);
    await http.send('POST', 'logout', headers: {'x-refresh-token': 'r1'});
    expect(server.requests.last.headers['x-refresh-token'], 'r2');
  });

  test('with no access token but a refresh token, a 401 refreshes', () async {
    final server = FakeServer(rotatingServer());
    final http = client(server, access: null);
    expect((await http.send('GET', 'api/me')).data, {'ok': true});
    expect(server.requests.last.headers['Authorization'], 'Bearer a2');
  });

  test('after a refused refresh, later 401s do not refresh again', () async {
    final server = FakeServer(rotatingServer());
    final http = client(server, refresh: 'stale');
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsAuthException>()),
    );
    server.requests.clear();
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsAuthException>()),
    );
    expect(server.paths, ['/abs/api/me']);
  });

  test('an error body read as bytes is decoded as UTF-8', () async {
    final server = FakeServer(
      (_) => ResponseBody.fromBytes(utf8.encode('Fehler: Hörbuch'), 500),
    );
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/x', responseType: ResponseType.bytes),
      throwsA(
        isA<AbsHttpException>().having(
          (e) => e.body,
          'body',
          'Fehler: Hörbuch',
        ),
      ),
    );
  });

  test('cutting an error body never splits a character', () {
    final e = AbsHttpException(
      method: 'GET',
      path: 'p',
      statusCode: 500,
      body: '${'x' * (AbsHttpException.maxBody - 1)}😀tail',
    );
    expect(e.body, 'x' * (AbsHttpException.maxBody - 1));
  });

  test('a GET cancelled while waiting to retry stops at once', () async {
    final cancel = CancelToken();
    final server = FakeServer((r) {
      Timer(const Duration(milliseconds: 50), cancel.cancel);
      throw offline(r);
    });
    final http = AbsHttp(
      baseUrl: Uri.parse('https://host'),
      adapter: server,
      retryDelay: const Duration(seconds: 5),
    );
    final watch = Stopwatch()..start();
    await expectLater(
      http.send('GET', 'api/me', cancelToken: cancel),
      throwsA(isA<AbsException>()),
    );
    expect(watch.elapsed, lessThan(const Duration(seconds: 1)));
    expect(server.requests, hasLength(1));
  });

  test('a refused refresh means signed out', () async {
    final server = FakeServer(rotatingServer());
    final http = client(server, refresh: 'stale');
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsAuthException>()),
    );
  });

  test('a refresh hitting a server error is not "signed out"', () async {
    final server = FakeServer(
      (r) => r.uri.path.endsWith('auth/refresh') ? status(503) : status(401),
    );
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(
        isA<AbsHttpException>().having((e) => e.statusCode, 'status', 503),
      ),
    );
    expect(http.refreshToken, 'r1');
  });

  test('a refresh that cannot reach the server is a network error', () async {
    final server = FakeServer(
      (r) =>
          r.uri.path.endsWith('auth/refresh') ? throw offline(r) : status(401),
    );
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsNetworkException>()),
    );
  });

  test('without a refresh token (API key) a 401 means signed out', () async {
    final server = FakeServer((_) => status(401));
    final http = client(server, refresh: null);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsAuthException>()),
    );
    expect(server.paths, ['/abs/api/me']);
  });

  test('a 401 after a successful refresh is not retried again', () async {
    final server = FakeServer(
      (r) => r.uri.path.endsWith('auth/refresh')
          ? json({
              'user': {'accessToken': 'a2', 'refreshToken': 'r2'},
            })
          : status(401),
    );
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsAuthException>()),
    );
    expect(server.requests, hasLength(3));
  });

  test('retries a GET after a network error, not a POST', () async {
    var failures = 1;
    final server = FakeServer((r) {
      if (failures-- > 0) throw offline(r);
      return json({'ok': true});
    });
    final http = client(server);
    expect((await http.send('GET', 'api/me')).data, {'ok': true});
    expect(server.requests, hasLength(2));

    failures = 1;
    server.requests.clear();
    await expectLater(
      http.send('POST', 'api/session/x/sync'),
      throwsA(isA<AbsNetworkException>()),
    );
    expect(server.requests, hasLength(1));
  });

  test('gives up after the set number of GET retries', () async {
    final server = FakeServer((r) => throw offline(r));
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsNetworkException>()),
    );
    expect(server.requests, hasLength(1 + http.getRetries));
  });

  test('a timeout is a network error', () async {
    final server = FakeServer(
      (r) => throw DioException.receiveTimeout(
        timeout: const Duration(seconds: 1),
        requestOptions: r,
      ),
    );
    final http = client(server);
    await expectLater(
      http.send('POST', 'api/x', timeout: const Duration(seconds: 1)),
      throwsA(isA<AbsNetworkException>()),
    );
  });

  test('other error statuses keep status and the start of the body', () async {
    final server = FakeServer((_) => ResponseBody.fromString('x' * 5000, 404));
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/items/1', responseType: ResponseType.plain),
      throwsA(
        isA<AbsHttpException>()
            .having((e) => e.statusCode, 'status', 404)
            .having(
              (e) => e.body?.length,
              'body length',
              AbsHttpException.maxBody,
            )
            .having((e) => e.toString(), 'text', isNot(contains('xxx'))),
      ),
    );
  });

  test('a refresh reply without a JSON content type still renews', () async {
    final server = FakeServer((r) {
      if (r.uri.path.endsWith('auth/refresh')) {
        return ResponseBody.fromString(
          jsonEncode({
            'user': {'accessToken': 'a2', 'refreshToken': 'r2'},
          }),
          200,
        );
      }
      return r.headers['Authorization'] == 'Bearer a2'
          ? json({'ok': true})
          : status(401);
    });
    final http = client(server);

    await http.send('GET', 'api/me');

    expect((http.accessToken, http.refreshToken), ('a2', 'r2'));
  });

  test('a reply labelled JSON that is not JSON is unreadable, not a network '
      'error', () async {
    final server = FakeServer(
      (_) => ResponseBody.fromString(
        '<html>proxy error</html>',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      ),
    );
    await expectLater(
      client(server).send('GET', 'api/libraries'),
      throwsA(isA<AbsParseException>()),
    );
  });

  test('a cancelled request says so', () async {
    final server = FakeServer(
      (r) => throw DioException.requestCancelled(
        requestOptions: r,
        reason: 'disposed',
      ),
    );
    final http = client(server);
    await expectLater(
      http.send('GET', 'api/me'),
      throwsA(isA<AbsCancelledException>()),
    );
  });

  test('logs carry no tokens, header values or query strings', () async {
    final logs = <String>[];
    Logger.root.level = Level.ALL;
    final sub = Logger.root.onRecord.listen((r) => logs.add(r.message));
    addTearDown(sub.cancel);

    final server = FakeServer(rotatingServer());
    final http = client(server, extraHeaders: {'X-Proxy-Secret': 'hush'});
    await http.send('GET', 'api/me', query: {'token': 'qtok'});

    expect(logs, isNotEmpty);
    expect(logs.any((l) => l.contains('GET /abs/api/me 200')), isTrue);
    for (final secret in ['a1', 'a2', 'r1', 'r2', 'hush', 'qtok']) {
      expect(logs.where((l) => l.contains(secret)), isEmpty, reason: secret);
    }
  });
}
