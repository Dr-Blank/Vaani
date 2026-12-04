// Records raw Audiobookshelf responses as test fixtures.
//
//   ABS_URL=http://localhost:32768 fvm dart run tool/record_fixtures.dart
//
// Expects a server seeded by tool/abs_test_server.sh (users root/root and
// listener/listener). Writes test/fixtures/abs/<serverVersion>/<name>.json,
// replacing that version's folder. Tokens, the server address and IP
// addresses are scrubbed before writing.
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

final base = Uri.parse(
  Platform.environment['ABS_URL'] ?? (throw StateError('set ABS_URL')),
);
const scrubbedUrl = 'http://abs.test';

Future<void> main() async {
  final status = await _get('/status') as Map;
  final version = status['serverVersion'] as String;
  final out = Directory('test/fixtures/abs/$version');
  if (out.existsSync()) out.deleteSync(recursive: true);
  out.createSync(recursive: true);

  final recorder = _Recorder(out);
  recorder.save('status', status);

  final login = await recorder.post(
    'login',
    '/login',
    {'username': 'listener', 'password': 'listener'},
    headers: {'x-return-tokens': 'true'},
  );
  final user = (login as Map)['user'] as Map;
  final token = (user['accessToken'] ?? user['token']) as String;
  final api = recorder..token = token;

  await api.post('authorize', '/api/authorize', null);
  await api.get('me', '/api/me');

  final libraries =
      ((await api.get('libraries', '/api/libraries') as Map)['libraries']
              as List)
          .cast<Map>();
  final books = libraries.firstWhere((l) => l['mediaType'] == 'book')['id'];
  final podcasts = libraries.firstWhere(
    (l) => l['mediaType'] == 'podcast',
  )['id'];

  for (final (kind, id) in [('book', books), ('podcast', podcasts)]) {
    await api.get('library__$kind', '/api/libraries/$id?include=filterdata');
    await api.get(
      'library_items__$kind',
      '/api/libraries/$id/items?limit=10&page=0&sort=media.metadata.title',
    );
    await api.get('personalized__$kind', '/api/libraries/$id/personalized');
    await api.get('filterdata__$kind', '/api/libraries/$id/filterdata');
  }
  await api.get(
    'library_items__book_collapsed',
    '/api/libraries/$books/items?limit=10&collapseseries=1',
  );
  await api.get('search__book', '/api/libraries/$books/search?q=book');
  await api.get('search__podcast', '/api/libraries/$podcasts/search?q=quiet');

  final series = await api.get(
    'series_list',
    '/api/libraries/$books/series?limit=10',
  );
  final seriesId = (((series as Map)['results'] as List).first as Map)['id'];
  await api.get(
    'library_items__book_by_series',
    '/api/libraries/$books/items?filter=series.${base64.encode(utf8.encode(seriesId as String))}',
  );
  final authors = await api.get(
    'authors_list',
    '/api/libraries/$books/authors',
  );
  final authorId = ((authors as Map)['authors'] as List).cast<Map>().firstWhere(
    (a) => a['name'] == 'Ada Writer',
  )['id'];
  await api.get('narrators', '/api/libraries/$books/narrators');

  await api.get('author', '/api/authors/$authorId?include=items,series');
  await api.get('series', '/api/series/$seriesId?include=progress');

  final items =
      (await _getWith(
            token,
            '/api/libraries/$books/items?sort=media.metadata.title',
          ))['results']
          as List;
  final byTitle = {
    for (final i in items.cast<Map>())
      ((i['media'] as Map)['metadata'] as Map)['title']: i['id'],
  };
  final itemQuery = '?expanded=1&include=progress,rssfeed,authors,downloads';
  await api.get(
    'item__book_chapters',
    '/api/items/${byTitle['First Book']}$itemQuery',
  );
  await api.get(
    'item__book_multifile',
    '/api/items/${byTitle['Second Book']}$itemQuery',
  );
  await api.get(
    'item__book_no_series',
    '/api/items/${byTitle['Standalone']}$itemQuery',
  );

  final podcastItems =
      (await _getWith(token, '/api/libraries/$podcasts/items'))['results']
          as List;
  final podcastId = (podcastItems.first as Map)['id'];
  final podcast = await api.get(
    'item__podcast',
    '/api/items/$podcastId$itemQuery',
  );
  final episodeId =
      ((((podcast as Map)['media'] as Map)['episodes'] as List).cast<Map>()
            ..sort((a, b) => '${a['title']}'.compareTo('${b['title']}')))
          .first['id'];

  await api.get('progress__book', '/api/me/progress/${byTitle['First Book']}');
  await api.get('progress__episode', '/api/me/progress/$podcastId/$episodeId');
  await api.get('items_in_progress', '/api/me/items-in-progress');
  await api.get('listening_sessions', '/api/me/listening-sessions');
  await api.get('listening_stats', '/api/me/listening-stats');

  final collections = await api.get(
    'collections_list',
    '/api/libraries/$books/collections',
  );
  final collectionId =
      (((collections as Map)['results'] as List).first as Map)['id'];
  await api.get('collection', '/api/collections/$collectionId');
  final playlists = await api.get(
    'playlists_list',
    '/api/libraries/$podcasts/playlists',
  );
  final playlistId =
      (((playlists as Map)['results'] as List).first as Map)['id'];
  await api.get('playlist', '/api/playlists/$playlistId');

  final play = {
    'deviceInfo': {
      'clientName': 'Vaani',
      'clientVersion': '0.0.0',
      'deviceId': 'fixture',
    },
    'supportedMimeTypes': ['audio/mp4', 'audio/mpeg'],
    'mediaPlayer': 'fixture',
  };
  for (final (name, path) in [
    ('play__book', '/api/items/${byTitle['First Book']}/play'),
    ('play__book_multifile', '/api/items/${byTitle['Second Book']}/play'),
    ('play__episode', '/api/items/$podcastId/play/$episodeId'),
  ]) {
    final session = await api.post(name, path, play) as Map;
    await _postWith(token, '/api/session/${session['id']}/close', {
      'currentTime': 0,
      'timeListened': 0,
    });
  }

  stdout.writeln('wrote ${recorder.count} fixtures to ${out.path}');
  if (recorder.failed.isNotEmpty) {
    stderr.writeln('not recorded:\n  ${recorder.failed.join('\n  ')}');
  }
}

