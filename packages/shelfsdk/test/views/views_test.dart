import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

/// Keys every fixture holds, at any depth.
final _present = <String>{};

/// Keys the views read.
final _read = <String>{};

/// Keys views read that no fixture has, and why that is fine.
const _knownAbsent = {
  'list': 'the key this test files array replies under',
  'ebookFormat':
      'minified books send it only when there is an ebook; the corpus has '
      'none',
};

/// A JSON object that remembers which keys were read.
final class _Recording extends MapBase<String, Object?> {
  _Recording(this._inner);

  final Map<String, Object?> _inner;

  @override
  Object? operator [](Object? key) {
    _read.add(key! as String);
    return _inner[key];
  }

  @override
  void operator []=(String key, Object? value) => _inner[key] = value;
  @override
  void clear() => _inner.clear();
  @override
  Iterable<String> get keys => _inner.keys;
  @override
  Object? remove(Object? key) => _inner.remove(key);
}

Object? _wrap(Object? json) => switch (json) {
  final Map<String, Object?> m => _Recording({
    for (final MapEntry(:key, :value) in m.entries) key: _wrap(value),
  }),
  final List<Object?> l => [for (final e in l) _wrap(e)],
  _ => json,
};

void _collectKeys(Object? json) {
  if (json is Map<String, Object?>) {
    _present.addAll(json.keys);
    json.values.forEach(_collectKeys);
  } else if (json is List) {
    json.forEach(_collectKeys);
  }
}

// Read every getter, deeply.

void _item(LibraryItem i) {
  i
    ..id
    ..libraryId
    ..mediaType
    ..addedAt
    ..updatedAt
    ..mtime
    ..isMissing
    ..isInvalid
    ..relPath
    ..size
    ..numFiles
    ..progressLastUpdate;
  _media(i.media);
  for (final f in i.libraryFiles) {
    f
      ..ino
      ..fileType;
    _file(f.metadata);
  }
  if (i.userMediaProgress case final p?) _progress(p);
  if (i.collapsedSeries case final s?) {
    s
      ..id
      ..name
      ..nameIgnorePrefix
      ..numBooks
      ..sequence
      ..libraryItemIds;
  }
  if (i.recentEpisode case final e?) _episode(e);
}

void _media(Media m) {
  m
    ..coverPath
    ..tags
    ..duration
    ..size
    ..numTracks
    ..numAudioFiles
    ..numChapters
    ..ebookFormat
    ..numEpisodes
    ..autoDownloadEpisodes;
  _metadata(m.metadata);
  m.audioFiles.forEach(_audioFile);
  m.chapters.forEach(_chapter);
  m.tracks.forEach(_track);
  if (m.ebookFile case final e?) {
    e
      ..ino
      ..ebookFormat;
    _file(e.metadata);
  }
  m.episodes.forEach(_episode);
}

void _metadata(Metadata m) {
  m
    ..title
    ..titleIgnorePrefix
    ..subtitle
    ..description
    ..genres
    ..language
    ..explicit
    ..authorName
    ..authorNameLF
    ..narrators
    ..narratorName
    ..seriesIsFilter
    ..seriesName
    ..publisher
    ..publishedYear
    ..publishedDate
    ..isbn
    ..asin
    ..abridged
    ..author
    ..feedUrl
    ..imageUrl
    ..type;
  for (final a in m.authors) {
    a
      ..id
      ..name;
  }
  for (final s in m.series) {
    s
      ..id
      ..name
      ..sequence;
  }
}

void _file(FileMetadata f) => f
  ..filename
  ..ext
  ..path
  ..relPath
  ..size;

void _audioFile(AudioFile f) {
  f
    ..index
    ..ino
    ..duration
    ..mimeType
    ..codec
    ..format
    ..bitRate
    ..exclude;
  _file(f.metadata);
}

void _track(AudioTrack t) {
  t
    ..index
    ..startOffset
    ..duration
    ..title
    ..contentUrl
    ..mimeType
    ..codec;
  if (t.metadata case final m?) _file(m);
}

