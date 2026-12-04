// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookDetail _$BookDetailFromJson(Map<String, dynamic> json) => BookDetail(
  book: BookSummary.fromJson(json['book'] as Map<String, dynamic>),
  description: json['description'] as String?,
  publisher: json['publisher'] as String?,
  publishedYear: json['publishedYear'] as String?,
  publishedDate: json['publishedDate'] == null
      ? null
      : DateTime.parse(json['publishedDate'] as String),
  language: json['language'] as String?,
  isbn: json['isbn'] as String?,
  asin: json['asin'] as String?,
  abridged: json['abridged'] as bool? ?? false,
  chapters:
      (json['chapters'] as List<dynamic>?)
          ?.map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  tracks:
      (json['tracks'] as List<dynamic>?)
          ?.map((e) => TrackInfo.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  ebook: json['ebook'] == null
      ? null
      : EbookFile.fromJson(json['ebook'] as Map<String, dynamic>),
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => LibraryFile.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$BookDetailToJson(BookDetail instance) =>
    <String, dynamic>{
      'book': instance.book.toJson(),
      'description': instance.description,
      'publisher': instance.publisher,
      'publishedYear': instance.publishedYear,
      'publishedDate': instance.publishedDate?.toIso8601String(),
      'language': instance.language,
      'isbn': instance.isbn,
      'asin': instance.asin,
      'abridged': instance.abridged,
      'chapters': instance.chapters.map((e) => e.toJson()).toList(),
      'tracks': instance.tracks.map((e) => e.toJson()).toList(),
      'ebook': instance.ebook?.toJson(),
      'files': instance.files.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

PodcastDetail _$PodcastDetailFromJson(Map<String, dynamic> json) =>
    PodcastDetail(
      podcast: PodcastSummary.fromJson(json['podcast'] as Map<String, dynamic>),
      description: json['description'] as String?,
      language: json['language'] as String?,
      feedUrl: json['feedUrl'] == null
          ? null
          : Uri.parse(json['feedUrl'] as String),
      podcastType: $enumDecodeNullable(
        _$PodcastTypeEnumMap,
        json['podcastType'],
      ),
      autoDownload: json['autoDownload'] as bool? ?? false,
      episodes:
          (json['episodes'] as List<dynamic>?)
              ?.map((e) => Episode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      files:
          (json['files'] as List<dynamic>?)
              ?.map((e) => LibraryFile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$PodcastDetailToJson(PodcastDetail instance) =>
    <String, dynamic>{
      'podcast': instance.podcast.toJson(),
      'description': instance.description,
      'language': instance.language,
      'feedUrl': instance.feedUrl?.toString(),
      'podcastType': _$PodcastTypeEnumMap[instance.podcastType],
      'autoDownload': instance.autoDownload,
      'episodes': instance.episodes.map((e) => e.toJson()).toList(),
      'files': instance.files.map((e) => e.toJson()).toList(),
      'kind': instance.$type,
    };

const _$PodcastTypeEnumMap = {
  PodcastType.episodic: 'episodic',
  PodcastType.serial: 'serial',
};
