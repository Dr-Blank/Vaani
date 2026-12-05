// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../podcast_episode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PodcastEpisodeDefault _$PodcastEpisodeDefaultFromJson(
  Map<String, dynamic> json,
) => _PodcastEpisodeDefault(
  libraryItemId: json['libraryItemId'] as String,
  id: json['id'] as String,
  index: (json['index'] as num?)?.toInt(),
  season: json['season'] as String?,
  episode: json['episode'] as String,
  episodeType: json['episodeType'] as String?,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  description: json['description'] as String?,
  enclosure: json['enclosure'] == null
      ? null
      : PodcastEpisodeEnclosure.fromJson(
          json['enclosure'] as Map<String, dynamic>,
        ),
  pubDate: json['pubDate'] as String?,
  audioFile: AudioFile.fromJson(json['audioFile'] as Map<String, dynamic>),
  publishedAt: _$JsonConverterFromJson<int, DateTime>(
    json['publishedAt'],
    const DateTimeEpochConverter().fromJson,
  ),
  addedAt: const DateTimeEpochConverter().fromJson(
    (json['addedAt'] as num).toInt(),
  ),
  updatedAt: const DateTimeEpochConverter().fromJson(
    (json['updatedAt'] as num).toInt(),
  ),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$PodcastEpisodeDefaultToJson(
  _PodcastEpisodeDefault instance,
) => <String, dynamic>{
  'libraryItemId': instance.libraryItemId,
  'id': instance.id,
  'index': instance.index,
  'season': instance.season,
  'episode': instance.episode,
  'episodeType': instance.episodeType,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'enclosure': instance.enclosure?.toJson(),
  'pubDate': instance.pubDate,
  'audioFile': instance.audioFile.toJson(),
  'publishedAt': _$JsonConverterToJson<int, DateTime>(
    instance.publishedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'addedAt': const DateTimeEpochConverter().toJson(instance.addedAt),
  'updatedAt': const DateTimeEpochConverter().toJson(instance.updatedAt),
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

PodcastEpisodeExpanded _$PodcastEpisodeExpandedFromJson(
  Map<String, dynamic> json,
) => PodcastEpisodeExpanded(
  libraryItemId: json['libraryItemId'] as String,
  id: json['id'] as String,
  index: (json['index'] as num?)?.toInt(),
  season: json['season'] as String?,
  episode: json['episode'] as String,
  episodeType: json['episodeType'] as String?,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  description: json['description'] as String?,
  enclosure: json['enclosure'] == null
      ? null
      : PodcastEpisodeEnclosure.fromJson(
          json['enclosure'] as Map<String, dynamic>,
        ),
  pubDate: json['pubDate'] as String?,
  audioFile: AudioFile.fromJson(json['audioFile'] as Map<String, dynamic>),
  publishedAt: _$JsonConverterFromJson<int, DateTime>(
    json['publishedAt'],
    const DateTimeEpochConverter().fromJson,
  ),
  addedAt: const DateTimeEpochConverter().fromJson(
    (json['addedAt'] as num).toInt(),
  ),
  updatedAt: const DateTimeEpochConverter().fromJson(
    (json['updatedAt'] as num).toInt(),
  ),
  audioTrack: AudioTrack.fromJson(json['audioTrack'] as Map<String, dynamic>),
  duration: const DurationPreciseSecondsConverter().fromJson(
    json['duration'] as num,
  ),
  size: (json['size'] as num).toInt(),
  podcast: json['podcast'] == null
      ? null
      : Media.fromJson(json['podcast'] as Map<String, dynamic>),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$PodcastEpisodeExpandedToJson(
  PodcastEpisodeExpanded instance,
) => <String, dynamic>{
  'libraryItemId': instance.libraryItemId,
  'id': instance.id,
  'index': instance.index,
  'season': instance.season,
  'episode': instance.episode,
  'episodeType': instance.episodeType,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'enclosure': instance.enclosure?.toJson(),
  'pubDate': instance.pubDate,
  'audioFile': instance.audioFile.toJson(),
  'publishedAt': _$JsonConverterToJson<int, DateTime>(
    instance.publishedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'addedAt': const DateTimeEpochConverter().toJson(instance.addedAt),
  'updatedAt': const DateTimeEpochConverter().toJson(instance.updatedAt),
  'audioTrack': instance.audioTrack.toJson(),
  'duration': const DurationPreciseSecondsConverter().toJson(instance.duration),
  'size': instance.size,
  'podcast': instance.podcast?.toJson(),
  'runtimeType': instance.$type,
};
