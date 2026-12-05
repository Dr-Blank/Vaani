// Self-hosted servers on a LAN are often plain http on an IP and port, at
// the root or behind a reverse-proxy path. These tests make sure every
// request and every URL handed to the app stays on that exact server.
import 'dart:convert';

import 'package:backend_abs/backend_abs.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

const _version = '2.38.0';
const _client = PlaybackClient(
  clientName: 'test',
  clientVersion: '1',
  deviceId: 'd1',
);

String _fixture(String name) => fixture(_version, name).readAsStringSync();

/// An ABS server at [base] that rejects the first access token once, so the
/// refresh path runs too. Records every URL it is asked for.
class _LanServer {
  _LanServer(this.base);

  final Uri base;
  final urls = <Uri>[];
  var _access = 'a0';
  var _rejectedOnce = false;

  String get _root => base.path.endsWith('/') ? base.path : '${base.path}/';

  late final client = MockClient((request) async {
    urls.add(request.url);
    if (!request.url.path.startsWith(_root)) {
      return http.Response('outside the server path', 404);
    }
    final path = '/${request.url.path.substring(_root.length)}';
    switch (path) {
      case '/status':
        return http.Response(_fixture('status'), 200);
      case '/login':
        final login = jsonDecode(_fixture('login')) as Map<String, dynamic>;
        (login['user'] as Map)
          ..['accessToken'] = _access
          ..['refreshToken'] = 'r0';
        return http.Response(jsonEncode(login), 200);
      case '/auth/refresh':
        _access = 'a1';
        return http.Response(
          jsonEncode({
            'user': {'accessToken': _access, 'refreshToken': 'r1'},
          }),
          200,
        );
    }
    if (!_rejectedOnce) {
      _rejectedOnce = true;
      return http.Response('Unauthorized', 401);
    }
    if (request.headers['authorization'] != 'Bearer $_access') {
      return http.Response('Unauthorized', 401);
    }
    if (path.endsWith('/play')) {
      return http.Response(_fixture('play__book_multifile'), 200);
    }
    return switch (path) {
      '/api/me' => http.Response(_fixture('me'), 200),
      '/api/libraries' => http.Response(_fixture('libraries'), 200),
      _ when path.startsWith('/api/items/') => http.Response(
        _fixture('item__book_multifile'),
        200,
      ),
      _ => http.Response('not found', 404),
    };
  });
}

void main() {
  for (final (label, base, prefix) in [
    (
      'LAN IP and port',
      'http://192.168.1.20:13378',
      'http://192.168.1.20:13378/',
    ),
    (
      'reverse-proxy path',
      'http://nas.local:8080/abs',
      'http://nas.local:8080/abs/',
    ),
    (
      'reverse-proxy path with trailing slash',
      'http://nas.local:8080/abs/',
      'http://nas.local:8080/abs/',
    ),
  ]) {
    group('plain http, $label', () {
      late _LanServer server;
      late AbsBackend backend;

      setUp(() async {
        server = _LanServer(Uri.parse(base));
        backend = await AbsBackend.signIn(
          Uri.parse(base),
          username: 'u',
          password: 'pw',
          client: server.client,
        );
      });

      test('signs in, refreshes and fetches over http', () async {
        await backend.libraries.list();

        expect(
          backend.credentials,
          const Credentials.tokens(accessToken: 'a1', refreshToken: 'r1'),
        );
        expect(
          server.urls.map((u) => u.path),
          containsAll([
            '${Uri.parse(prefix).path}login',
            '${Uri.parse(prefix).path}auth/refresh',
          ]),
        );
        for (final url in server.urls) {
          expect(url.toString(), startsWith(prefix), reason: '$url');
        }
      });

      test('track, download and cover URLs stay on the server', () async {
        final item = const ItemId('li_1');
        final session = await backend.playback.start(item, client: _client);
        final files = await backend.playback.downloadFiles(item);
        final cover = backend.items.cover(item).resolve(Uri.parse(base));

        final urls = [
          for (final track in session.tracks) track.uri,
          for (final file in files) file.uri,
          cover,
        ];
        expect(urls, isNotEmpty);
        for (final url in urls) {
          expect(url.toString(), startsWith(prefix), reason: '$url');
        }
      });
    });
  }
}
