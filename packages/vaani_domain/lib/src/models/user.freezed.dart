// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPermissions {

 bool get download; bool get update; bool get delete; bool get upload; bool get accessExplicitContent; bool get accessAllLibraries; bool get accessAllTags;
/// Create a copy of UserPermissions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPermissionsCopyWith<UserPermissions> get copyWith => _$UserPermissionsCopyWithImpl<UserPermissions>(this as UserPermissions, _$identity);

  /// Serializes this UserPermissions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserPermissions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPermissions&&(identical(other.download, _this.download) || other.download == _this.download)&&(identical(other.update, _this.update) || other.update == _this.update)&&(identical(other.delete, _this.delete) || other.delete == _this.delete)&&(identical(other.upload, _this.upload) || other.upload == _this.upload)&&(identical(other.accessExplicitContent, _this.accessExplicitContent) || other.accessExplicitContent == _this.accessExplicitContent)&&(identical(other.accessAllLibraries, _this.accessAllLibraries) || other.accessAllLibraries == _this.accessAllLibraries)&&(identical(other.accessAllTags, _this.accessAllTags) || other.accessAllTags == _this.accessAllTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserPermissions;
  return Object.hash(runtimeType,_this.download,_this.update,_this.delete,_this.upload,_this.accessExplicitContent,_this.accessAllLibraries,_this.accessAllTags);
}

@override
String toString() {
  final _this = this as UserPermissions;
  return 'UserPermissions(download: ${_this.download}, update: ${_this.update}, delete: ${_this.delete}, upload: ${_this.upload}, accessExplicitContent: ${_this.accessExplicitContent}, accessAllLibraries: ${_this.accessAllLibraries}, accessAllTags: ${_this.accessAllTags})';
}


}

