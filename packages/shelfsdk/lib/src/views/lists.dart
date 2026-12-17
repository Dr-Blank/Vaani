import '../json/readers.dart';
import 'item.dart';

/// A paged list reply: `results` plus `total`, as items, series,
/// collections and playlists come.
extension type const Page(JsonMap _j) {
  List<T> results<T>(T Function(JsonMap json) read) => _j.list('results', read);
  int get total => _j.int_('total') ?? 0;
  int get page => _j.int_('page') ?? 0;
  int get limit => _j.int_('limit') ?? 0;
  JsonMap get raw => _j;
}

extension type const Author(JsonMap _j) {
  String get id => _j.id('id');
  String? get libraryId => _j.str('libraryId');
  String get name => _j.str('name') ?? '';
  String? get lastFirst => _j.str('lastFirst');
  String? get description => _j.str('description');
  String? get imagePath => _j.str('imagePath');
  String? get asin => _j.str('asin');

  /// In library author lists.
  int? get numBooks => _j.int_('numBooks');

  /// `GET /api/authors/:id?include=items,series`.
  List<LibraryItem> get libraryItems =>
      _j.list('libraryItems', LibraryItem.new);
  List<Series> get series => _j.list('series', Series.new);
  DateTime? get addedAt => _j.dateMs('addedAt');
  DateTime? get updatedAt => _j.dateMs('updatedAt');
  JsonMap get raw => _j;
}

/// A series: in library lists and shelves with its [books], in an author's
/// reply with its [items], or alone from `GET /api/series/:id`.
extension type const Series(JsonMap _j) {
  String get id => _j.id('id');
  String? get libraryId => _j.str('libraryId');
  String get name => _j.str('name') ?? '';
  String? get nameIgnorePrefix => _j.str('nameIgnorePrefix');
  String? get description => _j.str('description');
  int? get numBooks => _j.int_('numBooks');
  List<LibraryItem> get books => _j.list('books', LibraryItem.new);
  List<LibraryItem> get items => _j.list('items', LibraryItem.new);
  DateTime? get addedAt => _j.dateMs('addedAt');
  DateTime? get updatedAt => _j.dateMs('updatedAt');
  JsonMap get raw => _j;
}

extension type const Narrator(JsonMap _j) {
  String get name => _j.str('name') ?? '';
  int get numBooks => _j.int_('numBooks') ?? 0;
  JsonMap get raw => _j;
}

enum ShelfType { book, series, authors, episode, podcast, unknown }

/// One row of `GET /api/libraries/:id/personalized`. Read [entities] with
/// the view [type] names.
extension type const Shelf(JsonMap _j) {
  String get id => _j.str('id') ?? '';
  String get label => _j.str('label') ?? '';
  String? get labelStringKey => _j.str('labelStringKey');
  ShelfType get type => _j.enumOr('type', ShelfType.values, ShelfType.unknown);
  int get total => _j.int_('total') ?? 0;
  List<T> entities<T>(T Function(JsonMap json) read) =>
      _j.list('entities', read);
  JsonMap get raw => _j;
}

/// `GET /api/libraries/:id/search`. Book libraries fill [book], podcast
/// libraries [podcast].
extension type const SearchResponse(JsonMap _j) {
  List<LibraryItem> get book => _hits('book');
  List<LibraryItem> get podcast => _hits('podcast');
  List<Author> get authors => _j.list('authors', Author.new);
  List<SeriesHit> get series => _j.list('series', SeriesHit.new);
  List<Narrator> get narrators => _j.list('narrators', Narrator.new);
  List<String> get tags => [
    for (final t in _j.list('tags', (j) => j)) ?t.str('name'),
  ];
  List<String> get genres => [
    for (final g in _j.list('genres', (j) => j)) ?g.str('name'),
  ];
  List<PodcastEpisode> get episodes => [
    for (final hit in _j.list('episodes', (j) => j))
      if (hit.objOrNull('episode') case final e?) PodcastEpisode(e),
  ];

  List<LibraryItem> _hits(String key) => [
    for (final hit in _j.list(key, (j) => j))
      LibraryItem(hit.obj('libraryItem')),
  ];
  JsonMap get raw => _j;
}

/// A series found by search, and its books that matched.
extension type const SeriesHit(JsonMap _j) {
  Series get series => Series(_j.obj('series'));
  List<LibraryItem> get books => _j.list('books', LibraryItem.new);
  JsonMap get raw => _j;
}

extension type const Collection(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryId => _j.str('libraryId') ?? '';
  String get name => _j.str('name') ?? '';
  String? get description => _j.str('description');
  List<LibraryItem> get books => _j.list('books', LibraryItem.new);
  DateTime? get lastUpdate => _j.dateMs('lastUpdate');
  DateTime? get createdAt => _j.dateMs('createdAt');
  JsonMap get raw => _j;
}

extension type const Playlist(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryId => _j.str('libraryId') ?? '';
  String? get userId => _j.str('userId');
  String get name => _j.str('name') ?? '';
  String? get description => _j.str('description');
  List<PlaylistItem> get items => _j.list('items', PlaylistItem.new);
  DateTime? get lastUpdate => _j.dateMs('lastUpdate');
  DateTime? get createdAt => _j.dateMs('createdAt');
  JsonMap get raw => _j;
}

extension type const PlaylistItem(JsonMap _j) {
  String get libraryItemId => _j.str('libraryItemId') ?? '';
  String? get episodeId => _j.str('episodeId');

  /// ABS sends playlists expanded, with the item and episode.
  LibraryItem? get libraryItem => switch (_j.objOrNull('libraryItem')) {
    final i? => LibraryItem(i),
    null => null,
  };
  PodcastEpisode? get episode => switch (_j.objOrNull('episode')) {
    final e? => PodcastEpisode(e),
    null => null,
  };
  JsonMap get raw => _j;
}
