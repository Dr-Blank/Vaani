import 'dart:convert';

import 'package:backend_abs/backend_abs.dart';
import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';
import 'mock_adapter.dart';

const _version = '2.38.0';
final _base = Uri.parse('https://abs.test');

Map<String, dynamic> _json(String name) =>
    jsonDecode(fixture(_version, name).readAsStringSync())
        as Map<String, dynamic>;

/// The recorded play session as ABS sends it for a transcode: an HLS stream.
Map<String, dynamic> _transcode() {
  final json = _json('play__book')..['playMethod'] = 2;
  for (final track in json['audioTracks'] as List) {
    (track as Map<String, dynamic>)['contentUrl'] = '/hls/s1/output.m3u8';
  }
  return json;
}

/// An unsigned JWT that expires [expiresIn] from now, tagged with [id].
String _jwt(String id, Duration expiresIn) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  final exp = DateTime.now().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  return '${part({'alg': 'none'})}.${part({'id': id, 'exp': exp})}.sig';
}

/// An ABS server that accepts one bearer token at a time and rotates it on
/// `/auth/refresh`.
class _Server {
  _Server({this.version = _version});

  final String version;
  final paths = <String>[];
  late String valid = issue('a0');
  late String refresh = 'r0';
  int _n = 0;

  String issue(String id, [Duration life = const Duration(hours: 1)]) =>
      _jwt(id, life);

  int count(String path) => paths.where((p) => p == path).length;

  late final adapter = MockAdapter((request) async {
    final path = request.url.path;
    paths.add(path);
    switch (path) {
      case '/status':
        return http.Response(
          jsonEncode(_json('status')..['serverVersion'] = version),
          200,
        );
      case '/login':
        if (request.headers['x-return-tokens'] != 'true') {
          return http.Response('legacy login not expected', 400);
        }
        final body = jsonDecode(request.body) as Map;
        if (body['password'] != 'pw') return http.Response('no', 401);
        final login = _json('login');
        (login['user'] as Map)
          ..['accessToken'] = valid
          ..['refreshToken'] = refresh;
        return http.Response(jsonEncode(login), 200);
      case '/auth/refresh':
        if (request.headers['x-refresh-token'] != refresh) {
          return http.Response('{"error":"bad"}', 401);
        }
        _n++;
        valid = issue('a$_n');
        refresh = 'r$_n';
        return http.Response(
          jsonEncode({
            'user': {'accessToken': valid, 'refreshToken': refresh},
          }),
          200,
        );
    }
    if (request.headers['authorization'] != 'Bearer $valid') {
      return http.Response('Unauthorized', 401);
    }
    return switch (path) {
      '/api/me' => http.Response(jsonEncode(_json('me')), 200),
      '/api/libraries' => http.Response(jsonEncode(_json('libraries')), 200),
      '/api/items/li1/play' => http.Response(jsonEncode(_transcode()), 200),
      _ => http.Response('not found', 404),
    };
  });
}

