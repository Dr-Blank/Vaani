import 'dart:convert';

import 'package:backend_abs/backend_abs.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

const _version = '2.38.0';

/// A server that answers `/status` and `/api/me` from the fixtures, and
/// [routes] for anything else.
Future<AbsBackend> _backend([
  Map<String, http.Response Function()> routes = const {},
]) {
  final client = MockClient((request) async {
    final path = request.url.path;
    if (routes[path] case final route?) return route();
    final name = switch (path) {
      '/status' => 'status',
      '/api/me' => 'me',
      _ => null,
    };
    if (name == null) return http.Response('not found', 404);
    return http.Response(fixture(_version, name).readAsStringSync(), 200);
  });
  return AbsBackend.connect(
    abs.AudiobookshelfApi(
      baseUrl: Uri.parse('https://abs.test'),
      token: 'token',
      client: client,
    ),
  );
}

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
        '/status': () => http.Response(
          jsonEncode({...status, 'serverVersion': '2.25.0'}),
          200,
        ),
      }),
      throwsA(isA<TooOldException>()),
    );
  });

  group('errors', () {
    test('401 is UnauthorizedException', () async {
      final backend = await _backend({
        '/api/libraries': () => http.Response('Unauthorized', 401),
      });

      expect(backend.libraries.list(), throwsA(isA<UnauthorizedException>()));
    });

    test('a 5xx keeps status and body', () async {
      final backend = await _backend({
        '/api/libraries': () => http.Response('boom', 500),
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
        '/api/items/x': () => http.Response('{"id": 1}', 200),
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

    test('a dropped connection is NetworkException', () async {
      final backend = await _backend({
        '/api/libraries': () => throw http.ClientException('reset'),
      });

      expect(backend.libraries.list(), throwsA(isA<NetworkException>()));
    });
  });
}
