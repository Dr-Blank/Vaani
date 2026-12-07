// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerInfo {

 BackendKind get backendKind; Uri get url;/// Semver as the server reports it.
 String get version; String? get name; Set<AuthMethod> get authMethods;/// Label the server's admin set for the [AuthMethod.oidc] button, such
/// as the identity provider's name.
 String? get oidcButtonText; Set<Capability> get capabilities;
/// Create a copy of ServerInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerInfoCopyWith<ServerInfo> get copyWith => _$ServerInfoCopyWithImpl<ServerInfo>(this as ServerInfo, _$identity);

  /// Serializes this ServerInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerInfo&&(identical(other.backendKind, _this.backendKind) || other.backendKind == _this.backendKind)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.authMethods, _this.authMethods)&&(identical(other.oidcButtonText, _this.oidcButtonText) || other.oidcButtonText == _this.oidcButtonText)&&const DeepCollectionEquality().equals(other.capabilities, _this.capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerInfo;
  return Object.hash(runtimeType,_this.backendKind,_this.url,_this.version,_this.name,const DeepCollectionEquality().hash(_this.authMethods),_this.oidcButtonText,const DeepCollectionEquality().hash(_this.capabilities));
}

@override
String toString() {
  final _this = this as ServerInfo;
  return 'ServerInfo(backendKind: ${_this.backendKind}, url: ${_this.url}, version: ${_this.version}, name: ${_this.name}, authMethods: ${_this.authMethods}, oidcButtonText: ${_this.oidcButtonText}, capabilities: ${_this.capabilities})';
}


}

/// @nodoc
abstract mixin class $ServerInfoCopyWith<$Res>  {
  factory $ServerInfoCopyWith(ServerInfo value, $Res Function(ServerInfo) _then) = _$ServerInfoCopyWithImpl;
@useResult
$Res call({
 BackendKind backendKind, Uri url, String version, String? name, Set<AuthMethod> authMethods, String? oidcButtonText, Set<Capability> capabilities
});




}
/// @nodoc
class _$ServerInfoCopyWithImpl<$Res>
    implements $ServerInfoCopyWith<$Res> {
  _$ServerInfoCopyWithImpl(this._self, this._then);

  final ServerInfo _self;
  final $Res Function(ServerInfo) _then;

/// Create a copy of ServerInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backendKind = null,Object? url = null,Object? version = null,Object? name = freezed,Object? authMethods = null,Object? oidcButtonText = freezed,Object? capabilities = null,}) {
  return _then(ServerInfo(
backendKind: null == backendKind ? _self.backendKind : backendKind // ignore: cast_nullable_to_non_nullable
as BackendKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,authMethods: null == authMethods ? _self.authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as Set<AuthMethod>,oidcButtonText: freezed == oidcButtonText ? _self.oidcButtonText : oidcButtonText // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as Set<Capability>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerInfo].
extension ServerInfoPatterns on ServerInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerInfo value)  $default,){
final _that = this;
switch (_that) {
case _ServerInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ServerInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BackendKind backendKind,  Uri url,  String version,  String? name,  Set<AuthMethod> authMethods,  String? oidcButtonText,  Set<Capability> capabilities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerInfo() when $default != null:
return $default(_that.backendKind,_that.url,_that.version,_that.name,_that.authMethods,_that.oidcButtonText,_that.capabilities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BackendKind backendKind,  Uri url,  String version,  String? name,  Set<AuthMethod> authMethods,  String? oidcButtonText,  Set<Capability> capabilities)  $default,) {final _that = this;
switch (_that) {
case _ServerInfo():
return $default(_that.backendKind,_that.url,_that.version,_that.name,_that.authMethods,_that.oidcButtonText,_that.capabilities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BackendKind backendKind,  Uri url,  String version,  String? name,  Set<AuthMethod> authMethods,  String? oidcButtonText,  Set<Capability> capabilities)?  $default,) {final _that = this;
switch (_that) {
case _ServerInfo() when $default != null:
return $default(_that.backendKind,_that.url,_that.version,_that.name,_that.authMethods,_that.oidcButtonText,_that.capabilities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerInfo implements ServerInfo {
  const _ServerInfo({required this.backendKind, required this.url, required this.version, this.name,  Set<AuthMethod> authMethods = const {}, this.oidcButtonText,  Set<Capability> capabilities = const {}}): _authMethods = authMethods,_capabilities = capabilities;
  factory _ServerInfo.fromJson(Map<String, dynamic> json) => _$ServerInfoFromJson(json);

@override final  BackendKind backendKind;
@override final  Uri url;
/// Semver as the server reports it.
@override final  String version;
@override final  String? name;
 final  Set<AuthMethod> _authMethods;
@override@JsonKey() Set<AuthMethod> get authMethods {
  if (_authMethods is EqualUnmodifiableSetView) return _authMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_authMethods);
}

/// Label the server's admin set for the [AuthMethod.oidc] button, such
/// as the identity provider's name.
@override final  String? oidcButtonText;
 final  Set<Capability> _capabilities;
@override@JsonKey() Set<Capability> get capabilities {
  if (_capabilities is EqualUnmodifiableSetView) return _capabilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_capabilities);
}


/// Create a copy of ServerInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerInfoCopyWith<_ServerInfo> get copyWith => __$ServerInfoCopyWithImpl<_ServerInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerInfo&&(identical(other.backendKind, backendKind) || other.backendKind == backendKind)&&(identical(other.url, url) || other.url == url)&&(identical(other.version, version) || other.version == version)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.authMethods, _authMethods)&&(identical(other.oidcButtonText, oidcButtonText) || other.oidcButtonText == oidcButtonText)&&const DeepCollectionEquality().equals(other.capabilities, _capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,backendKind,url,version,name,const DeepCollectionEquality().hash(_authMethods),oidcButtonText,const DeepCollectionEquality().hash(_capabilities));
}

@override
String toString() {
    return 'ServerInfo(backendKind: $backendKind, url: $url, version: $version, name: $name, authMethods: $authMethods, oidcButtonText: $oidcButtonText, capabilities: $capabilities)';
}


}

/// @nodoc
abstract mixin class _$ServerInfoCopyWith<$Res> implements $ServerInfoCopyWith<$Res> {
  factory _$ServerInfoCopyWith(_ServerInfo value, $Res Function(_ServerInfo) _then) = __$ServerInfoCopyWithImpl;
@override @useResult
$Res call({
 BackendKind backendKind, Uri url, String version, String? name, Set<AuthMethod> authMethods, String? oidcButtonText, Set<Capability> capabilities
});




}
/// @nodoc
class __$ServerInfoCopyWithImpl<$Res>
    implements _$ServerInfoCopyWith<$Res> {
  __$ServerInfoCopyWithImpl(this._self, this._then);

  final _ServerInfo _self;
  final $Res Function(_ServerInfo) _then;

/// Create a copy of ServerInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backendKind = null,Object? url = null,Object? version = null,Object? name = freezed,Object? authMethods = null,Object? oidcButtonText = freezed,Object? capabilities = null,}) {
  return _then(_ServerInfo(
backendKind: null == backendKind ? _self.backendKind : backendKind // ignore: cast_nullable_to_non_nullable
as BackendKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,authMethods: null == authMethods ? _self._authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as Set<AuthMethod>,oidcButtonText: freezed == oidcButtonText ? _self.oidcButtonText : oidcButtonText // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self._capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as Set<Capability>,
  ));
}


}

// dart format on
