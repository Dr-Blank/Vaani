import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';
import 'media.dart';

part 'playback.freezed.dart';
part 'playback.g.dart';

enum PlayMethod { directPlay, directStream, transcode, local }

/// Who is playing, sent when a session starts so the server can show it.
@freezed
abstract class PlaybackClient with _$PlaybackClient {
  const factory PlaybackClient({
    required String clientName,
    required String clientVersion,
    required String deviceId,

    /// The name the user gave the device, shown in the server's sessions.
    String? deviceName,
    String? manufacturer,
    String? model,

    /// OS version: Android API level, iOS version.
    String? sdkVersion,

    /// Mime types the player can decode; the server may transcode the rest.
    @Default([]) List<String> supportedMimeTypes,
  }) = _PlaybackClient;

  factory PlaybackClient.fromJson(Map<String, dynamic> json) =>
      _$PlaybackClientFromJson(json);
}

/// A track the player can open. [headers] are valid for this session only.
@freezed
abstract class PlayableTrack with _$PlayableTrack {
  const PlayableTrack._();

  const factory PlayableTrack({
    required int index,
    required Uri uri,
    @Default({}) Map<String, String> headers,
    required Duration startOffset,
    required Duration duration,
    String? mimeType,
  }) = _PlayableTrack;

  factory PlayableTrack.fromJson(Map<String, dynamic> json) =>
      _$PlayableTrackFromJson(json);

  /// Leaves out header values: they hold the session's token.
  @override
  String toString() =>
      'PlayableTrack(index: $index, uri: $uri, '
      'headers: ${headers.keys.toList()}, startOffset: $startOffset, '
      'duration: $duration, mimeType: $mimeType)';
}

@freezed
abstract class PlaybackSession with _$PlaybackSession {
  const factory PlaybackSession({
    required SessionId id,
    required ItemId itemId,
    EpisodeId? episodeId,
    required List<PlayableTrack> tracks,
    @Default([]) List<Chapter> chapters,
    required Duration startPosition,
    required PlayMethod playMethod,
  }) = _PlaybackSession;

  factory PlaybackSession.fromJson(Map<String, dynamic> json) =>
      _$PlaybackSessionFromJson(json);
}

/// A file to fetch for offline use. [relativePath] is where it goes inside
/// the item's download folder.
@freezed
abstract class DownloadFile with _$DownloadFile {
  const DownloadFile._();

  const factory DownloadFile({
    required Uri uri,
    @Default({}) Map<String, String> headers,
    required String relativePath,
    int? size,
  }) = _DownloadFile;

  factory DownloadFile.fromJson(Map<String, dynamic> json) =>
      _$DownloadFileFromJson(json);

  /// Leaves out header values: they hold the account's token.
  @override
  String toString() =>
      'DownloadFile(uri: $uri, headers: ${headers.keys.toList()}, '
      'relativePath: $relativePath, size: $size)';
}

/// A past or offline listening session, for history and for syncing listening
/// done without a connection.
@freezed
abstract class ListeningSession with _$ListeningSession {
  const factory ListeningSession({
    required SessionId id,
    required ItemId itemId,
    EpisodeId? episodeId,
    required String displayTitle,
    String? displayAuthor,
    required Duration duration,
    required Duration startPosition,
    required Duration currentPosition,
    required Duration timeListening,
    required DateTime startedAt,
    required DateTime updatedAt,
    PlayMethod? playMethod,
    String? deviceName,
  }) = _ListeningSession;

  factory ListeningSession.fromJson(Map<String, dynamic> json) =>
      _$ListeningSessionFromJson(json);
}

@freezed
abstract class ItemListening with _$ItemListening {
  const factory ItemListening({
    required ItemId itemId,
    required String title,
    required Duration timeListening,
  }) = _ItemListening;

  factory ItemListening.fromJson(Map<String, dynamic> json) =>
      _$ItemListeningFromJson(json);
}

@freezed
abstract class ListeningStats with _$ListeningStats {
  const factory ListeningStats({
    required Duration totalTime,

    /// Keyed by local date, `yyyy-MM-dd`.
    @Default({}) Map<String, Duration> days,

    /// Keyed by weekday, 1 = Monday as in [DateTime.weekday].
    @Default({}) Map<int, Duration> dayOfWeek,
    @Default([]) List<ItemListening> items,
    @Default([]) List<ListeningSession> recentSessions,
  }) = _ListeningStats;

  factory ListeningStats.fromJson(Map<String, dynamic> json) =>
      _$ListeningStatsFromJson(json);
}