class _Recorder {
  _Recorder(this.out);

  final Directory out;
  String? token;
  int count = 0;
  final failed = <String>[];

  Future<Object?> get(String name, String path) =>
      _record(name, http.get(base.resolve(path), headers: _headers()));

  Future<Object?> post(
    String name,
    String path,
    Object? body, {
    Map<String, String> headers = const {},
  }) => _record(
    name,
    http.post(
      base.resolve(path),
      headers: {..._headers(), ...headers},
      body: body == null ? null : jsonEncode(body),
    ),
  );

  Map<String, String> _headers() => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  Future<Object?> _record(String name, Future<http.Response> request) async {
    final response = await request;
    if (response.statusCode != 200) {
      failed.add('$name: HTTP ${response.statusCode}');
      return null;
    }
    final json = jsonDecode(response.body);
    save(name, json);
    return json;
  }

  void save(String name, Object? json) {
    File('${out.path}/$name.json').writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(scrub(json))}\n',
    );
    count++;
  }
}

final _jwt = RegExp(r'eyJ[\w-]+\.[\w-]+\.[\w-]+');
final _ipv4 = RegExp(r'\b\d{1,3}(\.\d{1,3}){3}\b');
const _secretKeys = {'token', 'accessToken', 'refreshToken'};

/// Removes what must not be committed. Ids and timestamps stay: they are
/// generated by the throwaway server.
Object? scrub(Object? json) => switch (json) {
  Map() => {
    for (final MapEntry(:key, :value) in json.entries)
      key: _secretKeys.contains(key) && value is String
          ? 'redacted'
          : scrub(value),
  },
  List() => [for (final e in json) scrub(e)],
  String() =>
    json
        .replaceAll(
          base.toString().replaceFirst(RegExp(r'/$'), ''),
          scrubbedUrl,
        )
        .replaceAll(_jwt, 'redacted')
        .replaceAll(_ipv4, '0.0.0.0'),
  _ => json,
};

Future<Object?> _get(String path) async =>
    jsonDecode((await http.get(base.resolve(path))).body);

Future<Map> _getWith(String token, String path) async => jsonDecode(
  (await http.get(
    base.resolve(path),
    headers: {'Authorization': 'Bearer $token'},
  )).body,
) as Map;

Future<void> _postWith(String token, String path, Object body) => http.post(
  base.resolve(path),
  headers: {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
  },
  body: jsonEncode(body),
);
