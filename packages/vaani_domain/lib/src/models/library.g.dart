// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibrarySettings _$LibrarySettingsFromJson(Map<String, dynamic> json) =>
    _LibrarySettings(
      hideSingleBookSeries: json['hideSingleBookSeries'] as bool? ?? false,
    );

Map<String, dynamic> _$LibrarySettingsToJson(_LibrarySettings instance) =>
    <String, dynamic>{'hideSingleBookSeries': instance.hideSingleBookSeries};

_Library _$LibraryFromJson(Map<String, dynamic> json) => _Library(
  id: LibraryId.fromJson(json['id'] as String),
  name: json['name'] as String,
  mediaKind: $enumDecode(_$MediaKindEnumMap, json['mediaKind']),
  icon: json['icon'] as String?,
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  settings: json['settings'] == null
      ? const LibrarySettings()
      : LibrarySettings.fromJson(json['settings'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LibraryToJson(_Library instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'name': instance.name,
  'mediaKind': _$MediaKindEnumMap[instance.mediaKind]!,
  'icon': instance.icon,
  'displayOrder': instance.displayOrder,
  'settings': instance.settings.toJson(),
};

const _$MediaKindEnumMap = {
  MediaKind.book: 'book',
  MediaKind.podcast: 'podcast',
};

_LibraryFilterValues _$LibraryFilterValuesFromJson(
  Map<String, dynamic> json,
) => _LibraryFilterValues(
  authors:
      (json['authors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  series:
      (json['series'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  narrators:
      (json['narrators'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  languages:
      (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  publishers:
      (json['publishers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$LibraryFilterValuesToJson(
  _LibraryFilterValues instance,
) => <String, dynamic>{
  'authors': instance.authors,
  'series': instance.series,
  'narrators': instance.narrators,
  'genres': instance.genres,
  'tags': instance.tags,
  'languages': instance.languages,
  'publishers': instance.publishers,
};
