import '../json/readers.dart';
import '../views/item.dart';
import '../views/session.dart';
import 'client.dart';
import 'requests.dart';

final class ItemsArea extends Area {
  const ItemsArea(super.client);

  /// [include] lists extras such as `progress`, `authors`, `rssfeed`.
  Future<LibraryItem> get(
    String id, {
    bool expanded = false,
    List<String> include = const [],
  }) async => LibraryItem(
    await client.object(
      'GET',
      'api/items/$id',
      label: 'item',
      query: {
        if (expanded) 'expanded': '1',
        if (include.isNotEmpty) 'include': include.join(','),
      },
    ),
  );

  /// Opens a playback session for a book, or an episode of a podcast.
  Future<PlaybackSession> play(
    String id,
    PlayRequest request, {
    String? episodeId,
  }) async => PlaybackSession(
    await client.object(
      'POST',
      episodeId == null
          ? 'api/items/$id/play'
          : 'api/items/$id/play/$episodeId',
      label: 'session',
      body: request.toJson(),
    ),
  );
}

final class SessionsArea extends Area {
  const SessionsArea(super.client);

  Future<void> sync(
    String id, {
    required Duration currentTime,
    required Duration timeListened,
  }) => client.send(
    'POST',
    'api/session/$id/sync',
    body: sessionPositionJson(currentTime, timeListened),
  );

  Future<void> close(
    String id, {
    required Duration currentTime,
    required Duration timeListened,
  }) => client.send(
    'POST',
    'api/session/$id/close',
    body: sessionPositionJson(currentTime, timeListened),
  );

  /// Uploads sessions played offline, each as ABS's session JSON.
  Future<void> syncLocal(List<JsonMap> sessions) => client.send(
    'POST',
    'api/session/local-all',
    body: {'sessions': sessions},
  );
}

final class PodcastsArea extends Area {
  const PodcastsArea(super.client);

  /// Episodes in the feed that are not on the server yet.
  Future<List<PodcastEpisode>> checkNew(String id) async =>
      (await client.object(
        'GET',
        'api/podcasts/$id/checknew',
        label: 'new episodes',
      )).list('episodes', PodcastEpisode.new);

  /// Queues feed episodes (as [checkNew] returned them) for download.
  Future<void> downloadEpisodes(String id, List<JsonMap> episodes) =>
      client.send('POST', 'api/podcasts/$id/download-episodes', body: episodes);
}
