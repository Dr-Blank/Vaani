import 'package:vaani_domain/vaani_domain.dart';

/// Models with every optional field set, so tests and the saved snapshot
/// cover each field.
final t0 = DateTime.utc(2026, 12, 4, 10, 30);

final cover = ImageRef(
  path: 'api/items/li_1/cover',
  widthParam: 'width',
  formatParam: 'format',
  headers: {'X-Extra': '1'},
);

final progress = Progress(
  itemId: const ItemId('li_1'),
  episodeId: const EpisodeId('ep_1'),
  position: const Duration(minutes: 12),
  duration: const Duration(hours: 10),
  fraction: 0.02,
  isFinished: true,
  finishedAt: t0,
  lastUpdate: t0,
  hideFromContinueListening: true,
  ebookLocation: 'epubcfi(/6/4)',
  ebookProgress: 0.5,
);

final book = BookSummary(
  id: const ItemId('li_1'),
  libraryId: const LibraryId('lib_1'),
  title: 'Title',
  subtitle: 'Subtitle',
  sortTitle: 'Title, The',
  authors: const [
    AuthorRef(id: AuthorId('au_1'), name: 'A'),
    AuthorRef(name: 'No Id'),
  ],
  narrators: const ['N'],
  series: const [SeriesRef(id: SeriesId('se_1'), name: 'S', sequence: '2.5')],
  cover: cover,
  duration: const Duration(hours: 10),
  addedAt: t0,
  updatedAt: t0,
  genres: const ['Fantasy'],
  tags: const ['t'],
  explicit: true,
  hasEbook: true,
  collapsedSeries: const CollapsedSeries(
    id: SeriesId('se_1'),
    name: 'S',
    numBooks: 3,
  ),
  progress: progress,
);

final podcast = PodcastSummary(
  id: const ItemId('li_2'),
  libraryId: const LibraryId('lib_2'),
  title: 'Pod',
  sortTitle: 'Pod',
  authors: const [AuthorRef(name: 'Host')],
  cover: cover,
  addedAt: t0,
  updatedAt: t0,
  genres: const ['News'],
  tags: const ['t'],
  explicit: true,
  numEpisodes: 7,
);

const chapter = Chapter(
  index: 0,
  start: Duration.zero,
  end: Duration(minutes: 30),
  title: 'One',
);

const track = TrackInfo(
  index: 1,
  startOffset: Duration.zero,
  duration: Duration(hours: 1),
  mimeType: 'audio/mpeg',
  size: 1024,
  fileName: 'a.mp3',
);

final episode = Episode(
  id: const EpisodeId('ep_1'),
  itemId: const ItemId('li_2'),
  title: 'Ep',
  subtitle: 'Sub',
  season: '1',
  episode: '2',
  type: EpisodeType.bonus,
  publishedAt: t0,
  duration: const Duration(minutes: 40),
  description: '<p>d</p>',
  chapters: const [chapter],
  track: track,
);

final author = Author(
  id: const AuthorId('au_1'),
  libraryId: const LibraryId('lib_1'),
  name: 'A',
  description: 'd',
  image: cover,
  numBooks: 2,
);

final series = Series(
  id: const SeriesId('se_1'),
  libraryId: const LibraryId('lib_1'),
  name: 'S',
  description: 'd',
  numBooks: 3,
  covers: [cover],
);

final seriesDetail = SeriesDetail(series: series, books: [book]);

final session = ListeningSession(
  id: const SessionId('s_1'),
  itemId: const ItemId('li_1'),
  episodeId: const EpisodeId('ep_1'),
  displayTitle: 'Title',
  displayAuthor: 'A',
  duration: const Duration(hours: 10),
  startPosition: Duration.zero,
  currentPosition: const Duration(minutes: 30),
  timeListening: const Duration(minutes: 30),
  startedAt: t0,
  updatedAt: t0,
  playMethod: PlayMethod.local,
  deviceName: 'Pixel',
);

