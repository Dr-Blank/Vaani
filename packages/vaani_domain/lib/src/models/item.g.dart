// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookSummary _$BookSummaryFromJson(Map<String, dynamic> json) => BookSummary(
  id: ItemId.fromJson(json['id'] as String),
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  sortTitle: json['sortTitle'] as String?,
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => AuthorRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  narrators:
      (json['narrators'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => SeriesRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  cover: json['cover'] == null
      ? null
      : ImageRef.fromJson(json['cover'] as Map<String, dynamic>),
  duration: json['duration'] == null
      ? null
      : Duration(microseconds: (json['duration'] as num).toInt()),
  addedAt: json['addedAt'] == null
      ? null
      : DateTime.parse(json['addedAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  explicit: json['explicit'] as bool? ?? false,
  hasEbook: json['hasEbook'] as bool? ?? false,
  collapsedSeries: json['collapsedSeries'] == null
      ? null
      : CollapsedSeries.fromJson(
          json['collapsedSeries'] as Map<String, dynamic>,
        ),
  progress: json['progress'] == null
      ? null
      : Progress.fromJson(json['progress'] as Map<String, dynamic>),
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$BookSummaryToJson(BookSummary instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'libraryId': instance.libraryId.toJson(),
      'title': instance.title,
      'subtitle': instance.subtitle,
      'sortTitle': instance.sortTitle,
      'authors': instance.authors.map((e) => e.toJson()).toList(),
      'narrators': instance.narrators,
      'series': instance.series.map((e) => e.toJson()).toList(),
      'cover': instance.cover?.toJson(),
      'duration': instance.duration?.inMicroseconds,
      'addedAt': instance.addedAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'genres': instance.genres,
      'tags': instance.tags,
      'explicit': instance.explicit,
      'hasEbook': instance.hasEbook,
      'collapsedSeries': instance.collapsedSeries?.toJson(),
      'progress': instance.progress?.toJson(),
      'kind': instance.$type,
    };

PodcastSummary _$PodcastSummaryFromJson(Map<String, dynamic> json) =>
    PodcastSummary(
      id: ItemId.fromJson(json['id'] as String),
      libraryId: LibraryId.fromJson(json['libraryId'] as String),
      title: json['title'] as String,
      sortTitle: json['sortTitle'] as String?,
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => AuthorRef.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      cover: json['cover'] == null
          ? null
          : ImageRef.fromJson(json['cover'] as Map<String, dynamic>),
      addedAt: json['addedAt'] == null
          ? null
          : DateTime.parse(json['addedAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      explicit: json['explicit'] as bool? ?? false,
      numEpisodes: (json['numEpisodes'] as num?)?.toInt() ?? 0,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$PodcastSummaryToJson(PodcastSummary instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'libraryId': instance.libraryId.toJson(),
      'title': instance.title,
      'sortTitle': instance.sortTitle,
      'authors': instance.authors.map((e) => e.toJson()).toList(),
      'cover': instance.cover?.toJson(),
      'addedAt': instance.addedAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'genres': instance.genres,
      'tags': instance.tags,
      'explicit': instance.explicit,
      'numEpisodes': instance.numEpisodes,
      'kind': instance.$type,
    };

_CollapsedSeries _$CollapsedSeriesFromJson(Map<String, dynamic> json) =>
    _CollapsedSeries(
      id: SeriesId.fromJson(json['id'] as String),
      name: json['name'] as String,
      numBooks: (json['numBooks'] as num).toInt(),
    );

Map<String, dynamic> _$CollapsedSeriesToJson(_CollapsedSeries instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'name': instance.name,
      'numBooks': instance.numBooks,
    };

_Episode _$EpisodeFromJson(Map<String, dynamic> json) => _Episode(
  id: EpisodeId.fromJson(json['id'] as String),
  itemId: ItemId.fromJson(json['itemId'] as String),
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  season: json['season'] as String?,
  episode: json['episode'] as String?,
  type: $enumDecodeNullable(_$EpisodeTypeEnumMap, json['type']),
  publishedAt: json['publishedAt'] == null
      ? null
      : DateTime.parse(json['publishedAt'] as String),
  duration: json['duration'] == null
      ? null
      : Duration(microseconds: (json['duration'] as num).toInt()),
  description: json['description'] as String?,
  chapters:
      (json['chapters'] as List<dynamic>?)
          ?.map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  track: json['track'] == null
      ? null
      : TrackInfo.fromJson(json['track'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EpisodeToJson(_Episode instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'itemId': instance.itemId.toJson(),
  'title': instance.title,
  'subtitle': instance.subtitle,
  'season': instance.season,
  'episode': instance.episode,
  'type': _$EpisodeTypeEnumMap[instance.type],
  'publishedAt': instance.publishedAt?.toIso8601String(),
  'duration': instance.duration?.inMicroseconds,
  'description': instance.description,
  'chapters': instance.chapters.map((e) => e.toJson()).toList(),
  'track': instance.track?.toJson(),
};

const _$EpisodeTypeEnumMap = {
  EpisodeType.full: 'full',
  EpisodeType.trailer: 'trailer',
  EpisodeType.bonus: 'bonus',
};
