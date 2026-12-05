import 'dart:convert';
import 'dart:io';

import 'package:backend_memory/backend_memory.dart';
import 'package:vaani_domain/vaani_domain.dart';

final t0 = DateTime.utc(2026, 12, 1, 10);

const books = LibraryId('lib_books');
const pods = LibraryId('lib_pods');
const hidden = LibraryId('lib_hidden');

const alpha = ItemId('b_alpha');
const beta = ItemId('b_beta');
const gamma = ItemId('b_gamma');
const secret = ItemId('b_secret');
const cast = ItemId('p_cast');
const pilot = EpisodeId('e_pilot');

const ada = AuthorRef(id: AuthorId('a_ada'), name: 'Ada Writer');
const bo = AuthorRef(id: AuthorId('a_bo'), name: 'Bo Smith');
const saga = SeriesId('s_saga');

TrackInfo track(int index, Duration start, Duration length) => TrackInfo(
  index: index,
  startOffset: start,
  duration: length,
  mimeType: 'audio/mpeg',
  size: 1000 * index,
  fileName: 'part$index.mp3',
);

/// Two series books by Ada, one standalone by Bo, a podcast, and a library
/// the user may not open.
MemorySeed seed({
  UserType type = UserType.user,
  bool download = true,
  List<Progress> progress = const [],
}) => MemorySeed(
  server: ServerInfo(
    backendKind: BackendKind.memory,
    url: Uri.parse('memory://demo'),
    version: '1.0.0',
  ),
  user: User(
    id: 'u1',
    username: 'listener',
    type: type,
    permissions: UserPermissions(download: download, accessAllLibraries: false),
    libraryIds: const [books, pods],
  ),
  libraries: const [
    Library(
      id: pods,
      name: 'Podcasts',
      mediaKind: MediaKind.podcast,
      displayOrder: 2,
    ),
    Library(
      id: books,
      name: 'Books',
      mediaKind: MediaKind.book,
      displayOrder: 1,
    ),
    Library(
      id: hidden,
      name: 'Hidden',
      mediaKind: MediaKind.book,
      displayOrder: 3,
    ),
  ],
  items: [
    ItemDetail.book(
      book: BookSummary(
        id: alpha,
        libraryId: books,
        title: 'Alpha',
        authors: const [ada],
        narrators: const ['Nora Reader'],
        series: const [SeriesRef(id: saga, name: 'The Saga', sequence: '2')],
        genres: const ['Fantasy'],
        duration: const Duration(hours: 1),
        addedAt: DateTime.utc(2026, 1, 1),
      ),
      language: 'English',
      publishedYear: '2001',
      tracks: [
        track(1, Duration.zero, const Duration(minutes: 30)),
        track(2, const Duration(minutes: 30), const Duration(minutes: 30)),
      ],
    ),
    ItemDetail.book(
      book: BookSummary(
        id: beta,
        libraryId: books,
        title: 'Beta',
        authors: const [ada],
        series: const [SeriesRef(id: saga, name: 'The Saga', sequence: '1')],
        genres: const ['Science Fiction'],
        tags: const ['award'],
        duration: const Duration(hours: 2),
        addedAt: DateTime.utc(2026, 2, 1),
      ),
      publishedYear: '1999',
      tracks: [track(1, Duration.zero, const Duration(hours: 2))],
    ),
    ItemDetail.book(
      book: BookSummary(
        id: gamma,
        libraryId: books,
        title: 'Gamma',
        authors: const [bo],
        narrators: const ['Nora Reader'],
        duration: const Duration(minutes: 30),
        addedAt: DateTime.utc(2026, 3, 1),
      ),
      language: 'German',
      publisher: 'Small Press',
      publishedYear: '2020',
      tracks: [track(1, Duration.zero, const Duration(minutes: 30))],
      ebook: const EbookFile(format: 'epub', fileName: 'gamma.epub', size: 5),
    ),
    ItemDetail.book(
      book: BookSummary(id: secret, libraryId: hidden, title: 'Secret'),
      tracks: [track(1, Duration.zero, const Duration(minutes: 1))],
    ),
    ItemDetail.podcast(
      podcast: const PodcastSummary(
        id: cast,
        libraryId: pods,
        title: 'Quiet Cast',
        numEpisodes: 1,
      ),
      episodes: [
        Episode(
          id: pilot,
          itemId: cast,
          title: 'Pilot',
          duration: const Duration(minutes: 20),
          track: track(1, Duration.zero, const Duration(minutes: 20)),
        ),
      ],
    ),
  ],
  progress: progress,
  trackUris: {
    alpha.value: [
      Uri.parse('file:///demo/alpha1.mp3'),
      Uri.parse('file:///demo/alpha2.mp3'),
    ],
  },
);

Progress progressAt(
  ItemId item,
  Duration position,
  DateTime at, {
  EpisodeId? episode,
  Duration duration = const Duration(hours: 1),
}) => Progress(
  itemId: item,
  episodeId: episode,
  position: position,
  duration: duration,
  fraction: position.inMicroseconds / duration.inMicroseconds,
  lastUpdate: at,
);

/// A seed built from the ABS 2.38.0 goldens: domain JSON that `backend_abs`
/// produced from real server responses.
MemorySeed goldenSeed() {
  Object? golden(String name) => jsonDecode(
    File('../backend_abs/test/goldens/2.38.0/$name.json').readAsStringSync(),
  );
  Map<String, dynamic> map(String name) =>
      golden(name)! as Map<String, dynamic>;
  List<Map<String, dynamic>> list(String name) =>
      (golden(name)! as List).cast<Map<String, dynamic>>();

  final me = map('me');
  return MemorySeed(
    server: ServerInfo.fromJson(map('status')),
    user: User.fromJson(me['user'] as Map<String, dynamic>),
    libraries: list('libraries').map(Library.fromJson).toList(),
    items: [
      for (final name in [
        'item__book_chapters',
        'item__book_multifile',
        'item__book_no_series',
        'item__podcast',
      ])
        ItemDetail.fromJson(map(name)),
    ],
    progress: [
      for (final p in (me['progress'] as List).cast<Map<String, dynamic>>())
        Progress.fromJson(p),
    ],
    bookmarks: [
      for (final b in (me['bookmarks'] as List).cast<Map<String, dynamic>>())
        Bookmark.fromJson(b),
    ],
    collections: list('collections_list').map(Collection.fromJson).toList(),
    playlists: list('playlists_list').map(Playlist.fromJson).toList(),
    authors: list('authors_list').map(Author.fromJson).toList(),
    sessions: [
      for (final s
          in (map('listening_sessions')['items'] as List)
              .cast<Map<String, dynamic>>())
        ListeningSession.fromJson(s),
    ],
  );
}
