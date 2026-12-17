import '../json/readers.dart';
import 'user.dart';

enum MediaType { book, podcast, unknown }

/// A library item in any of the shapes ABS sends (full, minified, expanded):
/// fields only some shapes carry are nullable or empty.
extension type const LibraryItem(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryId => _j.str('libraryId') ?? '';
  MediaType get mediaType =>
      _j.enumOr('mediaType', MediaType.values, MediaType.unknown);
  DateTime? get addedAt => _j.dateMs('addedAt');
  DateTime? get updatedAt => _j.dateMs('updatedAt');
  DateTime? get mtime => _j.dateMs('mtimeMs');
  bool get isMissing => _j.bool_('isMissing') ?? false;
  bool get isInvalid => _j.bool_('isInvalid') ?? false;
  String? get relPath => _j.str('relPath');
  int? get size => _j.int_('size');
  int? get numFiles => _j.int_('numFiles');

  Media get media => Media(_j.obj('media'));
  List<LibraryFile> get libraryFiles =>
      _j.list('libraryFiles', LibraryFile.new);

  /// Expanded items with `include=progress`.
  MediaProgress? get userMediaProgress =>
      switch (_j.objOrNull('userMediaProgress')) {
        final p? => MediaProgress(p),
        null => null,
      };

  /// With `collapseseries=1`: the series this entry stands for.
  CollapsedSeries? get collapsedSeries =>
      switch (_j.objOrNull('collapsedSeries')) {
        final s? => CollapsedSeries(s),
        null => null,
      };

  /// On podcast shelves of new episodes.
  PodcastEpisode? get recentEpisode => switch (_j.objOrNull('recentEpisode')) {
    final e? => PodcastEpisode(e),
    null => null,
  };

  DateTime? get progressLastUpdate => _j.dateMs('progressLastUpdate');
  JsonMap get raw => _j;
}

/// A book's or podcast's media; read the fields of the parent's
/// [LibraryItem.mediaType].
extension type const Media(JsonMap _j) {
  String? get coverPath => _j.str('coverPath');
  List<String> get tags => _j.strList('tags');
  Metadata get metadata => Metadata(_j.obj('metadata'));

  /// Minified and expanded books; full books have only [audioFiles].
  Duration? get duration => _j.durationSec('duration');
  int? get size => _j.int_('size');
  int? get numTracks => _j.int_('numTracks');
  int? get numAudioFiles => _j.int_('numAudioFiles');
  int? get numChapters => _j.int_('numChapters');

  // Book.
  List<AudioFile> get audioFiles => _j.list('audioFiles', AudioFile.new);
  List<Chapter> get chapters => _j.list('chapters', Chapter.new);

  /// Expanded books only.
  List<AudioTrack> get tracks => _j.list('tracks', AudioTrack.new);
  EbookFile? get ebookFile => switch (_j.objOrNull('ebookFile')) {
    final e? => EbookFile(e),
    null => null,
  };

  /// Minified books: the format of the ebook file, if there is one.
  String? get ebookFormat => _j.str('ebookFormat');

  // Podcast.
  List<PodcastEpisode> get episodes => _j.list('episodes', PodcastEpisode.new);
  int? get numEpisodes => _j.int_('numEpisodes');
  bool get autoDownloadEpisodes => _j.bool_('autoDownloadEpisodes') ?? false;

  JsonMap get raw => _j;
}

/// Book or podcast metadata. Full and expanded books list [authors] and
/// [series] with ids; minified ones join names into [authorName],
/// [narratorName] and [seriesName].
extension type const Metadata(JsonMap _j) {
  String? get title => _j.str('title');
  String? get titleIgnorePrefix => _j.str('titleIgnorePrefix');
  String? get subtitle => _j.str('subtitle');
  String? get description => _j.str('description');
  List<String> get genres => _j.strList('genres');
  String? get language => _j.str('language');
  bool get explicit => _j.bool_('explicit') ?? false;

  // Book.
  List<ItemPerson> get authors => _j.list('authors', ItemPerson.new);
  String? get authorName => _j.str('authorName');
  String? get authorNameLF => _j.str('authorNameLF');
  List<String> get narrators => _j.strList('narrators');
  String? get narratorName => _j.str('narratorName');

  /// A list on most payloads; one object on items filtered by series.
  List<ItemSeries> get series => switch (_j['series']) {
    Map() => [ItemSeries(_j.obj('series'))],
    _ => _j.list('series', ItemSeries.new),
  };

  /// True when [series] is the single object of a series filter.
  bool get seriesIsFilter => _j['series'] is Map;
  String? get seriesName => _j.str('seriesName');
  String? get publisher => _j.str('publisher');
  String? get publishedYear => _j.str('publishedYear');
  String? get publishedDate => _j.str('publishedDate');
  String? get isbn => _j.str('isbn');
  String? get asin => _j.str('asin');
  bool? get abridged => _j.bool_('abridged');

  // Podcast.
  String? get author => _j.str('author');
  String? get feedUrl => _j.str('feedUrl');
  String? get imageUrl => _j.str('imageUrl');
  String? get type => _j.str('type');

