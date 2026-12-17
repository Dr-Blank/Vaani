/// Reads every getter of a view, deeply, so a test with a throwing drift
/// reporter sees every field. Shared by the fixture test and the contract
/// test against a live server.
library;

import 'dart:collection';

import 'package:shelfsdk/shelfsdk.dart';

/// Which keys replies held and which keys the views read. A key the views
/// read that no reply held is a typo, or a field the server renamed or
/// dropped: optional getters return `null` for those without reporting.
final class KeyLog {
  final present = <String>{};
  final read = <String>{};

  /// Keys views read that no reply has, and why that is fine.
  static const knownAbsent = {
    'ebookFormat':
        'minified books send it only when there is an ebook; the corpus has '
        'none',
  };

  /// [json] with every map replaced by one that logs reads; its keys are
  /// added to [present].
  Object? wrap(Object? json) {
    if (json is Map<String, Object?>) {
      present.addAll(json.keys);
      return _Recording(this, {
        for (final MapEntry(:key, :value) in json.entries) key: wrap(value),
      });
    }
    if (json is List<Object?>) return [for (final e in json) wrap(e)];
    return json;
  }

  /// Keys read that no reply held, beyond [knownAbsent].
  Set<String> get unexplained =>
      read.difference(present).difference(knownAbsent.keys.toSet());
}

final class _Recording extends MapBase<String, Object?> {
  _Recording(this._log, this._inner);

  final KeyLog _log;
  final Map<String, Object?> _inner;

  @override
  Object? operator [](Object? key) {
    _log.read.add(key! as String);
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

void readStatus(ServerStatus s) => s
  ..app
  ..serverVersion
  ..isInit
  ..language
  ..authMethods
  ..openIdButtonText
  ..loginCustomMessage;

void readLogin(LoginResponse r) => readUser((r..userDefaultLibraryId).user);

void readItem(LibraryItem i) {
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
  readMedia(i.media);
  for (final f in i.libraryFiles) {
    f
      ..ino
      ..fileType;
    readFile(f.metadata);
  }
  if (i.userMediaProgress case final p?) readProgress(p);
  if (i.collapsedSeries case final s?) {
    s
      ..id
      ..name
      ..nameIgnorePrefix
      ..numBooks
      ..sequence
      ..libraryItemIds;
  }
  if (i.recentEpisode case final e?) readEpisode(e);
}

void readMedia(Media m) {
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
  readMetadata(m.metadata);
  m.audioFiles.forEach(readAudioFile);
  m.chapters.forEach(readChapter);
  m.tracks.forEach(readTrack);
  if (m.ebookFile case final e?) {
    e
      ..ino
      ..ebookFormat;
    readFile(e.metadata);
  }
  m.episodes.forEach(readEpisode);
}

void readMetadata(Metadata m) {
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

void readFile(FileMetadata f) => f
  ..filename
  ..ext
  ..path
  ..relPath
  ..size;

void readAudioFile(AudioFile f) {
  f
    ..index
    ..ino
    ..duration
    ..mimeType
    ..codec
    ..format
    ..bitRate
    ..exclude;
  readFile(f.metadata);
}

void readTrack(AudioTrack t) {
  t
    ..index
    ..startOffset
    ..duration
    ..title
    ..contentUrl
    ..mimeType
    ..codec;
  if (t.metadata case final m?) readFile(m);
}

void readChapter(Chapter c) => c
  ..id
  ..start
  ..end
  ..title;

void readEpisode(PodcastEpisode e) {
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
  if (e.audioFile case final f?) readAudioFile(f);
  if (e.audioTrack case final t?) readTrack(t);
  e.chapters.forEach(readChapter);
  if (e.enclosure case final x?) {
    x
      ..url
      ..type
      ..length;
  }
}

void readProgress(MediaProgress p) => p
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

void readBookmark(AudioBookmark b) => b
  ..libraryItemId
  ..title
  ..time
  ..createdAt;

void readUser(User u) {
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
  u.mediaProgress.forEach(readProgress);
  u.bookmarks.forEach(readBookmark);
}

void readLibrary(Library l) => l
  ..id
  ..name
  ..mediaType
  ..icon
  ..displayOrder
  ..hideSingleBookSeries;

void readLibraryResponse(LibraryResponse r) {
  readLibrary(r.library);
  if (r.filterData case final f?) readFilterData(f);
}

void readFilterData(FilterData f) {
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

void readAuthor(Author a) {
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
  a.libraryItems.forEach(readItem);
  a.series.forEach(readSeries);
}

void readSeries(Series s) {
  s
    ..id
    ..libraryId
    ..name
    ..nameIgnorePrefix
    ..description
    ..numBooks
    ..addedAt
    ..updatedAt;
  s.books.forEach(readItem);
  s.items.forEach(readItem);
}

void readNarrator(Narrator n) => n
  ..name
  ..numBooks;

void readSession(PlaybackSession s) {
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
  if (s.mediaMetadata case final m?) readMetadata(m);
  s.chapters.forEach(readChapter);
  s.audioTracks.forEach(readTrack);
  if (s.libraryItem case final i?) readItem(i);
}

void readSessionsPage(SessionsPage p) =>
    (p
          ..total
          ..page
          ..itemsPerPage
          ..numPages)
        .sessions
        .forEach(readSession);

void readStats(ListeningStats s) {
  s
    ..totalTime
    ..today
    ..days
    ..dayOfWeek;
  for (final i in s.items) {
    readMetadata(
      (i
            ..id
            ..timeListening)
          .mediaMetadata,
    );
  }
  s.recentSessions.forEach(readSession);
}

void readShelf(Shelf s) {
  s
    ..id
    ..label
    ..labelStringKey
    ..total;
  switch (s.type) {
    case ShelfType.series:
      s.entities(Series.new).forEach(readSeries);
    case ShelfType.authors:
      s.entities(Author.new).forEach(readAuthor);
    case ShelfType.book ||
        ShelfType.podcast ||
        ShelfType.episode ||
        ShelfType.unknown:
      s.entities(LibraryItem.new).forEach(readItem);
  }
}

void readSearch(SearchResponse s) {
  [...s.book, ...s.podcast].forEach(readItem);
  s.authors.forEach(readAuthor);
  for (final hit in s.series) {
    readSeries(hit.series);
    hit.books.forEach(readItem);
  }
  s.narrators.forEach(readNarrator);
  s
    ..tags
    ..genres;
  s.episodes.forEach(readEpisode);
}

void readCollection(Collection c) {
  c
    ..id
    ..libraryId
    ..name
    ..description
    ..lastUpdate
    ..createdAt;
  c.books.forEach(readItem);
}

void readPlaylist(Playlist p) {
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
    if (i.libraryItem case final li?) readItem(li);
    if (i.episode case final e?) readEpisode(e);
  }
}

/// Reads [page]'s results with [view] and [read].
void readPage<T>(Page page, T Function(JsonMap) view, void Function(T) read) =>
    (page..total).results(view).forEach(read);
