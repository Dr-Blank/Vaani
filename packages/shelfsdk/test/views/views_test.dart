import 'dart:convert';
import 'dart:io';

import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

import '../support/read_all.dart';

/// Fixture name (or prefix ending in `__`) → reads it through its view.
final _readers = <String, void Function(JsonMap json)>{
  'status': (j) => readStatus(ServerStatus(j)),
  'login': (j) => readLogin(LoginResponse(j)),
  'authorize': (j) => readUser(LoginResponse(j).user),
  'me': (j) => readUser(User(j)),
  'libraries': (j) => j.list('libraries', Library.new).forEach(readLibrary),
  'library__': (j) => readLibraryResponse(LibraryResponse(j)),
  'library_items__': (j) => readPage(Page(j), LibraryItem.new, readItem),
  'filterdata__': (j) => readFilterData(FilterData(j)),
  'personalized__': (j) => j.list('list', Shelf.new).forEach(readShelf),
  'search__': (j) => readSearch(SearchResponse(j)),
  'series_list': (j) => readPage(Page(j), Series.new, readSeries),
  'authors_list': (j) => j.list('authors', Author.new).forEach(readAuthor),
  'narrators': (j) => j.list('narrators', Narrator.new).forEach(readNarrator),
  'author': (j) => readAuthor(Author(j)),
  'series': (j) => readSeries(Series(j)),
  'item__': (j) => readItem(LibraryItem(j)),
  'progress__': (j) => readProgress(MediaProgress(j)),
  'items_in_progress': (j) =>
      j.list('libraryItems', LibraryItem.new).forEach(readItem),
  'listening_sessions': (j) => readSessionsPage(SessionsPage(j)),
  'listening_stats': (j) => readStats(ListeningStats(j)),
  'collections_list': (j) => readPage(Page(j), Collection.new, readCollection),
  'collection': (j) => readCollection(Collection(j)),
  'playlists_list': (j) => readPage(Page(j), Playlist.new, readPlaylist),
  'playlist': (j) => readPlaylist(Playlist(j)),
  'play__': (j) => readSession(PlaybackSession(j)),
};

const _root = 'test/fixtures/abs';

void main() {
  final keys = KeyLog();
  final versions = [
    for (final d in Directory(_root).listSync().whereType<Directory>())
      d.uri.pathSegments.lastWhere((s) => s.isNotEmpty),
  ]..sort();

  setUp(() => JsonDrift.reporter = (e) => throw StateError('drift: $e'));
  tearDown(() => JsonDrift.reporter = JsonDrift.logDrift);

  for (final version in versions) {
    group(version, () {
      final files = Directory('$_root/$version').listSync().whereType<File>()
        ..toList();
      for (final file in files.where((f) => f.path.endsWith('.json'))) {
        final name = file.uri.pathSegments.last.replaceAll('.json', '');
        test('$name reads with no drift', () {
          final json = keys.wrap(jsonDecode(file.readAsStringSync()));
          final reader = _readers.entries
              .where(
                (e) => e.key.endsWith('__')
                    ? name.startsWith(e.key)
                    : name == e.key,
              )
              .firstOrNull;
          expect(reader, isNotNull, reason: 'no view for $name');
          // An array reply is read the way the client does: under one key.
          final root = json is List ? <String, Object?>{'list': json} : json;
          reader!.value((root! as JsonMap).at(name));
        });
      }
    });
  }

  test('every key a view reads exists in some fixture', () {
    expect(keys.unexplained, isEmpty, reason: 'typo, or add to knownAbsent');
    expect(
      KeyLog.knownAbsent.keys.where(
        (k) => keys.present.contains(k) || !keys.read.contains(k),
      ),
      isEmpty,
      reason: 'stale knownAbsent entries',
    );
  });
}
