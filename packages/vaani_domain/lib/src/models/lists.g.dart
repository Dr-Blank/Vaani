// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lists.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Collection _$CollectionFromJson(Map<String, dynamic> json) => _Collection(
  id: CollectionId.fromJson(json['id'] as String),
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  name: json['name'] as String,
  description: json['description'] as String?,
  cover: json['cover'] == null
      ? null
      : ImageRef.fromJson(json['cover'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CollectionToJson(_Collection instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'libraryId': instance.libraryId.toJson(),
      'name': instance.name,
      'description': instance.description,
      'cover': instance.cover?.toJson(),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_Playlist _$PlaylistFromJson(Map<String, dynamic> json) => _Playlist(
  id: PlaylistId.fromJson(json['id'] as String),
  libraryId: LibraryId.fromJson(json['libraryId'] as String),
  name: json['name'] as String,
  description: json['description'] as String?,
  cover: json['cover'] == null
      ? null
      : ImageRef.fromJson(json['cover'] as Map<String, dynamic>),
  entries:
      (json['entries'] as List<dynamic>?)
          ?.map((e) => PlaylistEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$PlaylistToJson(_Playlist instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'libraryId': instance.libraryId.toJson(),
  'name': instance.name,
  'description': instance.description,
  'cover': instance.cover?.toJson(),
  'entries': instance.entries.map((e) => e.toJson()).toList(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_PlaylistEntry _$PlaylistEntryFromJson(Map<String, dynamic> json) =>
    _PlaylistEntry(
      item: ItemSummary.fromJson(json['item'] as Map<String, dynamic>),
      episode: json['episode'] == null
          ? null
          : Episode.fromJson(json['episode'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlaylistEntryToJson(_PlaylistEntry instance) =>
    <String, dynamic>{
      'item': instance.item.toJson(),
      'episode': instance.episode?.toJson(),
    };

_Bookmark _$BookmarkFromJson(Map<String, dynamic> json) => _Bookmark(
  itemId: ItemId.fromJson(json['itemId'] as String),
  time: Duration(microseconds: (json['time'] as num).toInt()),
  title: json['title'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BookmarkToJson(_Bookmark instance) => <String, dynamic>{
  'itemId': instance.itemId.toJson(),
  'time': instance.time.inMicroseconds,
  'title': instance.title,
  'createdAt': instance.createdAt?.toIso8601String(),
};