/// Every model the app persists, by name. `test/snapshots/v1.json` holds them
/// as encoded when the format was introduced.
final persisted = <String, Object>{
  'ServerInfo': ServerInfo(
    backendKind: BackendKind.audiobookshelf,
    url: Uri.parse('https://abs.example'),
    version: '2.26.0',
    name: 'Home',
    authMethods: const {AuthMethod.password, AuthMethod.apiKey},
    capabilities: Capability.values.toSet(),
  ),
  'User': const User(
    id: 'u_1',
    username: 'me',
    type: UserType.admin,
    permissions: UserPermissions(
      download: true,
      update: true,
      delete: true,
      upload: true,
      accessExplicitContent: true,
      accessAllLibraries: false,
      accessAllTags: false,
    ),
    libraryIds: [LibraryId('lib_1')],
  ),
  'Library': const Library(
    id: LibraryId('lib_1'),
    name: 'Books',
    mediaKind: MediaKind.podcast,
    icon: 'database',
    displayOrder: 2,
    settings: LibrarySettings(hideSingleBookSeries: true),
  ),
  'LibraryFilterValues': const LibraryFilterValues(
    authors: ['a'],
    series: ['s'],
    narrators: ['n'],
    genres: ['g'],
    tags: ['t'],
    languages: ['l'],
    publishers: ['p'],
  ),
  'Progress': progress,
  'BookDetail': ItemDetail.book(
    book: book,
    description: '<p>d</p>',
    publisher: 'P',
    publishedYear: '2020',
    publishedDate: t0,
    language: 'en',
    isbn: '978',
    asin: 'B0',
    abridged: true,
    chapters: const [chapter],
    tracks: const [track],
    ebook: const EbookFile(format: 'epub', size: 10, fileName: 'b.epub'),
    files: const [LibraryFile(fileName: 'a.mp3', fileType: 'audio', size: 1)],
  ),
  'PodcastDetail': ItemDetail.podcast(
    podcast: podcast,
    description: '<p>d</p>',
    language: 'en',
    feedUrl: Uri.parse('https://feed.example/rss'),
    podcastType: PodcastType.serial,
    autoDownload: true,
    episodes: [episode],
  ),
  'AuthorDetail': AuthorDetail(
    author: author,
    books: [book],
    series: [seriesDetail],
  ),
  'Collection': Collection(
    id: const CollectionId('c_1'),
    libraryId: const LibraryId('lib_1'),
    name: 'C',
    description: 'd',
    cover: cover,
    items: [book, podcast],
    updatedAt: t0,
  ),
  'Playlist': Playlist(
    id: const PlaylistId('p_1'),
    libraryId: const LibraryId('lib_1'),
    name: 'P',
    description: 'd',
    cover: cover,
    entries: [
      PlaylistEntry(item: book),
      PlaylistEntry(item: podcast, episode: episode),
    ],
    updatedAt: t0,
  ),
  'Bookmark': Bookmark(
    itemId: const ItemId('li_1'),
    time: const Duration(seconds: 90),
    title: 'here',
    createdAt: t0,
  ),
  'Shelf': Shelf.episodes(
    id: 'e',
    label: 'Episodes',
    entries: [EpisodeEntry(podcast: podcast, episode: episode)],
  ),
  'SearchResults': SearchResults(
    books: [book],
    podcasts: [podcast],
    authors: [author],
    series: [seriesDetail],
    narrators: const [Narrator(name: 'N', numBooks: 4)],
    tags: const ['t'],
    genres: const ['g'],
  ),
  'PlaybackSession': PlaybackSession(
    id: const SessionId('play_1'),
    itemId: const ItemId('li_1'),
    episodeId: const EpisodeId('ep_1'),
    tracks: [
      PlayableTrack(
        index: 1,
        uri: Uri.parse('https://abs.example/public/session/play_1/track/1'),
        headers: const {'X-Extra': '1'},
        startOffset: Duration.zero,
        duration: const Duration(hours: 1),
        mimeType: 'audio/mpeg',
      ),
    ],
    chapters: const [chapter],
    startPosition: const Duration(minutes: 5),
    playMethod: PlayMethod.directPlay,
  ),
  'DownloadFile': DownloadFile(
    uri: Uri.parse('https://abs.example/api/items/li_1/file/1/download'),
    headers: const {'X-Extra': '1'},
    relativePath: 'disc 1/a.mp3',
    size: 1024,
  ),
  'ListeningStats': ListeningStats(
    totalTime: const Duration(hours: 3),
    days: const {'2026-12-04': Duration(hours: 1)},
    dayOfWeek: const {4: Duration(hours: 1)},
    items: const [
      ItemListening(
        itemId: ItemId('li_1'),
        title: 'Title',
        timeListening: Duration(hours: 1),
      ),
    ],
    recentSessions: [session],
  ),
  'PlaybackClient': const PlaybackClient(
    clientName: 'Vaani',
    clientVersion: '0.1.2',
    deviceId: 'd',
    manufacturer: 'm',
    model: 'x',
    supportedMimeTypes: ['audio/mpeg'],
  ),
  'TokenCredentials': const Credentials.tokens(
    accessToken: 'access',
    refreshToken: 'refresh',
  ),
  'ApiKeyCredentials': const Credentials.apiKey('key'),
};
