// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../library_scan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryScanDefault _$LibraryScanDefaultFromJson(Map<String, dynamic> json) =>
    _LibraryScanDefault(
      libraryId: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      results: json['results'] == null
          ? null
          : LibraryScanResults.fromJson(
              json['results'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LibraryScanDefaultToJson(_LibraryScanDefault instance) =>
    <String, dynamic>{
      'id': instance.libraryId,
      'type': instance.type,
      'name': instance.name,
      'results': instance.results?.toJson(),
    };

_LibraryScanResultsDefault _$LibraryScanResultsDefaultFromJson(
  Map<String, dynamic> json,
) => _LibraryScanResultsDefault(
  added: (json['added'] as num).toInt(),
  updated: (json['updated'] as num).toInt(),
  missing: (json['missing'] as num).toInt(),
);

Map<String, dynamic> _$LibraryScanResultsDefaultToJson(
  _LibraryScanResultsDefault instance,
) => <String, dynamic>{
  'added': instance.added,
  'updated': instance.updated,
  'missing': instance.missing,
};
