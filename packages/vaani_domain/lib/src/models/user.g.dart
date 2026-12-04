// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPermissions _$UserPermissionsFromJson(Map<String, dynamic> json) =>
    _UserPermissions(
      download: json['download'] as bool? ?? false,
      update: json['update'] as bool? ?? false,
      delete: json['delete'] as bool? ?? false,
      upload: json['upload'] as bool? ?? false,
      accessExplicitContent: json['accessExplicitContent'] as bool? ?? false,
      accessAllLibraries: json['accessAllLibraries'] as bool? ?? true,
      accessAllTags: json['accessAllTags'] as bool? ?? true,
    );

Map<String, dynamic> _$UserPermissionsToJson(_UserPermissions instance) =>
    <String, dynamic>{
      'download': instance.download,
      'update': instance.update,
      'delete': instance.delete,
      'upload': instance.upload,
      'accessExplicitContent': instance.accessExplicitContent,
      'accessAllLibraries': instance.accessAllLibraries,
      'accessAllTags': instance.accessAllTags,
    };

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  username: json['username'] as String,
  type: $enumDecode(_$UserTypeEnumMap, json['type']),
  permissions: json['permissions'] == null
      ? const UserPermissions()
      : UserPermissions.fromJson(json['permissions'] as Map<String, dynamic>),
  libraryIds:
      (json['libraryIds'] as List<dynamic>?)
          ?.map((e) => LibraryId.fromJson(e as String))
          .toList() ??
      const [],
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'type': _$UserTypeEnumMap[instance.type]!,
  'permissions': instance.permissions.toJson(),
  'libraryIds': instance.libraryIds.map((e) => e.toJson()).toList(),
};

const _$UserTypeEnumMap = {
  UserType.root: 'root',
  UserType.admin: 'admin',
  UserType.user: 'user',
  UserType.guest: 'guest',
};
