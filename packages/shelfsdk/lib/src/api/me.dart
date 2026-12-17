import '../json/readers.dart';
import '../views/item.dart';
import '../views/session.dart';
import '../views/user.dart';
import 'client.dart';
import 'requests.dart';

/// The signed-in user: profile, progress, bookmarks, listening history.
final class MeArea extends Area {
  const MeArea(super.client);

  Future<User> get() async =>
      User(await client.object('GET', 'api/me', label: 'me'));

  /// Progress on a book, or on an episode of a podcast.
  Future<MediaProgress> progress(String itemId, {String? episodeId}) async =>
      MediaProgress(
        await client.object(
          'GET',
          _progressPath(itemId, episodeId),
          label: 'progress',
        ),
      );

  Future<void> updateProgress(
    String itemId,
    ProgressUpdate update, {
    String? episodeId,
  }) => client.send(
    'PATCH',
    _progressPath(itemId, episodeId),
    body: update.toJson(),
  );

  /// Each update names its item ([ProgressUpdate.libraryItemId]).
  Future<void> updateProgressBatch(List<ProgressUpdate> updates) => client.send(
    'PATCH',
    'api/me/progress/batch/update',
    body: [for (final u in updates) u.toJson()],
  );

  /// Takes a progress entry (by its own id) off "Continue listening".
  Future<User> removeFromContinueListening(String progressId) async => User(
    await client.object(
      'GET',
      'api/me/progress/$progressId/remove-from-continue-listening',
      label: 'me',
    ),
  );

  Future<List<LibraryItem>> itemsInProgress() async => (await client.object(
    'GET',
    'api/me/items-in-progress',
    label: 'items in progress',
  )).list('libraryItems', LibraryItem.new);

  Future<SessionsPage> listeningSessions({
    int? page,
    int? itemsPerPage,
  }) async => SessionsPage(
    await client.object(
      'GET',
      'api/me/listening-sessions',
      label: 'listening sessions',
      query: {
        'itemsPerPage': ?itemsPerPage?.toString(),
        'page': ?page?.toString(),
      },
    ),
  );

  Future<ListeningStats> listeningStats() async => ListeningStats(
    await client.object(
      'GET',
      'api/me/listening-stats',
      label: 'listening stats',
    ),
  );

  /// Bookmarks are keyed by item and whole second.
  Future<AudioBookmark> createBookmark(
    String itemId,
    Duration time,
    String title,
  ) async => AudioBookmark(
    await client.object(
      'POST',
      'api/me/item/$itemId/bookmark',
      label: 'bookmark',
      body: {'time': time.inSeconds, 'title': title},
    ),
  );

  Future<AudioBookmark> updateBookmark(
    String itemId,
    Duration time,
    String title,
  ) async => AudioBookmark(
    await client.object(
      'PATCH',
      'api/me/item/$itemId/bookmark',
      label: 'bookmark',
      body: {'time': time.inSeconds, 'title': title},
    ),
  );

  Future<void> deleteBookmark(String itemId, Duration time) =>
      client.send('DELETE', 'api/me/item/$itemId/bookmark/${time.inSeconds}');

  static String _progressPath(String itemId, String? episodeId) =>
      episodeId == null
      ? 'api/me/progress/$itemId'
      : 'api/me/progress/$itemId/$episodeId';
}
