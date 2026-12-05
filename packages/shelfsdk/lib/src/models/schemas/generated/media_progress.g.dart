// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../media_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaProgressDefault _$MediaProgressDefaultFromJson(
  Map<String, dynamic> json,
) => _MediaProgressDefault(
  id: json['id'] as String,
  libraryItemId: json['libraryItemId'] as String,
  episodeId: json['episodeId'] as String?,
  duration: const DurationPreciseSecondsConverter().fromJson(
    json['duration'] as num,
  ),
  progress: (json['progress'] as num?)?.toDouble(),
  currentTime: const DurationPreciseSecondsConverter().fromJson(
    json['currentTime'] as num,
  ),
  isFinished: json['isFinished'] as bool,
  hideFromContinueListening: json['hideFromContinueListening'] as bool,
  lastUpdate: const DateTimeEpochConverter().fromJson(
    (json['lastUpdate'] as num).toInt(),
  ),
  startedAt: const DateTimeEpochConverter().fromJson(
    (json['startedAt'] as num).toInt(),
  ),
  finishedAt: _$JsonConverterFromJson<int, DateTime>(
    json['finishedAt'],
    const DateTimeEpochConverter().fromJson,
  ),
  ebookLocation: json['ebookLocation'] as String?,
  ebookProgress: (json['ebookProgress'] as num?)?.toDouble(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$MediaProgressDefaultToJson(
  _MediaProgressDefault instance,
) => <String, dynamic>{
  'id': instance.id,
  'libraryItemId': instance.libraryItemId,
  'episodeId': instance.episodeId,
  'duration': const DurationPreciseSecondsConverter().toJson(instance.duration),
  'progress': instance.progress,
  'currentTime': const DurationPreciseSecondsConverter().toJson(
    instance.currentTime,
  ),
  'isFinished': instance.isFinished,
  'hideFromContinueListening': instance.hideFromContinueListening,
  'lastUpdate': const DateTimeEpochConverter().toJson(instance.lastUpdate),
  'startedAt': const DateTimeEpochConverter().toJson(instance.startedAt),
  'finishedAt': _$JsonConverterToJson<int, DateTime>(
    instance.finishedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'ebookLocation': instance.ebookLocation,
  'ebookProgress': instance.ebookProgress,
  'runtimeType': instance.$type,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

MediaProgressWithMedia _$MediaProgressWithMediaFromJson(
  Map<String, dynamic> json,
) => MediaProgressWithMedia(
  id: json['id'] as String,
  libraryItemId: json['libraryItemId'] as String,
  episodeId: json['episodeId'] as String?,
  duration: const DurationPreciseSecondsConverter().fromJson(
    json['duration'] as num,
  ),
  progress: (json['progress'] as num?)?.toDouble(),
  currentTime: const DurationPreciseSecondsConverter().fromJson(
    json['currentTime'] as num,
  ),
  isFinished: json['isFinished'] as bool,
  hideFromContinueListening: json['hideFromContinueListening'] as bool,
  lastUpdate: const DateTimeEpochConverter().fromJson(
    (json['lastUpdate'] as num).toInt(),
  ),
  startedAt: const DateTimeEpochConverter().fromJson(
    (json['startedAt'] as num).toInt(),
  ),
  finishedAt: _$JsonConverterFromJson<int, DateTime>(
    json['finishedAt'],
    const DateTimeEpochConverter().fromJson,
  ),
  ebookLocation: json['ebookLocation'] as String?,
  ebookProgress: (json['ebookProgress'] as num?)?.toDouble(),
  media: Media.fromJson(json['media'] as Map<String, dynamic>),
  episode: json['episode'] == null
      ? null
      : PodcastEpisode.fromJson(json['episode'] as Map<String, dynamic>),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$MediaProgressWithMediaToJson(
  MediaProgressWithMedia instance,
) => <String, dynamic>{
  'id': instance.id,
  'libraryItemId': instance.libraryItemId,
  'episodeId': instance.episodeId,
  'duration': const DurationPreciseSecondsConverter().toJson(instance.duration),
  'progress': instance.progress,
  'currentTime': const DurationPreciseSecondsConverter().toJson(
    instance.currentTime,
  ),
  'isFinished': instance.isFinished,
  'hideFromContinueListening': instance.hideFromContinueListening,
  'lastUpdate': const DateTimeEpochConverter().toJson(instance.lastUpdate),
  'startedAt': const DateTimeEpochConverter().toJson(instance.startedAt),
  'finishedAt': _$JsonConverterToJson<int, DateTime>(
    instance.finishedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'ebookLocation': instance.ebookLocation,
  'ebookProgress': instance.ebookProgress,
  'media': instance.media.toJson(),
  'episode': instance.episode?.toJson(),
  'runtimeType': instance.$type,
};
