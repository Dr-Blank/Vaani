// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../create_update_progress_req_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateUpdateProgressReqParamsToJson(
  CreateUpdateProgressReqParams instance,
) => <String, dynamic>{
  'duration': ?_$JsonConverterToJson<num, Duration>(
    instance.duration,
    const DurationPreciseSecondsConverter().toJson,
  ),
  'progress': ?instance.progress,
  'currentTime': ?_$JsonConverterToJson<num, Duration>(
    instance.currentTime,
    const DurationPreciseSecondsConverter().toJson,
  ),
  'isFinished': ?instance.isFinished,
  'hideFromContinueListening': ?instance.hideFromContinueListening,
  'finishedAt': ?_$JsonConverterToJson<int, DateTime>(
    instance.finishedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'startedAt': ?_$JsonConverterToJson<int, DateTime>(
    instance.startedAt,
    const DateTimeEpochConverter().toJson,
  ),
  'ebookLocation': ?instance.ebookLocation,
  'ebookProgress': ?instance.ebookProgress,
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
