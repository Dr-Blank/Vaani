// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Progress _$ProgressFromJson(Map<String, dynamic> json) => _Progress(
  itemId: ItemId.fromJson(json['itemId'] as String),
  episodeId: json['episodeId'] == null
      ? null
      : EpisodeId.fromJson(json['episodeId'] as String),
  position: Duration(microseconds: (json['position'] as num).toInt()),
  duration: Duration(microseconds: (json['duration'] as num).toInt()),
  fraction: (json['fraction'] as num).toDouble(),
  isFinished: json['isFinished'] as bool? ?? false,
  finishedAt: json['finishedAt'] == null
      ? null
      : DateTime.parse(json['finishedAt'] as String),
  lastUpdate: DateTime.parse(json['lastUpdate'] as String),
  hideFromContinueListening:
      json['hideFromContinueListening'] as bool? ?? false,
  ebookLocation: json['ebookLocation'] as String?,
  ebookProgress: (json['ebookProgress'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ProgressToJson(_Progress instance) => <String, dynamic>{
  'itemId': instance.itemId.toJson(),
  'episodeId': instance.episodeId?.toJson(),
  'position': instance.position.inMicroseconds,
  'duration': instance.duration.inMicroseconds,
  'fraction': instance.fraction,
  'isFinished': instance.isFinished,
  'finishedAt': instance.finishedAt?.toIso8601String(),
  'lastUpdate': instance.lastUpdate.toIso8601String(),
  'hideFromContinueListening': instance.hideFromContinueListening,
  'ebookLocation': instance.ebookLocation,
  'ebookProgress': instance.ebookProgress,
};
