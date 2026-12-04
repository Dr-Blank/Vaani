import 'dart:convert';
import 'dart:io';

import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:shelfsdk/src/models/schemas/narrator.dart';
import 'package:test/test.dart';

typedef _Parser = Object? Function(Object? json);

Map<String, dynamic> _map(Object? json) => json as Map<String, dynamic>;

List<T> _list<T>(
  Object? json,
  String key,
  T Function(Map<String, dynamic>) f,
) => [for (final e in _map(json)[key] as List) f(_map(e))];

/// Parser per fixture name. A key ending in `__` matches every fixture with
/// that prefix (`item__book_chapters`, `item__podcast`, ...).
final _parsers = <String, _Parser>{
  'status': (j) => ServerStatusResponse.fromJson(_map(j)),
  'login': (j) => LoginResponse.fromJson(_map(j)),
  'authorize': (j) => LoginResponse.fromJson(_map(j)),
  'me': (j) => User.fromJson(_map(j)),
  'libraries': (j) => _list(j, 'libraries', Library.fromJson),
  'library__': (j) => GetLibraryResponse.fromJson(_map(j)),
  'library_items__': (j) => GetLibrarysItemsResponse.fromJson(_map(j)),
  'personalized__': (j) => [for (final s in j as List) Shelf.fromJson(_map(s))],
  'filterdata__': (j) => LibraryFilterData.fromJson(_map(j)),
  'search__': (j) => LibrarySearchResponse.fromJson(_map(j)),
  'series_list': (j) => GetLibrarysSeriesResponse.fromJson(_map(j)),
  'authors_list': (j) => _list(j, 'authors', Author.fromJson),
  'narrators': (j) => _list(j, 'narrators', Narrator.fromJson),
  'author': (j) => Author.fromJson(_map(j)),
  'series': (j) => Series.fromJson(_map(j)),
  'item__': (j) => LibraryItem.fromJson(_map(j)),
  'progress__': (j) => MediaProgress.fromJson(_map(j)),
  'items_in_progress': (j) => _list(j, 'libraryItems', LibraryItem.fromJson),
  'listening_sessions': (j) => GetUserSessionsResponse.fromJson(_map(j)),
  'listening_stats': (j) => GetUserStatsResponse.fromJson(_map(j)),
  'collections_list': (j) => GetLibrarysCollectionsResponse.fromJson(_map(j)),
  'collection': (j) => Collection.fromJson(_map(j)),
  'playlists_list': (j) => GetLibrarysPlaylistsResponse.fromJson(_map(j)),
  'playlist': (j) => Playlist.fromJson(_map(j)),
  'play__': (j) => PlaybackSession.fromJson(_map(j)),
};

/// `version/fixture` → skip reason.
const _knownFailures = {
  '3.0.0-beta/login': 'v3 drops user.token; token auth is phase 0',
  '3.0.0-beta/authorize': 'v3 drops user.token; token auth is phase 0',
  '3.0.0-beta/me': 'v3 drops user.token; token auth is phase 0',
};

void main() {
  final versions =
      Directory('test/fixtures/abs').listSync().whereType<Directory>().toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  test('fixtures exist', () => expect(versions, isNotEmpty));

  for (final dir in versions) {
    final version = dir.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
    group(version, () {
      final files =
          dir
              .listSync()
              .whereType<File>()
              .where((f) => f.path.endsWith('.json'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path));

      for (final file in files) {
        final name = file.uri.pathSegments.last.replaceAll('.json', '');
        test(name, skip: _knownFailures['$version/$name'], () {
          final parser = _parsers.entries
              .where(
                (e) => e.key.endsWith('__')
                    ? name.startsWith(e.key)
                    : name == e.key,
              )
              .firstOrNull;
          expect(parser, isNotNull, reason: 'no parser for $name');
          parser!.value(jsonDecode(file.readAsStringSync()));
        });
      }
    });
  }
}
