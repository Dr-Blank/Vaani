// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Author _$AuthorFromJson(Map<String, dynamic> json) => _Author(
  id: AuthorId.fromJson(json['id'] as String),
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  name: json['name'] as String,
  description: json['description'] as String?,
  image: json['image'] == null
      ? null
      : ImageRef.fromJson(json['image'] as Map<String, dynamic>),
  numBooks: (json['numBooks'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AuthorToJson(_Author instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'libraryId': instance.libraryId.toJson(),
  'name': instance.name,
  'description': instance.description,
  'image': instance.image?.toJson(),
  'numBooks': instance.numBooks,
};

_AuthorDetail _$AuthorDetailFromJson(Map<String, dynamic> json) =>
    _AuthorDetail(
      author: Author.fromJson(json['author'] as Map<String, dynamic>),
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => BookSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => SeriesDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AuthorDetailToJson(_AuthorDetail instance) =>
    <String, dynamic>{
      'author': instance.author.toJson(),
      'books': instance.books.map((e) => e.toJson()).toList(),
      'series': instance.series.map((e) => e.toJson()).toList(),
    };

_Series _$SeriesFromJson(Map<String, dynamic> json) => _Series(
  id: SeriesId.fromJson(json['id'] as String),
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  name: json['name'] as String,
  description: json['description'] as String?,
  numBooks: (json['numBooks'] as num?)?.toInt() ?? 0,
  covers:
      (json['covers'] as List<dynamic>?)
          ?.map((e) => ImageRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$SeriesToJson(_Series instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'libraryId': instance.libraryId.toJson(),
  'name': instance.name,
  'description': instance.description,
  'numBooks': instance.numBooks,
  'covers': instance.covers.map((e) => e.toJson()).toList(),
};

_SeriesDetail _$SeriesDetailFromJson(Map<String, dynamic> json) =>
    _SeriesDetail(
      series: Series.fromJson(json['series'] as Map<String, dynamic>),
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => BookSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SeriesDetailToJson(_SeriesDetail instance) =>
    <String, dynamic>{
      'series': instance.series.toJson(),
      'books': instance.books.map((e) => e.toJson()).toList(),
    };

_Narrator _$NarratorFromJson(Map<String, dynamic> json) => _Narrator(
  name: json['name'] as String,
  numBooks: (json['numBooks'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NarratorToJson(_Narrator instance) => <String, dynamic>{
  'name': instance.name,
  'numBooks': instance.numBooks,
};
