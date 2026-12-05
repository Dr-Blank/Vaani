// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memory_seed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemorySeed _$MemorySeedFromJson(Map<String, dynamic> json) => _MemorySeed(
  server: ServerInfo.fromJson(json['server'] as Map<String, dynamic>),
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  libraries:
      (json['libraries'] as List<dynamic>?)
          ?.map((e) => Library.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ItemDetail.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  progress:
      (json['progress'] as List<dynamic>?)
          ?.map((e) => Progress.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  bookmarks:
      (json['bookmarks'] as List<dynamic>?)
          ?.map((e) => Bookmark.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  collections:
      (json['collections'] as List<dynamic>?)
          ?.map((e) => Collection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  playlists:
      (json['playlists'] as List<dynamic>?)
          ?.map((e) => Playlist.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  authors:
      (json['authors'] as List<dynamic>?)
          ?.map((e) => Author.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  series:
      (json['series'] as List<dynamic>?)
          ?.map((e) => Series.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  shelves:
      (json['shelves'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => Shelf.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ) ??
      const {},
  sessions:
      (json['sessions'] as List<dynamic>?)
          ?.map((e) => ListeningSession.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  trackUris:
      (json['trackUris'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>).map((e) => Uri.parse(e as String)).toList(),
        ),
      ) ??
      const {},
);

Map<String, dynamic> _$MemorySeedToJson(_MemorySeed instance) =>
    <String, dynamic>{
      'server': instance.server.toJson(),
      'user': instance.user.toJson(),
      'libraries': instance.libraries.map((e) => e.toJson()).toList(),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'progress': instance.progress.map((e) => e.toJson()).toList(),
      'bookmarks': instance.bookmarks.map((e) => e.toJson()).toList(),
      'collections': instance.collections.map((e) => e.toJson()).toList(),
      'playlists': instance.playlists.map((e) => e.toJson()).toList(),
      'authors': instance.authors.map((e) => e.toJson()).toList(),
      'series': instance.series.map((e) => e.toJson()).toList(),
      'shelves': instance.shelves.map(
        (k, e) => MapEntry(k, e.map((e) => e.toJson()).toList()),
      ),
      'sessions': instance.sessions.map((e) => e.toJson()).toList(),
      'trackUris': instance.trackUris.map(
        (k, e) => MapEntry(k, e.map((e) => e.toString()).toList()),
      ),
    };
