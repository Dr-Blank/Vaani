// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelf.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemShelf _$ItemShelfFromJson(Map<String, dynamic> json) => ItemShelf(
  id: json['id'] as String,
  label: json['label'] as String,
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$ItemShelfToJson(ItemShelf instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'entries': instance.entries.map((e) => e.toJson()).toList(),
  'kind': instance.$type,
};

SeriesShelf _$SeriesShelfFromJson(Map<String, dynamic> json) => SeriesShelf(
  id: json['id'] as String,
  label: json['label'] as String,
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => SeriesDetail.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$SeriesShelfToJson(SeriesShelf instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

AuthorShelf _$AuthorShelfFromJson(Map<String, dynamic> json) => AuthorShelf(
  id: json['id'] as String,
  label: json['label'] as String,
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => Author.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$AuthorShelfToJson(AuthorShelf instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

EpisodeShelf _$EpisodeShelfFromJson(Map<String, dynamic> json) => EpisodeShelf(
  id: json['id'] as String,
  label: json['label'] as String,
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => EpisodeEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$EpisodeShelfToJson(EpisodeShelf instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

NarratorShelf _$NarratorShelfFromJson(Map<String, dynamic> json) =>
    NarratorShelf(
      id: json['id'] as String,
      label: json['label'] as String,
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map((e) => Narrator.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$NarratorShelfToJson(NarratorShelf instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'entries': instance.entries.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

_EpisodeEntry _$EpisodeEntryFromJson(Map<String, dynamic> json) =>
    _EpisodeEntry(
      podcast: PodcastSummary.fromJson(json['podcast'] as Map<String, dynamic>),
      episode: Episode.fromJson(json['episode'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EpisodeEntryToJson(_EpisodeEntry instance) =>
    <String, dynamic>{
      'podcast': instance.podcast.toJson(),
      'episode': instance.episode.toJson(),
    };