void _chapter(Chapter c) => c
  ..id
  ..start
  ..end
  ..title;

void _episode(PodcastEpisode e) {
  e
    ..id
    ..libraryItemId
    ..podcastId
    ..title
    ..subtitle
    ..description
    ..season
    ..episode
    ..episodeType
    ..publishedAt
    ..pubDate
    ..duration;
  if (e.audioFile case final f?) _audioFile(f);
  if (e.audioTrack case final t?) _track(t);
  e.chapters.forEach(_chapter);
  if (e.enclosure case final x?) {
    x
      ..url
      ..type
      ..length;
  }
}

void _progress(MediaProgress p) => p
  ..id
  ..libraryItemId
  ..episodeId
  ..duration
  ..currentTime
  ..progress
  ..isFinished
  ..hideFromContinueListening
  ..ebookLocation
  ..ebookProgress
  ..lastUpdate
  ..startedAt
  ..finishedAt;

void _user(User u) {
  u
    ..id
    ..username
    ..type
    ..isActive
    ..isLocked
    ..accessToken
    ..refreshToken
    ..legacyToken
    ..librariesAccessible;
  if (u.permissions case final p?) {
    p
      ..download
      ..update
      ..delete
      ..upload
      ..accessExplicitContent
      ..accessAllLibraries
      ..accessAllTags;
  }
  u.mediaProgress.forEach(_progress);
  for (final b in u.bookmarks) {
    b
      ..libraryItemId
      ..title
      ..time
      ..createdAt;
  }
}

void _library(Library l) => l
  ..id
  ..name
  ..mediaType
  ..icon
  ..displayOrder
  ..hideSingleBookSeries;

void _filterData(FilterData f) {
  f
    ..narrators
    ..genres
    ..tags
    ..languages
    ..publishers;
  for (final e in [...f.authors, ...f.series]) {
    e
      ..id
      ..name;
  }
}

void _author(Author a) {
  a
    ..id
    ..libraryId
    ..name
    ..lastFirst
    ..description
    ..imagePath
    ..asin
    ..numBooks
    ..addedAt
    ..updatedAt;
  a.libraryItems.forEach(_item);
  a.series.forEach(_series);
}

void _series(Series s) {
  s
    ..id
    ..libraryId
    ..name
    ..nameIgnorePrefix
    ..description
    ..numBooks
    ..addedAt
    ..updatedAt;
  s.books.forEach(_item);
  s.items.forEach(_item);
}

void _session(PlaybackSession s) {
  s
    ..id
    ..libraryItemId
    ..episodeId
    ..libraryId
    ..mediaType
    ..displayTitle
    ..displayAuthor
    ..duration
    ..startTime
    ..currentTime
    ..timeListening
    ..startedAt
    ..updatedAt
    ..playMethod
    ..mediaPlayer;
  if (s.deviceInfo case final d?) {
    d
      ..deviceId
      ..clientName
      ..clientVersion
      ..deviceName
      ..manufacturer
      ..model
      ..sdkVersion;
  }
  if (s.mediaMetadata case final m?) _metadata(m);
  s.chapters.forEach(_chapter);
  s.audioTracks.forEach(_track);
  if (s.libraryItem case final i?) _item(i);
}

void _shelf(Shelf s) {
  s
    ..id
    ..label
    ..labelStringKey
    ..total;
  switch (s.type) {
    case ShelfType.series:
      s.entities(Series.new).forEach(_series);
    case ShelfType.authors:
      s.entities(Author.new).forEach(_author);
    case ShelfType.book ||
        ShelfType.podcast ||
        ShelfType.episode ||
        ShelfType.unknown:
      s.entities(LibraryItem.new).forEach(_item);
  }
}

void _collection(Collection c) {
  c
    ..id
    ..libraryId
    ..name
    ..description
    ..lastUpdate
    ..createdAt;
  c.books.forEach(_item);
}

void _playlist(Playlist p) {
  p
    ..id
    ..libraryId
    ..userId
    ..name
    ..description
    ..lastUpdate
    ..createdAt;
  for (final i in p.items) {
    i
      ..libraryItemId
      ..episodeId;
    if (i.libraryItem case final li?) _item(li);
    if (i.episode case final e?) _episode(e);
  }
}

