import 'package:backend_memory/backend_memory.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

final t0 = DateTime.utc(2026, 12, 1, 10);

const books = LibraryId('lib_books');
const pods = LibraryId('lib_pods');
const alpha = ItemId('b_alpha');
const beta = ItemId('b_beta');
const cast = ItemId('p_cast');
const pilot = EpisodeId('e_pilot');

TrackInfo track(int index, Duration start, Duration length) => TrackInfo(
  index: index,
  startOffset: start,
  duration: length,
  mimeType: 'audio/mpeg',
  size: 100 * index,
  fileName: 'part$index.mp3',
);

final alphaDetail = ItemDetail.book(
  book: BookSummary(
    id: alpha,
    libraryId: books,
    title: 'Alpha',
    authors: const [AuthorRef(name: 'Ada Writer')],
    duration: const Duration(hours: 1),
    addedAt: DateTime.utc(2026, 1, 1),
  ),
  chapters: const [
    Chapter(
      index: 0,
      title: 'One',
      start: Duration.zero,
      end: Duration(hours: 1),
    ),
  ],
  tracks: [
    track(1, Duration.zero, const Duration(minutes: 30)),
    track(2, const Duration(minutes: 30), const Duration(minutes: 30)),
  ],
);

final betaDetail = ItemDetail.book(
  book: BookSummary(
    id: beta,
    libraryId: books,
    title: 'Beta',
    duration: const Duration(hours: 2),
    addedAt: DateTime.utc(2026, 2, 1),
  ),
  tracks: [track(1, Duration.zero, const Duration(hours: 2))],
);

final castDetail = ItemDetail.podcast(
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
);

/// Two books and a podcast, each in its own library.
MemorySeed librarySeed({
  List<Progress> progress = const [],
  String userId = 'u1',
}) => MemorySeed(
  server: ServerInfo(
    backendKind: BackendKind.memory,
    url: Uri.parse('memory://demo'),
    version: '1.0.0',
  ),
  user: User(
    id: userId,
    username: 'name-$userId',
    type: UserType.user,
    permissions: const UserPermissions(download: true),
  ),
  libraries: const [
    Library(id: books, name: 'Books', mediaKind: MediaKind.book),
    Library(
      id: pods,
      name: 'Podcasts',
      mediaKind: MediaKind.podcast,
      displayOrder: 1,
    ),
  ],
  items: [alphaDetail, betaDetail, castDetail],
  progress: progress,
);

/// The [i]th day's ten minutes of Alpha; a higher [i] is newer.
ListeningSession listeningSession(int i) => ListeningSession(
  id: SessionId('s$i'),
  itemId: alpha,
  displayTitle: 'Alpha',
  duration: const Duration(hours: 1),
  startPosition: Duration.zero,
  currentPosition: const Duration(minutes: 10),
  timeListening: const Duration(minutes: 10),
  startedAt: t0.add(Duration(days: i)),
  updatedAt: t0.add(Duration(days: i, minutes: 10)),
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

/// Stores an account row, which every per-account table refers to.
Future<AccountId> addAccount(VaaniDatabase db, [String id = 'acc1']) async {
  await db
      .into(db.accounts)
      .insert(
        AccountsCompanion.insert(
          id: id,
          kind: BackendKind.memory,
          serverUrl: Uri.parse('memory://$id'),
          userId: 'u1',
          username: 'name',
        ),
      );
  return AccountId(id);
}

/// A clock tests move by hand.
class TestClock {
  TestClock([DateTime? start]) : now = start ?? t0;

  DateTime now;

  DateTime call() => now;

  void advance(Duration by) => now = now.add(by);
}
