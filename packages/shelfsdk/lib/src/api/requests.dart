import 'dart:convert';

double _seconds(Duration d) =>
    d.inMicroseconds / Duration.microsecondsPerSecond;

/// Query of `GET /api/libraries/:id/items`. Unset fields are left out, so
/// the server's defaults apply.
final class ItemsQuery {
  const ItemsQuery({
    this.limit,
    this.page,
    this.sort,
    this.descending,
    this.filter,
    this.collapseSeries,
  });

  final int? limit;
  final int? page;

  /// A sort key such as `media.metadata.title`, `addedAt` or `sequence`.
  final String? sort;
  final bool? descending;

  /// Built with [filter]: `<group>.<base64 value>`.
  final String? filter;
  final bool? collapseSeries;

  /// ABS filters name a group (`authors`, `series`, `genres`, `tags`,
  /// `narrators`, `languages`, `progress`, `issues`) and a base64 value.
  static String filterBy(String group, String value) =>
      '$group.${base64.encode(utf8.encode(value))}';

  Map<String, String> toQuery() => {
    'limit': ?limit?.toString(),
    'page': ?page?.toString(),
    'sort': ?sort,
    if (descending != null) 'desc': descending! ? '1' : '0',
    'filter': ?filter,
    if (collapseSeries != null) 'collapseseries': collapseSeries! ? '1' : '0',
  };
}

/// Body of `PATCH /api/me/progress/...`; with [libraryItemId] set, one entry
/// of a batch update.
final class ProgressUpdate {
  const ProgressUpdate({
    required this.duration,
    required this.progress,
    required this.currentTime,
    this.isFinished = false,
    this.hideFromContinueListening = false,
    this.finishedAt,
    this.ebookLocation,
    this.ebookProgress,
    this.libraryItemId,
    this.episodeId,
  });

  final Duration duration;

  /// 0–1.
  final double progress;
  final Duration currentTime;
  final bool isFinished;
  final bool hideFromContinueListening;
  final DateTime? finishedAt;
  final String? ebookLocation;
  final double? ebookProgress;
  final String? libraryItemId;
  final String? episodeId;

  Map<String, Object?> toJson() => {
    'libraryItemId': ?libraryItemId,
    'episodeId': ?episodeId,
    'duration': _seconds(duration),
    'progress': progress,
    'currentTime': _seconds(currentTime),
    'isFinished': isFinished,
    'hideFromContinueListening': hideFromContinueListening,
    'finishedAt': ?finishedAt?.millisecondsSinceEpoch,
    'ebookLocation': ?ebookLocation,
    'ebookProgress': ?ebookProgress,
  };
}

/// Body of `POST /api/items/:id/play[/:episodeId]`.
final class PlayRequest {
  const PlayRequest({
    required this.deviceId,
    required this.clientName,
    required this.clientVersion,
    this.deviceName,
    this.manufacturer,
    this.model,
    this.sdkVersion,
    this.mediaPlayer,
    this.supportedMimeTypes,
    this.forceDirectPlay,
    this.forceTranscode,
  });

  final String deviceId;
  final String clientName;
  final String clientVersion;
  final String? deviceName;
  final String? manufacturer;
  final String? model;
  final String? sdkVersion;
  final String? mediaPlayer;

  /// Formats the player can decode; others are transcoded.
  final List<String>? supportedMimeTypes;
  final bool? forceDirectPlay;
  final bool? forceTranscode;

  Map<String, Object?> toJson() => {
    'deviceInfo': {
      'deviceId': deviceId,
      'clientName': clientName,
      'deviceName': ?deviceName,
      'clientVersion': clientVersion,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'sdkVersion': ?sdkVersion,
    },
    'mediaPlayer': ?mediaPlayer,
    'supportedMimeTypes': ?supportedMimeTypes,
    'forceDirectPlay': ?forceDirectPlay,
    'forceTranscode': ?forceTranscode,
  };
}

/// Body of session sync and close.
Map<String, Object?> sessionPositionJson(
  Duration currentTime,
  Duration timeListened,
) => {
  'currentTime': _seconds(currentTime),
  'timeListened': _seconds(timeListened),
};
