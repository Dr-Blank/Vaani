import 'dart:convert';
import 'dart:io';

import '../fixtures.dart';

/// One request as the server saw it, reduced to what the client chose to
/// send: no tokens, no transport details (header case, content-type
/// charset, query order) that differ between HTTP clients.
final class SeenRequest {
  SeenRequest(this.method, this.path, this.query, this.body, this.headers);

  final String method;
  final String path;
  final Map<String, String> query;
  final Object? body;

  /// Headers whose presence or value the client decides.
  final Map<String, Object> headers;

  Map<String, Object?> toJson() => {
    'method': method,
    'path': path,
    if (query.isNotEmpty)
      'query': Map.fromEntries(
        query.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
      ),
    if (body != null) 'body': body,
    if (headers.isNotEmpty) 'headers': headers,
  };
}

/// A real HTTP server on localhost answering from one fixture version, so
/// the same tests run against any HTTP client the backend uses.
final class FixtureServer {
  FixtureServer._(this.version, this._server, this._fixtures);

  static Future<FixtureServer> start(String version) async {
    final fixtures = {
      for (final (name, file) in fixtureFiles(version))
        name: jsonDecode(file.readAsStringSync()),
    };
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final fixtureServer = FixtureServer._(version, server, fixtures);
    server.listen(fixtureServer._handle);
    return fixtureServer;
  }

  final String version;
  final HttpServer _server;
  final Map<String, Object?> _fixtures;
  final requests = <SeenRequest>[];

  /// Requests nothing answered; a test fails if any are left.
  final unmatched = <String>[];

  /// Answers by `METHOD path` (path relative to [url]) for calls the
  /// corpus has no recording of, e.g. mutations.
  final canned = <String, Object?>{'POST logout': 'OK'};

  Uri get url => Uri.parse('http://127.0.0.1:${_server.port}/abs/');

  Map<String, Object?> fixture(String name) =>
      _fixtures[name]! as Map<String, Object?>;

  Future<void> close() => _server.close(force: true);

  // Ids the corpus uses, for tests to call with.

  List<Map<String, Object?>> get libraries => [
    for (final l in fixture('libraries')['libraries']! as List)
      l as Map<String, Object?>,
  ];

  String libraryOf(String mediaType) =>
      libraries.firstWhere((l) => l['mediaType'] == mediaType)['id']! as String;

  Future<void> _handle(HttpRequest request) async {
    final raw = await utf8.decodeStream(request);
    final path = request.uri.path.replaceFirst('/abs/', '');
    final seen = SeenRequest(
      request.method,
      path,
      request.uri.queryParameters,
      raw.isEmpty ? null : _tryJson(raw),
      {
        if (request.headers.value('authorization') case final auth?)
          'authorization': auth.split(' ').first,
        if (request.headers.value('x-refresh-token') != null)
          'x-refresh-token': true,
        'x-return-tokens': ?request.headers.value('x-return-tokens'),
      },
    );
    requests.add(seen);

    final key = '${request.method} $path';
    final Object? body;
    final written = _write(request.method, path.split('/'), seen.body);
    if (canned.containsKey(key)) {
      body = canned[key];
    } else if (!identical(written, _noRoute)) {
      body = written;
    } else {
      final name = _route(request.method, path, request.uri.queryParameters);
      if (name == null) {
        unmatched.add('$key ${request.uri.query}');
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
        return;
      }
      body = _fixtures[name];
    }
    request.response.headers.contentType = body is String
        ? ContentType.text
        : ContentType.json;
    request.response.write(body is String ? body : jsonEncode(body));
    await request.response.close();
  }

  static Object? _tryJson(String raw) {
    try {
      return jsonDecode(raw);
    } on FormatException {
      return raw;
    }
  }

  static const _noRoute = Object();

