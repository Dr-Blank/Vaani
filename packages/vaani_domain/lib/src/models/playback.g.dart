// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlaybackClient _$PlaybackClientFromJson(Map<String, dynamic> json) =>
    _PlaybackClient(
      clientName: json['clientName'] as String,
      clientVersion: json['clientVersion'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String?,
      manufacturer: json['manufacturer'] as String?,
      model: json['model'] as String?,
      sdkVersion: json['sdkVersion'] as String?,
      supportedMimeTypes:
          (json['supportedMimeTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PlaybackClientToJson(_PlaybackClient instance) =>
    <String, dynamic>{
      'clientName': instance.clientName,
      'clientVersion': instance.clientVersion,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'manufacturer': instance.manufacturer,
      'model': instance.model,
      'sdkVersion': instance.sdkVersion,
      'supportedMimeTypes': instance.supportedMimeTypes,
    };

_PlayableTrack _$PlayableTrackFromJson(Map<String, dynamic> json) =>
    _PlayableTrack(
      index: (json['index'] as num).toInt(),
      uri: Uri.parse(json['uri'] as String),
      headers:
          (json['headers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      startOffset: Duration(microseconds: (json['startOffset'] as num).toInt()),
      duration: Duration(microseconds: (json['duration'] as num).toInt()),
      mimeType: json['mimeType'] as String?,
    );

Map<String, dynamic> _$PlayableTrackToJson(_PlayableTrack instance) =>
    <String, dynamic>{
      'index': instance.index,
      'uri': instance.uri.toString(),
      'headers': instance.headers,
      'startOffset': instance.startOffset.inMicroseconds,
      'duration': instance.duration.inMicroseconds,
      'mimeType': instance.mimeType,
    };

_PlaybackSession _$PlaybackSessionFromJson(Map<String, dynamic> json) =>
    _PlaybackSession(
      id: SessionId.fromJson(json['id'] as String),
      itemId: ItemId.fromJson(json['itemId'] as String),
      episodeId: json['episodeId'] == null
          ? null
          : EpisodeId.fromJson(json['episodeId'] as String),
      tracks: (json['tracks'] as List<dynamic>)
          .map((e) => PlayableTrack.fromJson(e as Map<String, dynamic>))
          .toList(),
      chapters:
          (json['chapters'] as List<dynamic>?)
              ?.map((e) => Chapter.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      startPosition: Duration(
        microseconds: (json['startPosition'] as num).toInt(),
      ),
      playMethod: $enumDecode(_$PlayMethodEnumMap, json['playMethod']),
    );

Map<String, dynamic> _$PlaybackSessionToJson(_PlaybackSession instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'itemId': instance.itemId.toJson(),
      'episodeId': instance.episodeId?.toJson(),
      'tracks': instance.tracks.map((e) => e.toJson()).toList(),
      'chapters': instance.chapters.map((e) => e.toJson()).toList(),
      'startPosition': instance.startPosition.inMicroseconds,
      'playMethod': _$PlayMethodEnumMap[instance.playMethod]!,
    };

const _$PlayMethodEnumMap = {
  PlayMethod.directPlay: 'directPlay',
  PlayMethod.directStream: 'directStream',
  PlayMethod.transcode: 'transcode',
  PlayMethod.local: 'local',
};

_DownloadFile _$DownloadFileFromJson(Map<String, dynamic> json) =>
    _DownloadFile(
      uri: Uri.parse(json['uri'] as String),
      headers:
          (json['headers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      relativePath: json['relativePath'] as String,
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DownloadFileToJson(_DownloadFile instance) =>
    <String, dynamic>{
      'uri': instance.uri.toString(),
      'headers': instance.headers,
      'relativePath': instance.relativePath,
      'size': instance.size,
    };

_ListeningSession _$ListeningSessionFromJson(
  Map<String, dynamic> json,
) => _ListeningSession(
  id: SessionId.fromJson(json['id'] as String),
  itemId: ItemId.fromJson(json['itemId'] as String),
  episodeId: json['episodeId'] == null
      ? null
      : EpisodeId.fromJson(json['episodeId'] as String),
  displayTitle: json['displayTitle'] as String,
  displayAuthor: json['displayAuthor'] as String?,
  duration: Duration(microseconds: (json['duration'] as num).toInt()),
  startPosition: Duration(microseconds: (json['startPosition'] as num).toInt()),
  currentPosition: Duration(
    microseconds: (json['currentPosition'] as num).toInt(),
  ),
  timeListening: Duration(microseconds: (json['timeListening'] as num).toInt()),
  startedAt: DateTime.parse(json['startedAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  playMethod: $enumDecodeNullable(_$PlayMethodEnumMap, json['playMethod']),
  deviceName: json['deviceName'] as String?,
);

Map<String, dynamic> _$ListeningSessionToJson(_ListeningSession instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'itemId': instance.itemId.toJson(),
      'episodeId': instance.episodeId?.toJson(),
      'displayTitle': instance.displayTitle,
      'displayAuthor': instance.displayAuthor,
      'duration': instance.duration.inMicroseconds,
      'startPosition': instance.startPosition.inMicroseconds,
      'currentPosition': instance.currentPosition.inMicroseconds,
      'timeListening': instance.timeListening.inMicroseconds,
      'startedAt': instance.startedAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'playMethod': _$PlayMethodEnumMap[instance.playMethod],
      'deviceName': instance.deviceName,
    };

_ItemListening _$ItemListeningFromJson(Map<String, dynamic> json) =>
    _ItemListening(
      itemId: ItemId.fromJson(json['itemId'] as String),
      title: json['title'] as String,
      timeListening: Duration(
        microseconds: (json['timeListening'] as num).toInt(),
      ),
    );

Map<String, dynamic> _$ItemListeningToJson(_ItemListening instance) =>
    <String, dynamic>{
      'itemId': instance.itemId.toJson(),
      'title': instance.title,
      'timeListening': instance.timeListening.inMicroseconds,
    };

_ListeningStats _$ListeningStatsFromJson(Map<String, dynamic> json) =>
    _ListeningStats(
      totalTime: Duration(microseconds: (json['totalTime'] as num).toInt()),
      days:
          (json['days'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, Duration(microseconds: (e as num).toInt())),
          ) ??
          const {},
      dayOfWeek:
          (json['dayOfWeek'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              int.parse(k),
              Duration(microseconds: (e as num).toInt()),
            ),
          ) ??
          const {},
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ItemListening.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      recentSessions:
          (json['recentSessions'] as List<dynamic>?)
              ?.map((e) => ListeningSession.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ListeningStatsToJson(_ListeningStats instance) =>
    <String, dynamic>{
      'totalTime': instance.totalTime.inMicroseconds,
      'days': instance.days.map((k, e) => MapEntry(k, e.inMicroseconds)),
      'dayOfWeek': instance.dayOfWeek.map(
        (k, e) => MapEntry(k.toString(), e.inMicroseconds),
      ),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'recentSessions': instance.recentSessions.map((e) => e.toJson()).toList(),
    };