  JsonMap get raw => _j;
}

/// An author or narrator named on an item.
extension type const ItemPerson(JsonMap _j) {
  String get id => _j.id('id');
  String get name => _j.str('name') ?? '';
  JsonMap get raw => _j;
}

/// A series named on an item, with the item's place in it.
extension type const ItemSeries(JsonMap _j) {
  String get id => _j.id('id');
  String get name => _j.str('name') ?? '';
  String? get sequence => _j.str('sequence');
  JsonMap get raw => _j;
}

extension type const CollapsedSeries(JsonMap _j) {
  String get id => _j.id('id');
  String get name => _j.str('name') ?? '';
  String? get nameIgnorePrefix => _j.str('nameIgnorePrefix');
  int get numBooks => _j.int_('numBooks') ?? 0;
  String? get sequence => _j.str('sequence');
  List<String> get libraryItemIds => _j.strList('libraryItemIds');
  JsonMap get raw => _j;
}

extension type const FileMetadata(JsonMap _j) {
  String get filename => _j.str('filename') ?? '';
  String? get ext => _j.str('ext');
  String? get path => _j.str('path');
  String get relPath => _j.str('relPath') ?? '';
  int? get size => _j.int_('size');
  JsonMap get raw => _j;
}

extension type const AudioFile(JsonMap _j) {
  int get index => _j.int_('index') ?? 0;
  String get ino => _j.str('ino') ?? '';
  Duration get duration => _j.durationSec('duration') ?? Duration.zero;
  String get mimeType => _j.str('mimeType') ?? '';
  String? get codec => _j.str('codec');
  String? get format => _j.str('format');
  int? get bitRate => _j.int_('bitRate');
  bool get exclude => _j.bool_('exclude') ?? false;
  FileMetadata get metadata => FileMetadata(_j.obj('metadata'));
  JsonMap get raw => _j;
}

/// A playable track: on expanded books and in playback sessions.
extension type const AudioTrack(JsonMap _j) {
  int get index => _j.int_('index') ?? 0;
  Duration get startOffset => _j.durationSec('startOffset') ?? Duration.zero;
  Duration get duration => _j.durationSec('duration') ?? Duration.zero;
  String? get title => _j.str('title');
  String get contentUrl => _j.str('contentUrl') ?? '';
  String get mimeType => _j.str('mimeType') ?? '';
  String? get codec => _j.str('codec');
  FileMetadata? get metadata => switch (_j.objOrNull('metadata')) {
    final m? => FileMetadata(m),
    null => null,
  };
  JsonMap get raw => _j;
}

extension type const Chapter(JsonMap _j) {
  int get id => _j.int_('id') ?? 0;
  Duration get start => _j.durationSec('start') ?? Duration.zero;
  Duration get end => _j.durationSec('end') ?? Duration.zero;
  String get title => _j.str('title') ?? '';
  JsonMap get raw => _j;
}

extension type const PodcastEpisode(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryItemId => _j.str('libraryItemId') ?? '';
  String? get podcastId => _j.str('podcastId');
  String get title => _j.str('title') ?? '';
  String? get subtitle => _j.str('subtitle');
  String? get description => _j.str('description');
  String? get season => _j.str('season');
  String? get episode => _j.str('episode');
  String? get episodeType => _j.str('episodeType');
  DateTime? get publishedAt => _j.dateMs('publishedAt');

  /// The feed's date text, as RSS gave it.
  DateTime? get pubDate => _j.dateLoose('pubDate');

  /// Expanded episodes; otherwise read [audioFile]'s.
  Duration? get duration => _j.durationSec('duration');
  AudioFile? get audioFile => switch (_j.objOrNull('audioFile')) {
    final f? => AudioFile(f),
    null => null,
  };
  AudioTrack? get audioTrack => switch (_j.objOrNull('audioTrack')) {
    final t? => AudioTrack(t),
    null => null,
  };
  List<Chapter> get chapters => _j.list('chapters', Chapter.new);
  Enclosure? get enclosure => switch (_j.objOrNull('enclosure')) {
    final e? => Enclosure(e),
    null => null,
  };
  JsonMap get raw => _j;
}

/// Where a feed episode's audio lives.
extension type const Enclosure(JsonMap _j) {
  String get url => _j.str('url') ?? '';
  String? get type => _j.str('type');
  int? get length => _j.int_('length');
  JsonMap get raw => _j;
}

extension type const LibraryFile(JsonMap _j) {
  String get ino => _j.str('ino') ?? '';
  String get fileType => _j.str('fileType') ?? '';
  FileMetadata get metadata => FileMetadata(_j.obj('metadata'));
  JsonMap get raw => _j;
}

extension type const EbookFile(JsonMap _j) {
  String get ino => _j.str('ino') ?? '';
  String get ebookFormat => _j.str('ebookFormat') ?? '';
  FileMetadata get metadata => FileMetadata(_j.obj('metadata'));
  JsonMap get raw => _j;
}