/// @nodoc
abstract mixin class $UserPermissionsCopyWith<$Res>  {
  factory $UserPermissionsCopyWith(UserPermissions value, $Res Function(UserPermissions) _then) = _$UserPermissionsCopyWithImpl;
@useResult
$Res call({
 bool download, bool update, bool delete, bool upload, bool accessExplicitContent, bool accessAllLibraries, bool accessAllTags
});




}
/// @nodoc
class _$UserPermissionsCopyWithImpl<$Res>
    implements $UserPermissionsCopyWith<$Res> {
  _$UserPermissionsCopyWithImpl(this._self, this._then);

  final UserPermissions _self;
  final $Res Function(UserPermissions) _then;

/// Create a copy of UserPermissions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? download = null,Object? update = null,Object? delete = null,Object? upload = null,Object? accessExplicitContent = null,Object? accessAllLibraries = null,Object? accessAllTags = null,}) {
  return _then(UserPermissions(
download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,upload: null == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool,accessExplicitContent: null == accessExplicitContent ? _self.accessExplicitContent : accessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,accessAllLibraries: null == accessAllLibraries ? _self.accessAllLibraries : accessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,accessAllTags: null == accessAllTags ? _self.accessAllTags : accessAllTags // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPermissions].
extension UserPermissionsPatterns on UserPermissions {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPermissions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPermissions() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPermissions value)  $default,){
final _that = this;
switch (_that) {
case _UserPermissions():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPermissions value)?  $default,){
final _that = this;
switch (_that) {
case _UserPermissions() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool download,  bool update,  bool delete,  bool upload,  bool accessExplicitContent,  bool accessAllLibraries,  bool accessAllTags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPermissions() when $default != null:
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.accessExplicitContent,_that.accessAllLibraries,_that.accessAllTags);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool download,  bool update,  bool delete,  bool upload,  bool accessExplicitContent,  bool accessAllLibraries,  bool accessAllTags)  $default,) {final _that = this;
switch (_that) {
case _UserPermissions():
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.accessExplicitContent,_that.accessAllLibraries,_that.accessAllTags);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool download,  bool update,  bool delete,  bool upload,  bool accessExplicitContent,  bool accessAllLibraries,  bool accessAllTags)?  $default,) {final _that = this;
switch (_that) {
case _UserPermissions() when $default != null:
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.accessExplicitContent,_that.accessAllLibraries,_that.accessAllTags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPermissions implements UserPermissions {
  const _UserPermissions({this.download = false, this.update = false, this.delete = false, this.upload = false, this.accessExplicitContent = false, this.accessAllLibraries = true, this.accessAllTags = true});
  factory _UserPermissions.fromJson(Map<String, dynamic> json) => _$UserPermissionsFromJson(json);

@override@JsonKey() final  bool download;
@override@JsonKey() final  bool update;
@override@JsonKey() final  bool delete;
@override@JsonKey() final  bool upload;
@override@JsonKey() final  bool accessExplicitContent;
@override@JsonKey() final  bool accessAllLibraries;
@override@JsonKey() final  bool accessAllTags;

/// Create a copy of UserPermissions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPermissionsCopyWith<_UserPermissions> get copyWith => __$UserPermissionsCopyWithImpl<_UserPermissions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPermissionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPermissions&&(identical(other.download, download) || other.download == download)&&(identical(other.update, update) || other.update == update)&&(identical(other.delete, delete) || other.delete == delete)&&(identical(other.upload, upload) || other.upload == upload)&&(identical(other.accessExplicitContent, accessExplicitContent) || other.accessExplicitContent == accessExplicitContent)&&(identical(other.accessAllLibraries, accessAllLibraries) || other.accessAllLibraries == accessAllLibraries)&&(identical(other.accessAllTags, accessAllTags) || other.accessAllTags == accessAllTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,download,update,delete,upload,accessExplicitContent,accessAllLibraries,accessAllTags);
}

@override
String toString() {
    return 'UserPermissions(download: $download, update: $update, delete: $delete, upload: $upload, accessExplicitContent: $accessExplicitContent, accessAllLibraries: $accessAllLibraries, accessAllTags: $accessAllTags)';
}


}

/// @nodoc
abstract mixin class _$UserPermissionsCopyWith<$Res> implements $UserPermissionsCopyWith<$Res> {
  factory _$UserPermissionsCopyWith(_UserPermissions value, $Res Function(_UserPermissions) _then) = __$UserPermissionsCopyWithImpl;
@override @useResult
$Res call({
 bool download, bool update, bool delete, bool upload, bool accessExplicitContent, bool accessAllLibraries, bool accessAllTags
});




}
/// @nodoc
class __$UserPermissionsCopyWithImpl<$Res>
    implements _$UserPermissionsCopyWith<$Res> {
  __$UserPermissionsCopyWithImpl(this._self, this._then);

  final _UserPermissions _self;
  final $Res Function(_UserPermissions) _then;

/// Create a copy of UserPermissions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? download = null,Object? update = null,Object? delete = null,Object? upload = null,Object? accessExplicitContent = null,Object? accessAllLibraries = null,Object? accessAllTags = null,}) {
  return _then(_UserPermissions(
download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,upload: null == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool,accessExplicitContent: null == accessExplicitContent ? _self.accessExplicitContent : accessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,accessAllLibraries: null == accessAllLibraries ? _self.accessAllLibraries : accessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,accessAllTags: null == accessAllTags ? _self.accessAllTags : accessAllTags // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$User {

 String get id; String get username; UserType get type; UserPermissions get permissions;/// Only read when [UserPermissions.accessAllLibraries] is false.
 List<LibraryId> get libraryIds;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as User;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions)&&const DeepCollectionEquality().equals(other.libraryIds, _this.libraryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as User;
  return Object.hash(runtimeType,_this.id,_this.username,_this.type,_this.permissions,const DeepCollectionEquality().hash(_this.libraryIds));
}

@override
String toString() {
  final _this = this as User;
  return 'User(id: ${_this.id}, username: ${_this.username}, type: ${_this.type}, permissions: ${_this.permissions}, libraryIds: ${_this.libraryIds})';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 String id, String username, UserType type, UserPermissions permissions, List<LibraryId> libraryIds
});


$UserPermissionsCopyWith<$Res> get permissions;

}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? type = null,Object? permissions = null,Object? libraryIds = null,}) {
  return _then(User(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as UserType,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as UserPermissions,libraryIds: null == libraryIds ? _self.libraryIds : libraryIds // ignore: cast_nullable_to_non_nullable
as List<LibraryId>,
  ));
}
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPermissionsCopyWith<$Res> get permissions {
  
  return $UserPermissionsCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _User value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _User value)  $default,){
final _that = this;
switch (_that) {
case _User():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _User value)?  $default,){
final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  UserType type,  UserPermissions permissions,  List<LibraryId> libraryIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.username,_that.type,_that.permissions,_that.libraryIds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  UserType type,  UserPermissions permissions,  List<LibraryId> libraryIds)  $default,) {final _that = this;
switch (_that) {
case _User():
return $default(_that.id,_that.username,_that.type,_that.permissions,_that.libraryIds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  UserType type,  UserPermissions permissions,  List<LibraryId> libraryIds)?  $default,) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.username,_that.type,_that.permissions,_that.libraryIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _User implements User {
  const _User({required this.id, required this.username, required this.type, this.permissions = const UserPermissions(),  List<LibraryId> libraryIds = const []}): _libraryIds = libraryIds;
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

@override final  String id;
@override final  String username;
@override final  UserType type;
@override@JsonKey() final  UserPermissions permissions;
/// Only read when [UserPermissions.accessAllLibraries] is false.
 final  List<LibraryId> _libraryIds;
/// Only read when [UserPermissions.accessAllLibraries] is false.
@override@JsonKey() List<LibraryId> get libraryIds {
  if (_libraryIds is EqualUnmodifiableListView) return _libraryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_libraryIds);
}


/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCopyWith<_User> get copyWith => __$UserCopyWithImpl<_User>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _User&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.type, type) || other.type == type)&&(identical(other.permissions, permissions) || other.permissions == permissions)&&const DeepCollectionEquality().equals(other.libraryIds, _libraryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,type,permissions,const DeepCollectionEquality().hash(_libraryIds));
}

@override
String toString() {
    return 'User(id: $id, username: $username, type: $type, permissions: $permissions, libraryIds: $libraryIds)';
}


}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) = __$UserCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, UserType type, UserPermissions permissions, List<LibraryId> libraryIds
});


@override $UserPermissionsCopyWith<$Res> get permissions;

}
/// @nodoc
class __$UserCopyWithImpl<$Res>
    implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? type = null,Object? permissions = null,Object? libraryIds = null,}) {
  return _then(_User(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as UserType,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as UserPermissions,libraryIds: null == libraryIds ? _self._libraryIds : libraryIds // ignore: cast_nullable_to_non_nullable
as List<LibraryId>,
  ));
}

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPermissionsCopyWith<$Res> get permissions {
  
  return $UserPermissionsCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}

// dart format on