  /// Replies to writes, which the corpus has no recordings of, the way ABS
  /// answers them: `OK`, or the changed object.
  Object? _write(String method, List<String> s, Object? body) => switch ((
    method,
    s,
  )) {
    ('PATCH', ['api', 'me', 'progress', ...]) => 'OK',
    ('GET', ['api', 'me', 'progress', _, 'remove-from-continue-listening']) =>
      _fixtures['me'],
    ('POST', ['api', 'session', 'local-all']) => {'results': <Object>[]},
    ('POST', ['api', 'session', _, 'sync' || 'close']) => 'OK',
    ('POST' || 'PATCH', ['api', 'me', 'item', final item, 'bookmark']) => {
      'libraryItemId': item,
      'createdAt': 1767225600000,
      ...?body as Map<String, Object?>?,
    },
    ('DELETE', ['api', 'me', 'item', _, 'bookmark', _]) => 'OK',
    ('POST', ['api', 'collections']) ||
    ('POST', ['api', 'collections', _, 'book']) ||
    ('DELETE', ['api', 'collections', _, 'book', _]) => _fixtures['collection'],
    ('DELETE', ['api', 'collections', _]) => 'OK',
    ('POST', ['api', 'playlists']) ||
    ('POST', ['api', 'playlists', _, 'item']) ||
    ('DELETE', ['api', 'playlists', _, 'item', ...]) => _fixtures['playlist'],
    ('DELETE', ['api', 'playlists', _]) => 'OK',
    ('GET', ['api', 'podcasts', _, 'checknew']) => {'episodes': <Object>[]},
    ('POST', ['api', 'libraries', _, 'scan']) => 'OK',
    _ => _noRoute,
  };

  String _kindOf(String libraryId) =>
      libraries.firstWhere((l) => l['id'] == libraryId)['mediaType'] == 'book'
      ? 'book'
      : 'podcast';

  /// The fixture of [prefix] whose JSON has [key] == [id].
  String? _byId(String prefix, String id, [String key = 'id']) {
    for (final MapEntry(key: name, value: json) in _fixtures.entries) {
      if (name.startsWith(prefix) &&
          json is Map &&
          (json[key] == id || json['libraryItemId'] == id)) {
        return name;
      }
    }
    return null;
  }

  String? _route(String method, String path, Map<String, String> query) {
    final s = path.split('/');
    String? one(String name) => _fixtures.containsKey(name) ? name : null;
    return switch ((method, s)) {
      ('GET', ['status']) => 'status',
      ('POST', ['login']) => 'login',
      ('POST', ['api', 'authorize']) => 'authorize',
      ('GET', ['api', 'me']) => 'me',
      ('GET', ['api', 'me', 'items-in-progress']) => 'items_in_progress',
      ('GET', ['api', 'me', 'listening-sessions']) => 'listening_sessions',
      ('GET', ['api', 'me', 'listening-stats']) => 'listening_stats',
      ('GET', ['api', 'me', 'progress', _]) => one('progress__book'),
      ('GET', ['api', 'me', 'progress', _, _]) => one('progress__episode'),
      ('GET', ['api', 'libraries']) => 'libraries',
      ('GET', ['api', 'libraries', final id]) => 'library__${_kindOf(id)}',
      ('GET', ['api', 'libraries', final id, 'items']) => switch (query) {
        {'filter': final f} when f.startsWith('series.') =>
          'library_items__book_by_series',
        {'collapseseries': '1'} => 'library_items__book_collapsed',
        _ => 'library_items__${_kindOf(id)}',
      },
      ('GET', ['api', 'libraries', final id, 'personalized']) =>
        'personalized__${_kindOf(id)}',
      ('GET', ['api', 'libraries', final id, 'filterdata']) =>
        'filterdata__${_kindOf(id)}',
      ('GET', ['api', 'libraries', final id, 'search']) =>
        'search__${_kindOf(id)}',
      ('GET', ['api', 'libraries', _, 'series']) => 'series_list',
      ('GET', ['api', 'libraries', _, 'authors']) => 'authors_list',
      ('GET', ['api', 'libraries', _, 'narrators']) => 'narrators',
      ('GET', ['api', 'libraries', _, 'collections']) => 'collections_list',
      ('GET', ['api', 'libraries', _, 'playlists']) => 'playlists_list',
      ('GET', ['api', 'authors', _]) => 'author',
      ('GET', ['api', 'series', _]) => 'series',
      ('GET', ['api', 'collections', _]) => 'collection',
      ('GET', ['api', 'playlists', _]) => 'playlist',
      ('GET', ['api', 'items', final id]) => _byId('item__', id),
      ('POST', ['api', 'items', final id, 'play']) => _byId('play__book', id),
      ('POST', ['api', 'items', final id, 'play', _]) => _byId(
        'play__episode',
        id,
      ),
      _ => null,
    };
  }
}
