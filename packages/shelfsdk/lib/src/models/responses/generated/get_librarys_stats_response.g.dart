// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../get_librarys_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetLibrarysStatsResponseDefault _$GetLibrarysStatsResponseDefaultFromJson(
  Map<String, dynamic> json,
) => _GetLibrarysStatsResponseDefault(
  totalItems: (json['totalItems'] as num).toInt(),
  totalAuthors: (json['totalAuthors'] as num).toInt(),
  totalGenres: (json['totalGenres'] as num).toInt(),
  totalDuration: const DurationPreciseSecondsConverter().fromJson(
    json['totalDuration'] as num,
  ),
  longestItems: (json['longestItems'] as List<dynamic>)
      .map((e) => LibraryItemStats.fromJson(e as Map<String, dynamic>))
      .toList(),
  numAudioTrack: (json['numAudioTrack'] as num).toInt(),
  totalSize: (json['totalSize'] as num).toInt(),
  authorsWithCount: (json['authorsWithCount'] as List<dynamic>)
      .map((e) => AuthorStats.fromJson(e as Map<String, dynamic>))
      .toList(),
  genresWithCount: (json['genresWithCount'] as List<dynamic>)
      .map((e) => GenreStats.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetLibrarysStatsResponseDefaultToJson(
  _GetLibrarysStatsResponseDefault instance,
) => <String, dynamic>{
  'totalItems': instance.totalItems,
  'totalAuthors': instance.totalAuthors,
  'totalGenres': instance.totalGenres,
  'totalDuration': const DurationPreciseSecondsConverter().toJson(
    instance.totalDuration,
  ),
  'longestItems': instance.longestItems.map((e) => e.toJson()).toList(),
  'numAudioTrack': instance.numAudioTrack,
  'totalSize': instance.totalSize,
  'authorsWithCount': instance.authorsWithCount.map((e) => e.toJson()).toList(),
  'genresWithCount': instance.genresWithCount.map((e) => e.toJson()).toList(),
};

_LibraryItemStatsDefault _$LibraryItemStatsDefaultFromJson(
  Map<String, dynamic> json,
) => _LibraryItemStatsDefault(
  id: json['id'] as String,
  title: json['title'] as String,
  duration: const DurationPreciseSecondsConverter().fromJson(
    json['duration'] as num,
  ),
);

Map<String, dynamic> _$LibraryItemStatsDefaultToJson(
  _LibraryItemStatsDefault instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'duration': const DurationPreciseSecondsConverter().toJson(instance.duration),
};

_AuthorStatsDefault _$AuthorStatsDefaultFromJson(Map<String, dynamic> json) =>
    _AuthorStatsDefault(
      id: json['id'] as String,
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$AuthorStatsDefaultToJson(_AuthorStatsDefault instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'count': instance.count,
    };

_GenreStatsDefault _$GenreStatsDefaultFromJson(Map<String, dynamic> json) =>
    _GenreStatsDefault(
      genre: json['genre'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$GenreStatsDefaultToJson(_GenreStatsDefault instance) =>
    <String, dynamic>{'genre': instance.genre, 'count': instance.count};
