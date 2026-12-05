import 'dart:convert';
import 'dart:io';

import 'package:backend_abs/src/mappers/common.dart';
import 'package:backend_abs/src/mappers/home.dart';
import 'package:backend_abs/src/mappers/item.dart';
import 'package:backend_abs/src/mappers/lists.dart';
import 'package:backend_abs/src/mappers/people.dart';
import 'package:backend_abs/src/mappers/progress.dart';
import 'package:backend_abs/src/mappers/server.dart';
import 'package:backend_abs/src/mappers/sessions.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

// Each fixture is parsed by shelfsdk, mapped to domain models and compared
// with test/goldens/<version>/<fixture>.json. After an intended change, run
// with UPDATE_GOLDENS=1 and review the diff.
final _update = Platform.environment['UPDATE_GOLDENS'] == '1';

final _urls = AbsUrls(Uri.parse('https://abs.test'));

/// Stands in where an ABS payload omits the library id.
const _library = LibraryId('fixture-library');

Map<String, dynamic> _map(Object? json) => json as Map<String, dynamic>;

List<Object?> _list<T>(Object? json, String key, Object? Function(T) map) => [
  for (final e in _map(json)[key] as List) map(e as T),
];

Map<String, Object?> _paged(Iterable<Object?> items, int total) => {
  'items': items.toList(),
  'total': total,
};

/// Fixture name (or prefix ending in `__`) → domain models as JSON.
final _mappers = <String, Object? Function(Object? json)>{
  'status': (j) =>
      mapServerInfo(_urls, abs.ServerStatusResponse.fromJson(_map(j))),
  'login': (j) => mapUser(abs.LoginResponse.fromJson(_map(j)).user),
  'authorize': (j) => mapUser(abs.LoginResponse.fromJson(_map(j)).user),
  'me': (j) {
    final user = abs.User.fromJson(_map(j));
    return {
      'user': mapUser(user),
      'progress': [
        for (final p in user.mediaProgress ?? const <abs.MediaProgress>[])
          mapProgress(p),
      ],
      'bookmarks': [
        for (final b
            in user.mapOrNull((u) => u.bookmarks) ??
                const <abs.AudioBookmark>[])
          mapBookmark(b),
      ],
    };
  },
  'libraries': (j) => _list<Map<String, dynamic>>(
    j,
    'libraries',
    (l) => mapLibrary(abs.Library.fromJson(l)),
  ),
  'library__': (j) {
    final response = abs.GetLibraryResponse.fromJson(_map(j));
    return {
      'library': mapLibrary(response.library),
      'filterValues': response.mapOrNull(
        filterData: (r) => mapFilterValues(r.filterData),
      ),
    };
  },
  'library_items__': (j) {
    final response = abs.GetLibrarysItemsResponse.fromJson(_map(j));
    return _paged(
      response.results.map((i) => mapItemSummary(_urls, i)),
      response.total,
    );
  },
  'personalized__': (j) => [
    for (final s in j as List)
      mapShelf(_urls, abs.Shelf.fromJson(_map(s)), _library),
  ],
  'filterdata__': (j) =>
      mapFilterValues(abs.LibraryFilterData.fromJson(_map(j))),
  'search__': (j) =>
      mapSearch(_urls, abs.LibrarySearchResponse.fromJson(_map(j)), _library),
  'series_list': (j) {
    final response = abs.GetLibrarysSeriesResponse.fromJson(_map(j));
    return _paged(
      response.results.map((s) => mapSeriesDetail(_urls, s, library: _library)),
      response.total,
    );
  },
  'authors_list': (j) => _list<Map<String, dynamic>>(
    j,
    'authors',
    (a) => mapAuthor(_urls, abs.Author.fromJson(a), library: _library),
  ),
  'narrators': (j) => _list<Map<String, dynamic>>(
    j,
    'narrators',
    (n) => mapNarrator(abs.Narrator.fromJson(n)),
  ),
  'author': (j) => mapAuthorDetail(_urls, abs.Author.fromJson(_map(j))),
  'series': (j) => mapSeriesDetail(_urls, abs.Series.fromJson(_map(j))),
  'item__': (j) => mapItemDetail(_urls, abs.LibraryItem.fromJson(_map(j))),
  'progress__': (j) => mapProgress(abs.MediaProgress.fromJson(_map(j))),
  'items_in_progress': (j) => _list<Map<String, dynamic>>(
    j,
    'libraryItems',
    (i) => mapItemSummary(_urls, abs.LibraryItem.fromJson(i)),
  ),
  'listening_sessions': (j) {
    final response = abs.GetUserSessionsResponse.fromJson(_map(j));
    return _paged(response.sessions.map(mapListeningSession), response.total);
  },
  'listening_stats': (j) =>
      mapListeningStats(abs.GetUserStatsResponse.fromJson(_map(j))),
  'collections_list': (j) => [
    for (final c in abs.GetLibrarysCollectionsResponse.fromJson(
      _map(j),
    ).results)
      mapCollection(_urls, c),
  ],
  'collection': (j) => mapCollection(_urls, abs.Collection.fromJson(_map(j))),
  'playlists_list': (j) => [
    for (final p in abs.GetLibrarysPlaylistsResponse.fromJson(_map(j)).results)
      mapPlaylist(_urls, p),
  ],
  'playlist': (j) => mapPlaylist(_urls, abs.Playlist.fromJson(_map(j))),
  'play__': (j) => mapPlaybackSession(
    _urls,
    abs.PlaybackSession.fromJson(_map(j)) as abs.PlaybackSessionExpanded,
  ),
};

void main() {
  for (final version in fixtureVersions()) {
    group(version, () {
      for (final (name, file) in fixtureFiles(version)) {
        test(name, skip: knownParseFailures['$version/$name'], () {
          final mapper = _mappers.entries
              .where(
                (e) => e.key.endsWith('__')
                    ? name.startsWith(e.key)
                    : name == e.key,
              )
              .firstOrNull;
          expect(mapper, isNotNull, reason: 'no mapper for $name');

          final actual =
              '${const JsonEncoder.withIndent('  ').convert(mapper!.value(jsonDecode(file.readAsStringSync())))}\n';

          final golden = File('test/goldens/$version/$name.json');
          if (_update) {
            golden
              ..createSync(recursive: true)
              ..writeAsStringSync(actual);
            return;
          }
          expect(
            golden.existsSync(),
            isTrue,
            reason: 'missing golden; run with UPDATE_GOLDENS=1',
          );
          expect(actual, golden.readAsStringSync());
        });
      }
    });
  }
}