/// Fixture name (or prefix ending in `__`) → reads it through its view.
final _readers = <String, void Function(JsonMap json)>{
  'status': (j) => ServerStatus(j)
    ..app
    ..serverVersion
    ..isInit
    ..language
    ..authMethods
    ..openIdButtonText
    ..loginCustomMessage,
  'login': (j) => _user((LoginResponse(j)..userDefaultLibraryId).user),
  'authorize': (j) => _user(LoginResponse(j).user),
  'me': (j) => _user(User(j)),
  'libraries': (j) => j.list('libraries', Library.new).forEach(_library),
  'library__': (j) {
    final r = LibraryResponse(j);
    _library(r.library);
    if (r.filterData case final f?) _filterData(f);
  },
  'library_items__': (j) =>
      (Page(j)..total).results(LibraryItem.new).forEach(_item),
  'filterdata__': (j) => _filterData(FilterData(j)),
  'personalized__': (j) => j.list('list', Shelf.new).forEach(_shelf),
  'search__': (j) {
    final s = SearchResponse(j);
    [...s.book, ...s.podcast].forEach(_item);
    s.authors.forEach(_author);
    for (final hit in s.series) {
      _series(hit.series);
      hit.books.forEach(_item);
    }
    for (final n in s.narrators) {
      n
        ..name
        ..numBooks;
    }
    s
      ..tags
      ..genres;
    s.episodes.forEach(_episode);
  },
  'series_list': (j) => Page(j).results(Series.new).forEach(_series),
  'authors_list': (j) => j.list('authors', Author.new).forEach(_author),
  'narrators': (j) => j
      .list('narrators', Narrator.new)
      .forEach(
        (n) => n
          ..name
          ..numBooks,
      ),
  'author': (j) => _author(Author(j)),
  'series': (j) => _series(Series(j)),
  'item__': (j) => _item(LibraryItem(j)),
  'progress__': (j) => _progress(MediaProgress(j)),
  'items_in_progress': (j) =>
      j.list('libraryItems', LibraryItem.new).forEach(_item),
  'listening_sessions': (j) =>
      (SessionsPage(j)
            ..total
            ..page
            ..itemsPerPage
            ..numPages)
          .sessions
          .forEach(_session),
  'listening_stats': (j) {
    final s = ListeningStats(j)
      ..totalTime
      ..today
      ..days
      ..dayOfWeek;
    for (final i in s.items) {
      _metadata(
        (i
              ..id
              ..timeListening)
            .mediaMetadata,
      );
    }
    s.recentSessions.forEach(_session);
  },
  'collections_list': (j) =>
      Page(j).results(Collection.new).forEach(_collection),
  'collection': (j) => _collection(Collection(j)),
  'playlists_list': (j) => Page(j).results(Playlist.new).forEach(_playlist),
  'playlist': (j) => _playlist(Playlist(j)),
  'play__': (j) => _session(PlaybackSession(j)),
};

const _root = 'test/fixtures/abs';

void main() {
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
          final json = jsonDecode(file.readAsStringSync());
          _collectKeys(json);
          final reader = _readers.entries
              .where(
                (e) => e.key.endsWith('__')
                    ? name.startsWith(e.key)
                    : name == e.key,
              )
              .firstOrNull;
          expect(reader, isNotNull, reason: 'no view for $name');
          // An array reply is read the way the client does: under one key.
          final root = json is List ? {'list': json} : json;
          reader!.value((_wrap(root)! as JsonMap).at(name));
        });
      }
    });
  }

  test('every key a view reads exists in some fixture', () {
    final unknown = _read
        .difference(_present)
        .difference(_knownAbsent.keys.toSet());
    expect(unknown, isEmpty, reason: 'typo, or add to _knownAbsent');
    expect(
      _knownAbsent.keys.where(
        (k) => _present.contains(k) || !_read.contains(k),
      ),
      isEmpty,
      reason: 'stale _knownAbsent entries',
    );
  });
}