void main() {
  group('signIn', () {
    test('keeps the token pair the server returns', () async {
      final server = _Server();

      final backend = await AbsBackend.signIn(
        _base,
        username: 'u',
        password: 'pw',
        adapter: server.adapter,
      );

      expect(
        backend.credentials,
        Credentials.tokens(accessToken: server.valid, refreshToken: 'r0'),
      );
    });

    test('a server below 2.26.0 fails before the password is sent', () async {
      final server = _Server(version: '2.25.1');

      await expectLater(
        AbsBackend.signIn(
          _base,
          username: 'u',
          password: 'pw',
          adapter: server.adapter,
        ),
        throwsA(isA<TooOldException>()),
      );
      expect(server.count('/login'), 0);
    });

    test('a wrong password is Unauthorized', () async {
      final server = _Server();

      await expectLater(
        AbsBackend.signIn(
          _base,
          username: 'u',
          password: 'wrong',
          adapter: server.adapter,
        ),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(server.count('/login'), 1);
      expect(server.count('/auth/refresh'), 0);
    });
  });

  group('expired access token', () {
    test('is renewed on a 401 and the new pair is reported', () async {
      final server = _Server();
      final reported = <Credentials>[];
      final backend = await AbsBackend.open(
        _base,
        Credentials.tokens(accessToken: server.valid, refreshToken: 'r0'),
        onCredentialsChanged: reported.add,
        adapter: server.adapter,
      );
      server.valid = server.issue('revoked');

      await backend.libraries.list();

      final renewed = Credentials.tokens(
        accessToken: server.valid,
        refreshToken: 'r1',
      );
      expect(reported, [renewed]);
      expect(backend.credentials, renewed);
    });

    // An app restart more than an hour after the last request.
    test('at open is renewed and the new pair is reported', () async {
      final server = _Server();
      final stored = Credentials.tokens(
        accessToken: server.issue('expired', const Duration(hours: -1)),
        refreshToken: 'r0',
      );
      final reported = <Credentials>[];

      final backend = await AbsBackend.open(
        _base,
        stored,
        onCredentialsChanged: reported.add,
        adapter: server.adapter,
      );

      final renewed = Credentials.tokens(
        accessToken: server.valid,
        refreshToken: 'r1',
      );
      expect(server.count('/auth/refresh'), 1);
      expect(reported, [renewed]);
      expect(backend.credentials, renewed);
    });

    test('is Unauthorized once the refresh token is refused too', () async {
      final server = _Server();
      final backend = await AbsBackend.open(
        _base,
        Credentials.tokens(accessToken: server.valid, refreshToken: 'r0'),
        adapter: server.adapter,
      );
      server.refresh = 'r-other';
      server.valid = server.issue('revoked');

      await expectLater(
        backend.libraries.list(),
        throwsA(isA<UnauthorizedException>()),
      );
    });
  });

  group('requestHeaders', () {
    Future<(AbsBackend, _Server)> openWith(Duration life) async {
      final server = _Server();
      server.valid = server.issue('a0', life);
      final backend = await AbsBackend.open(
        _base,
        Credentials.tokens(accessToken: server.valid, refreshToken: 'r0'),
        adapter: server.adapter,
      );
      return (backend, server);
    }

    test('renews a token about to expire', () async {
      final (backend, server) = await openWith(const Duration(seconds: 20));

      final headers = await backend.auth.requestHeaders();

      expect(server.count('/auth/refresh'), 1);
      expect(headers['Authorization'], 'Bearer ${server.valid}');
    });

    test('hands out a fresh token as is', () async {
      final (backend, server) = await openWith(const Duration(hours: 1));

      final headers = await backend.auth.requestHeaders();

      expect(server.count('/auth/refresh'), 0);
      expect(headers['Authorization'], 'Bearer ${server.valid}');
    });

    test('is Unauthorized when renewing fails', () async {
      final (backend, server) = await openWith(const Duration(seconds: 20));
      server.refresh = 'r-other';

      await expectLater(
        backend.auth.requestHeaders(),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(server.count('/auth/refresh'), 1);
    });
  });

  test('a transcode started with a token about to expire streams with the '
      'renewed one', () async {
    final server = _Server();
    server.valid = server.issue('a0', const Duration(seconds: 20));
    final backend = await AbsBackend.open(
      _base,
      Credentials.tokens(accessToken: server.valid, refreshToken: 'r0'),
      adapter: server.adapter,
    );

    final session = await backend.playback.start(
      const ItemId('li1'),
      client: const PlaybackClient(
        clientName: 'test',
        clientVersion: '1',
        deviceId: 'd1',
      ),
    );

    expect(server.count('/auth/refresh'), 1);
    expect(session.tracks.first.headers, {
      'Authorization': 'Bearer ${server.valid}',
    });
  });

  group('API key', () {
    test('a 401 is Unauthorized without a refresh attempt', () async {
      final server = _Server();
      final backend = await AbsBackend.open(
        _base,
        Credentials.apiKey(server.valid),
        adapter: server.adapter,
      );
      server.valid = 'revoked';

      await expectLater(
        backend.libraries.list(),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(server.count('/api/libraries'), 1);
      expect(server.count('/auth/refresh'), 0);
      expect(backend.credentials, isA<ApiKeyCredentials>());
    });
  });
}
