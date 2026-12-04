// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthorFilter _$AuthorFilterFromJson(Map<String, dynamic> json) => AuthorFilter(
  AuthorRef.fromJson(json['author'] as Map<String, dynamic>),
  $type: json['by'] as String?,
);

Map<String, dynamic> _$AuthorFilterToJson(AuthorFilter instance) =>
    <String, dynamic>{'author': instance.author.toJson(), 'by': instance.$type};

SeriesFilter _$SeriesFilterFromJson(Map<String, dynamic> json) => SeriesFilter(
  SeriesRef.fromJson(json['series'] as Map<String, dynamic>),
  $type: json['by'] as String?,
);

Map<String, dynamic> _$SeriesFilterToJson(SeriesFilter instance) =>
    <String, dynamic>{'series': instance.series.toJson(), 'by': instance.$type};

NarratorFilter _$NarratorFilterFromJson(Map<String, dynamic> json) =>
    NarratorFilter(json['name'] as String, $type: json['by'] as String?);

Map<String, dynamic> _$NarratorFilterToJson(NarratorFilter instance) =>
    <String, dynamic>{'name': instance.name, 'by': instance.$type};

GenreFilter _$GenreFilterFromJson(Map<String, dynamic> json) =>
    GenreFilter(json['name'] as String, $type: json['by'] as String?);

Map<String, dynamic> _$GenreFilterToJson(GenreFilter instance) =>
    <String, dynamic>{'name': instance.name, 'by': instance.$type};

TagFilter _$TagFilterFromJson(Map<String, dynamic> json) =>
    TagFilter(json['name'] as String, $type: json['by'] as String?);

Map<String, dynamic> _$TagFilterToJson(TagFilter instance) => <String, dynamic>{
  'name': instance.name,
  'by': instance.$type,
};

LanguageFilter _$LanguageFilterFromJson(Map<String, dynamic> json) =>
    LanguageFilter(json['name'] as String, $type: json['by'] as String?);

Map<String, dynamic> _$LanguageFilterToJson(LanguageFilter instance) =>
    <String, dynamic>{'name': instance.name, 'by': instance.$type};

PublisherFilter _$PublisherFilterFromJson(Map<String, dynamic> json) =>
    PublisherFilter(json['name'] as String, $type: json['by'] as String?);

Map<String, dynamic> _$PublisherFilterToJson(PublisherFilter instance) =>
    <String, dynamic>{'name': instance.name, 'by': instance.$type};

ProgressFilter _$ProgressFilterFromJson(Map<String, dynamic> json) =>
    ProgressFilter(
      $enumDecode(_$ProgressStateEnumMap, json['state']),
      $type: json['by'] as String?,
    );

Map<String, dynamic> _$ProgressFilterToJson(ProgressFilter instance) =>
    <String, dynamic>{
      'state': _$ProgressStateEnumMap[instance.state]!,
      'by': instance.$type,
    };

const _$ProgressStateEnumMap = {
  ProgressState.notStarted: 'notStarted',
  ProgressState.inProgress: 'inProgress',
  ProgressState.finished: 'finished',
  ProgressState.notFinished: 'notFinished',
};

IssuesFilter _$IssuesFilterFromJson(Map<String, dynamic> json) =>
    IssuesFilter($type: json['by'] as String?);

Map<String, dynamic> _$IssuesFilterToJson(IssuesFilter instance) =>
    <String, dynamic>{'by': instance.$type};

_ItemSort _$ItemSortFromJson(Map<String, dynamic> json) => _ItemSort(
  field: $enumDecode(_$SortFieldEnumMap, json['field']),
  descending: json['descending'] as bool? ?? false,
);

Map<String, dynamic> _$ItemSortToJson(_ItemSort instance) => <String, dynamic>{
  'field': _$SortFieldEnumMap[instance.field]!,
  'descending': instance.descending,
};

const _$SortFieldEnumMap = {
  SortField.title: 'title',
  SortField.authorName: 'authorName',
  SortField.authorNameLastFirst: 'authorNameLastFirst',
  SortField.publishedYear: 'publishedYear',
  SortField.addedAt: 'addedAt',
  SortField.updatedAt: 'updatedAt',
  SortField.duration: 'duration',
  SortField.size: 'size',
  SortField.random: 'random',
};

_ItemQuery _$ItemQueryFromJson(Map<String, dynamic> json) => _ItemQuery(
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  filter: json['filter'] == null
      ? null
      : ItemFilter.fromJson(json['filter'] as Map<String, dynamic>),
  sort: json['sort'] == null
      ? const ItemSort(field: SortField.title)
      : ItemSort.fromJson(json['sort'] as Map<String, dynamic>),
  page: (json['page'] as num?)?.toInt() ?? 0,
  limit: (json['limit'] as num?)?.toInt() ?? 50,
  collapseSeries: json['collapseSeries'] as bool? ?? false,
);

Map<String, dynamic> _$ItemQueryToJson(_ItemQuery instance) =>
    <String, dynamic>{
      'libraryId': instance.libraryId.toJson(),
      'filter': instance.filter?.toJson(),
      'sort': instance.sort.toJson(),
      'page': instance.page,
      'limit': instance.limit,
      'collapseSeries': instance.collapseSeries,
    };

_Paged<T> _$PagedFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _Paged<T>(
  items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
  page: (json['page'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$PagedToJson<T>(
  _Paged<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'items': instance.items.map(toJsonT).toList(),
  'page': instance.page,
  'limit': instance.limit,
  'total': instance.total,
};

_SearchResults _$SearchResultsFromJson(Map<String, dynamic> json) =>
    _SearchResults(
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => BookSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      podcasts:
          (json['podcasts'] as List<dynamic>?)
              ?.map((e) => PodcastSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => Author.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      series:
          (json['series'] as List<dynamic>?)
              ?.map((e) => SeriesDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      narrators:
          (json['narrators'] as List<dynamic>?)
              ?.map((e) => Narrator.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SearchResultsToJson(_SearchResults instance) =>
    <String, dynamic>{
      'books': instance.books.map((e) => e.toJson()).toList(),
      'podcasts': instance.podcasts.map((e) => e.toJson()).toList(),
      'authors': instance.authors.map((e) => e.toJson()).toList(),
      'series': instance.series.map((e) => e.toJson()).toList(),
      'narrators': instance.narrators.map((e) => e.toJson()).toList(),
      'tags': instance.tags,
      'genres': instance.genres,
    };
