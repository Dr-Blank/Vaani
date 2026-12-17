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
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

// Each fixture is read through shelfsdk's views, mapped to domain models and
// compared with test/goldens/<version>/<fixture>.json, in strict mode: any
// drift fails. After an intended change, run with UPDATE_GOLDENS=1 and review
// the diff.
final _update = Platform.environment['UPDATE_GOLDENS'] == '1';

final _urls = AbsUrls(Uri.parse('https://abs.test'));

/// Stands in where an ABS payload omits the library id.
const _library = LibraryId('fixture-library');

abs.JsonMap _map(Object? json) => json! as abs.JsonMap;

Map<String, Object?> _paged(Iterable<Object?> items, int total) => {
  'items': items.toList(),
  'total': total,
};

/// Fixture name (or prefix ending in `__`) → domain models as JSON.
final _mappers = <String, Object? Function(Object? json)>{
  'status': (j) => mapServerInfo(_urls, abs.ServerStatus(_map(j))),
  'login': (j) => mapUser(abs.LoginResponse(_map(j)).user),
  'authorize': (j) => mapUser(abs.LoginResponse(_map(j)).user),
  'me': (j) {
    final user = abs.User(_map(j));
    return {
      'user': mapUser(user),
      'progress': [for (final p in user.mediaProgress) mapProgress(p)],
      'bookmarks': [for (final b in user.bookmarks) mapBookmark(b)],
    };
  },
  'libraries': (j) => [
    for (final l in _map(j).list('libraries', abs.Library.new)) mapLibrary(l),
  ],
  'library__': (j) {
    final response = abs.LibraryResponse(_map(j));
    return {
      'library': mapLibrary(response.library),
      'filterValues': switch (response.filterData) {
        final data? => mapFilterValues(data),
        null => null,
      },
    };
  },
  'library_items__': (j) {
    final page = abs.Page(_map(j));
    return _paged(
      mapItemSummaries(_urls, page.results(abs.LibraryItem.new)),
      page.total,
    );
  },
  'personalized__': (j) => [
    for (final s in j! as List) mapShelf(_urls, abs.Shelf(_map(s)), _library),
  ],
  'filterdata__': (j) => mapFilterValues(abs.FilterData(_map(j))),
  'search__': (j) => mapSearch(_urls, abs.SearchResponse(_map(j)), _library),
  'series_list': (j) {
    final page = abs.Page(_map(j));
    return _paged(
      page
          .results(abs.Series.new)
          .map((s) => mapSeriesDetail(_urls, s, library: _library)),
      page.total,
    );
  },
  'authors_list': (j) => [
    for (final a in _map(j).list('authors', abs.Author.new))
      mapAuthor(_urls, a, library: _library),
  ],
  'narrators': (j) => [
    for (final n in _map(j).list('narrators', abs.Narrator.new)) mapNarrator(n),
  ],
  'author': (j) => mapAuthorDetail(_urls, abs.Author(_map(j))),
  'series': (j) => mapSeriesDetail(_urls, abs.Series(_map(j))),
  'item__': (j) => mapItemDetail(_urls, abs.LibraryItem(_map(j))),
  'progress__': (j) => mapProgress(abs.MediaProgress(_map(j))),
  'items_in_progress': (j) => mapItemSummaries(
    _urls,
    _map(j).list('libraryItems', abs.LibraryItem.new),
  ),
  'listening_sessions': (j) {
    final page = abs.SessionsPage(_map(j));
    return _paged(page.sessions.map(mapListeningSession), page.total);
  },
  'listening_stats': (j) => mapListeningStats(abs.ListeningStats(_map(j))),
  'collections_list': (j) => [
    for (final c in abs.Page(_map(j)).results(abs.Collection.new))
      mapCollection(_urls, c),
  ],
  'collection': (j) => mapCollection(_urls, abs.Collection(_map(j))),
  'playlists_list': (j) => [
    for (final p in abs.Page(_map(j)).results(abs.Playlist.new))
      mapPlaylist(_urls, p),
  ],
  'playlist': (j) => mapPlaylist(_urls, abs.Playlist(_map(j))),
  'play__': (j) => mapPlaybackSession(_urls, abs.PlaybackSession(_map(j))),
};

void main() {
  setUp(() => abs.JsonDrift.reporter = (e) => throw StateError('$e'));
  tearDown(() => abs.JsonDrift.reporter = abs.JsonDrift.logDrift);

  for (final version in fixtureVersions()) {
    group(version, () {
      for (final (name, file) in fixtureFiles(version)) {
        test(name, () {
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
