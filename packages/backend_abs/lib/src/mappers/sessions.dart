import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';

/// Direct-play tracks use ABS's public session route, so they hold no
/// token. A transcode is an HLS stream that needs [authHeaders] on every
/// request, segments included.
PlaybackSession mapPlaybackSession(
  AbsUrls urls,
  abs.PlaybackSession session, {
  Map<String, String> authHeaders = const {},
}) => PlaybackSession(
  id: SessionId(session.id),
  itemId: ItemId(session.libraryItemId),
  episodeId: _episodeId(session.episodeId),
  tracks: [
    for (final track in session.audioTracks)
      if (session.playMethod == abs.PlayMethod.transcode)
        PlayableTrack(
          index: track.index,
          uri: urls.resolve(track.contentUrl),
          headers: authHeaders,
          startOffset: track.startOffset,
          duration: track.duration,
          mimeType: track.mimeType,
        )
      else
        PlayableTrack(
          index: track.index,
          uri: urls.sessionTrack(session.id, track.index),
          startOffset: track.startOffset,
          duration: track.duration,
          mimeType: track.mimeType,
        ),
  ],
  chapters: [for (final chapter in session.chapters) mapChapter(chapter)],
  startPosition: session.currentTime,
  playMethod: mapPlayMethod(session.playMethod),
);

ListeningSession mapListeningSession(abs.PlaybackSession session) =>
    ListeningSession(
      id: SessionId(session.id),
      itemId: ItemId(session.libraryItemId),
      episodeId: _episodeId(session.episodeId),
      displayTitle: session.displayTitle,
      displayAuthor: nonEmpty(session.displayAuthor),
      duration: session.duration,
      startPosition: session.startTime,
      currentPosition: session.currentTime,
      timeListening: session.timeListening,
      startedAt: utc(session.startedAt),
      updatedAt: utc(session.updatedAt),
      playMethod: mapPlayMethod(session.playMethod),
      deviceName: nonEmpty(session.deviceInfo?.deviceName),
    );

ListeningStats mapListeningStats(abs.ListeningStats stats) => ListeningStats(
  totalTime: stats.totalTime,
  days: stats.days,
  dayOfWeek: {
    for (final MapEntry(key: day, value: time) in stats.dayOfWeek.entries)
      ?_weekdays[day]: time,
  },
  items: [
    for (final item in stats.items)
      ItemListening(
        itemId: ItemId(item.id),
        title: item.mediaMetadata.title ?? '',
        timeListening: item.timeListening,
      ),
  ],
  recentSessions: [
    for (final session in stats.recentSessions) mapListeningSession(session),
  ],
);

/// ABS names weekdays in English; [DateTime.weekday] numbers them.
const _weekdays = {
  'Monday': DateTime.monday,
  'Tuesday': DateTime.tuesday,
  'Wednesday': DateTime.wednesday,
  'Thursday': DateTime.thursday,
  'Friday': DateTime.friday,
  'Saturday': DateTime.saturday,
  'Sunday': DateTime.sunday,
};

/// An unknown method plays like a direct play: through the session route.
PlayMethod mapPlayMethod(abs.PlayMethod method) => switch (method) {
  abs.PlayMethod.directPlay || abs.PlayMethod.unknown => PlayMethod.directPlay,
  abs.PlayMethod.directStream => PlayMethod.directStream,
  abs.PlayMethod.transcode => PlayMethod.transcode,
  abs.PlayMethod.local => PlayMethod.local,
};

abs.PlayRequest playRequest(PlaybackClient client) => abs.PlayRequest(
  deviceId: client.deviceId,
  clientName: client.clientName,
  clientVersion: client.clientVersion,
  deviceName: client.deviceName,
  manufacturer: client.manufacturer,
  model: client.model,
  sdkVersion: client.sdkVersion,
  supportedMimeTypes: client.supportedMimeTypes.isEmpty
      ? null
      : client.supportedMimeTypes,
  mediaPlayer: client.clientName,
);

/// Body entry for `POST /api/session/local-all`.
Map<String, Object?> localSessionJson(ListeningSession session) => {
  'id': session.id.value,
  'libraryItemId': session.itemId.value,
  'episodeId': session.episodeId?.value,
  'displayTitle': session.displayTitle,
  'displayAuthor': session.displayAuthor,
  'duration': _seconds(session.duration),
  'startTime': _seconds(session.startPosition),
  'currentTime': _seconds(session.currentPosition),
  'timeListening': _seconds(session.timeListening),
  'startedAt': session.startedAt.millisecondsSinceEpoch,
  'updatedAt': session.updatedAt.millisecondsSinceEpoch,
  'playMethod': abs.PlayMethod.local.value,
  'mediaPlayer': 'vaani',
};

double _seconds(Duration duration) => duration.inMicroseconds / 1e6;

EpisodeId? _episodeId(String? id) => switch (nonEmpty(id)) {
  final id? => EpisodeId(id),
  null => null,
};
