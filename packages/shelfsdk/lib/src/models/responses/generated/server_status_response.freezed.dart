// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../server_status_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ServerStatusResponse _$ServerStatusResponseFromJson(
  Map<String, dynamic> json
) {
    return _ServerStatusResponseDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$ServerStatusResponse {

 String? get app; String? get serverVersion; bool get isInit; String? get language; List<AuthMethod>? get authMethods;@JsonKey(name: 'ConfigPath') String? get configPath;@JsonKey(name: 'MetadataPath') String? get metadataPath; AuthFormData? get authFormData;
/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerStatusResponseCopyWith<ServerStatusResponse> get copyWith => _$ServerStatusResponseCopyWithImpl<ServerStatusResponse>(this as ServerStatusResponse, _$identity);

  /// Serializes this ServerStatusResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerStatusResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerStatusResponse&&(identical(other.app, _this.app) || other.app == _this.app)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.isInit, _this.isInit) || other.isInit == _this.isInit)&&(identical(other.language, _this.language) || other.language == _this.language)&&const DeepCollectionEquality().equals(other.authMethods, _this.authMethods)&&(identical(other.configPath, _this.configPath) || other.configPath == _this.configPath)&&(identical(other.metadataPath, _this.metadataPath) || other.metadataPath == _this.metadataPath)&&(identical(other.authFormData, _this.authFormData) || other.authFormData == _this.authFormData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerStatusResponse;
  return Object.hash(runtimeType,_this.app,_this.serverVersion,_this.isInit,_this.language,const DeepCollectionEquality().hash(_this.authMethods),_this.configPath,_this.metadataPath,_this.authFormData);
}

@override
String toString() {
  final _this = this as ServerStatusResponse;
  return 'ServerStatusResponse(app: ${_this.app}, serverVersion: ${_this.serverVersion}, isInit: ${_this.isInit}, language: ${_this.language}, authMethods: ${_this.authMethods}, configPath: ${_this.configPath}, metadataPath: ${_this.metadataPath}, authFormData: ${_this.authFormData})';
}


}

/// @nodoc
abstract mixin class $ServerStatusResponseCopyWith<$Res>  {
  factory $ServerStatusResponseCopyWith(ServerStatusResponse value, $Res Function(ServerStatusResponse) _then) = _$ServerStatusResponseCopyWithImpl;
@useResult
$Res call({
 String? app, String? serverVersion, bool isInit, String? language, List<AuthMethod>? authMethods,@JsonKey(name: 'ConfigPath') String? configPath,@JsonKey(name: 'MetadataPath') String? metadataPath, AuthFormData? authFormData
});


$AuthFormDataCopyWith<$Res>? get authFormData;

}
/// @nodoc
class _$ServerStatusResponseCopyWithImpl<$Res>
    implements $ServerStatusResponseCopyWith<$Res> {
  _$ServerStatusResponseCopyWithImpl(this._self, this._then);

  final ServerStatusResponse _self;
  final $Res Function(ServerStatusResponse) _then;

/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = freezed,Object? serverVersion = freezed,Object? isInit = null,Object? language = freezed,Object? authMethods = freezed,Object? configPath = freezed,Object? metadataPath = freezed,Object? authFormData = freezed,}) {
  return _then(ServerStatusResponse(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,isInit: null == isInit ? _self.isInit : isInit // ignore: cast_nullable_to_non_nullable
as bool,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,authMethods: freezed == authMethods ? _self.authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as List<AuthMethod>?,configPath: freezed == configPath ? _self.configPath : configPath // ignore: cast_nullable_to_non_nullable
as String?,metadataPath: freezed == metadataPath ? _self.metadataPath : metadataPath // ignore: cast_nullable_to_non_nullable
as String?,authFormData: freezed == authFormData ? _self.authFormData : authFormData // ignore: cast_nullable_to_non_nullable
as AuthFormData?,
  ));
}
/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFormDataCopyWith<$Res>? get authFormData {
    if (_self.authFormData == null) {
    return null;
  }

  return $AuthFormDataCopyWith<$Res>(_self.authFormData!, (value) {
    return _then(_self.copyWith(authFormData: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServerStatusResponse].
extension ServerStatusResponsePatterns on ServerStatusResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerStatusResponseDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerStatusResponseDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerStatusResponseDefault value)  $default,){
final _that = this;
switch (_that) {
case _ServerStatusResponseDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerStatusResponseDefault value)?  $default,){
final _that = this;
switch (_that) {
case _ServerStatusResponseDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? app,  String? serverVersion,  bool isInit,  String? language,  List<AuthMethod>? authMethods, @JsonKey(name: 'ConfigPath')  String? configPath, @JsonKey(name: 'MetadataPath')  String? metadataPath,  AuthFormData? authFormData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerStatusResponseDefault() when $default != null:
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authMethods,_that.configPath,_that.metadataPath,_that.authFormData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? app,  String? serverVersion,  bool isInit,  String? language,  List<AuthMethod>? authMethods, @JsonKey(name: 'ConfigPath')  String? configPath, @JsonKey(name: 'MetadataPath')  String? metadataPath,  AuthFormData? authFormData)  $default,) {final _that = this;
switch (_that) {
case _ServerStatusResponseDefault():
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authMethods,_that.configPath,_that.metadataPath,_that.authFormData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? app,  String? serverVersion,  bool isInit,  String? language,  List<AuthMethod>? authMethods, @JsonKey(name: 'ConfigPath')  String? configPath, @JsonKey(name: 'MetadataPath')  String? metadataPath,  AuthFormData? authFormData)?  $default,) {final _that = this;
switch (_that) {
case _ServerStatusResponseDefault() when $default != null:
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authMethods,_that.configPath,_that.metadataPath,_that.authFormData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerStatusResponseDefault implements ServerStatusResponse {
  const _ServerStatusResponseDefault({this.app, this.serverVersion, required this.isInit, this.language,  List<AuthMethod>? authMethods, @JsonKey(name: 'ConfigPath') this.configPath, @JsonKey(name: 'MetadataPath') this.metadataPath, this.authFormData}): _authMethods = authMethods;
  factory _ServerStatusResponseDefault.fromJson(Map<String, dynamic> json) => _$ServerStatusResponseDefaultFromJson(json);

@override final  String? app;
@override final  String? serverVersion;
@override final  bool isInit;
@override final  String? language;
 final  List<AuthMethod>? _authMethods;
@override List<AuthMethod>? get authMethods {
  final value = _authMethods;
  if (value == null) return null;
  if (_authMethods is EqualUnmodifiableListView) return _authMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ConfigPath') final  String? configPath;
@override@JsonKey(name: 'MetadataPath') final  String? metadataPath;
@override final  AuthFormData? authFormData;

/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerStatusResponseDefaultCopyWith<_ServerStatusResponseDefault> get copyWith => __$ServerStatusResponseDefaultCopyWithImpl<_ServerStatusResponseDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerStatusResponseDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerStatusResponseDefault&&(identical(other.app, app) || other.app == app)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.isInit, isInit) || other.isInit == isInit)&&(identical(other.language, language) || other.language == language)&&const DeepCollectionEquality().equals(other.authMethods, _authMethods)&&(identical(other.configPath, configPath) || other.configPath == configPath)&&(identical(other.metadataPath, metadataPath) || other.metadataPath == metadataPath)&&(identical(other.authFormData, authFormData) || other.authFormData == authFormData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,app,serverVersion,isInit,language,const DeepCollectionEquality().hash(_authMethods),configPath,metadataPath,authFormData);
}

@override
String toString() {
    return 'ServerStatusResponse(app: $app, serverVersion: $serverVersion, isInit: $isInit, language: $language, authMethods: $authMethods, configPath: $configPath, metadataPath: $metadataPath, authFormData: $authFormData)';
}


}

/// @nodoc
abstract mixin class _$ServerStatusResponseDefaultCopyWith<$Res> implements $ServerStatusResponseCopyWith<$Res> {
  factory _$ServerStatusResponseDefaultCopyWith(_ServerStatusResponseDefault value, $Res Function(_ServerStatusResponseDefault) _then) = __$ServerStatusResponseDefaultCopyWithImpl;
@override @useResult
$Res call({
 String? app, String? serverVersion, bool isInit, String? language, List<AuthMethod>? authMethods,@JsonKey(name: 'ConfigPath') String? configPath,@JsonKey(name: 'MetadataPath') String? metadataPath, AuthFormData? authFormData
});


@override $AuthFormDataCopyWith<$Res>? get authFormData;

}
/// @nodoc
class __$ServerStatusResponseDefaultCopyWithImpl<$Res>
    implements _$ServerStatusResponseDefaultCopyWith<$Res> {
  __$ServerStatusResponseDefaultCopyWithImpl(this._self, this._then);

  final _ServerStatusResponseDefault _self;
  final $Res Function(_ServerStatusResponseDefault) _then;

/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = freezed,Object? serverVersion = freezed,Object? isInit = null,Object? language = freezed,Object? authMethods = freezed,Object? configPath = freezed,Object? metadataPath = freezed,Object? authFormData = freezed,}) {
  return _then(_ServerStatusResponseDefault(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,isInit: null == isInit ? _self.isInit : isInit // ignore: cast_nullable_to_non_nullable
as bool,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,authMethods: freezed == authMethods ? _self._authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as List<AuthMethod>?,configPath: freezed == configPath ? _self.configPath : configPath // ignore: cast_nullable_to_non_nullable
as String?,metadataPath: freezed == metadataPath ? _self.metadataPath : metadataPath // ignore: cast_nullable_to_non_nullable
as String?,authFormData: freezed == authFormData ? _self.authFormData : authFormData // ignore: cast_nullable_to_non_nullable
as AuthFormData?,
  ));
}

/// Create a copy of ServerStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFormDataCopyWith<$Res>? get authFormData {
    if (_self.authFormData == null) {
    return null;
  }

  return $AuthFormDataCopyWith<$Res>(_self.authFormData!, (value) {
    return _then(_self.copyWith(authFormData: value));
  });
}
}

AuthFormData _$AuthFormDataFromJson(
  Map<String, dynamic> json
) {
    return _AuthFormDataDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$AuthFormData {

 String? get authLoginCustomMessage; String? get authOpenIDButtonText; bool? get authOpenIDAutoLaunch;
/// Create a copy of AuthFormData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthFormDataCopyWith<AuthFormData> get copyWith => _$AuthFormDataCopyWithImpl<AuthFormData>(this as AuthFormData, _$identity);

  /// Serializes this AuthFormData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthFormData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFormData&&(identical(other.authLoginCustomMessage, _this.authLoginCustomMessage) || other.authLoginCustomMessage == _this.authLoginCustomMessage)&&(identical(other.authOpenIDButtonText, _this.authOpenIDButtonText) || other.authOpenIDButtonText == _this.authOpenIDButtonText)&&(identical(other.authOpenIDAutoLaunch, _this.authOpenIDAutoLaunch) || other.authOpenIDAutoLaunch == _this.authOpenIDAutoLaunch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthFormData;
  return Object.hash(runtimeType,_this.authLoginCustomMessage,_this.authOpenIDButtonText,_this.authOpenIDAutoLaunch);
}

@override
String toString() {
  final _this = this as AuthFormData;
  return 'AuthFormData(authLoginCustomMessage: ${_this.authLoginCustomMessage}, authOpenIDButtonText: ${_this.authOpenIDButtonText}, authOpenIDAutoLaunch: ${_this.authOpenIDAutoLaunch})';
}


}

/// @nodoc
abstract mixin class $AuthFormDataCopyWith<$Res>  {
  factory $AuthFormDataCopyWith(AuthFormData value, $Res Function(AuthFormData) _then) = _$AuthFormDataCopyWithImpl;
@useResult
$Res call({
 String? authLoginCustomMessage, String? authOpenIDButtonText, bool? authOpenIDAutoLaunch
});




}
/// @nodoc
class _$AuthFormDataCopyWithImpl<$Res>
    implements $AuthFormDataCopyWith<$Res> {
  _$AuthFormDataCopyWithImpl(this._self, this._then);

  final AuthFormData _self;
  final $Res Function(AuthFormData) _then;

/// Create a copy of AuthFormData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authLoginCustomMessage = freezed,Object? authOpenIDButtonText = freezed,Object? authOpenIDAutoLaunch = freezed,}) {
  return _then(AuthFormData(
authLoginCustomMessage: freezed == authLoginCustomMessage ? _self.authLoginCustomMessage : authLoginCustomMessage // ignore: cast_nullable_to_non_nullable
as String?,authOpenIDButtonText: freezed == authOpenIDButtonText ? _self.authOpenIDButtonText : authOpenIDButtonText // ignore: cast_nullable_to_non_nullable
as String?,authOpenIDAutoLaunch: freezed == authOpenIDAutoLaunch ? _self.authOpenIDAutoLaunch : authOpenIDAutoLaunch // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthFormData].
extension AuthFormDataPatterns on AuthFormData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthFormDataDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthFormDataDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthFormDataDefault value)  $default,){
final _that = this;
switch (_that) {
case _AuthFormDataDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthFormDataDefault value)?  $default,){
final _that = this;
switch (_that) {
case _AuthFormDataDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? authLoginCustomMessage,  String? authOpenIDButtonText,  bool? authOpenIDAutoLaunch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthFormDataDefault() when $default != null:
return $default(_that.authLoginCustomMessage,_that.authOpenIDButtonText,_that.authOpenIDAutoLaunch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? authLoginCustomMessage,  String? authOpenIDButtonText,  bool? authOpenIDAutoLaunch)  $default,) {final _that = this;
switch (_that) {
case _AuthFormDataDefault():
return $default(_that.authLoginCustomMessage,_that.authOpenIDButtonText,_that.authOpenIDAutoLaunch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? authLoginCustomMessage,  String? authOpenIDButtonText,  bool? authOpenIDAutoLaunch)?  $default,) {final _that = this;
switch (_that) {
case _AuthFormDataDefault() when $default != null:
return $default(_that.authLoginCustomMessage,_that.authOpenIDButtonText,_that.authOpenIDAutoLaunch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthFormDataDefault implements AuthFormData {
  const _AuthFormDataDefault({this.authLoginCustomMessage, this.authOpenIDButtonText, this.authOpenIDAutoLaunch});
  factory _AuthFormDataDefault.fromJson(Map<String, dynamic> json) => _$AuthFormDataDefaultFromJson(json);

@override final  String? authLoginCustomMessage;
@override final  String? authOpenIDButtonText;
@override final  bool? authOpenIDAutoLaunch;

/// Create a copy of AuthFormData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthFormDataDefaultCopyWith<_AuthFormDataDefault> get copyWith => __$AuthFormDataDefaultCopyWithImpl<_AuthFormDataDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthFormDataDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthFormDataDefault&&(identical(other.authLoginCustomMessage, authLoginCustomMessage) || other.authLoginCustomMessage == authLoginCustomMessage)&&(identical(other.authOpenIDButtonText, authOpenIDButtonText) || other.authOpenIDButtonText == authOpenIDButtonText)&&(identical(other.authOpenIDAutoLaunch, authOpenIDAutoLaunch) || other.authOpenIDAutoLaunch == authOpenIDAutoLaunch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,authLoginCustomMessage,authOpenIDButtonText,authOpenIDAutoLaunch);
}

@override
String toString() {
    return 'AuthFormData(authLoginCustomMessage: $authLoginCustomMessage, authOpenIDButtonText: $authOpenIDButtonText, authOpenIDAutoLaunch: $authOpenIDAutoLaunch)';
}


}

/// @nodoc
abstract mixin class _$AuthFormDataDefaultCopyWith<$Res> implements $AuthFormDataCopyWith<$Res> {
  factory _$AuthFormDataDefaultCopyWith(_AuthFormDataDefault value, $Res Function(_AuthFormDataDefault) _then) = __$AuthFormDataDefaultCopyWithImpl;
@override @useResult
$Res call({
 String? authLoginCustomMessage, String? authOpenIDButtonText, bool? authOpenIDAutoLaunch
});




}
/// @nodoc
class __$AuthFormDataDefaultCopyWithImpl<$Res>
    implements _$AuthFormDataDefaultCopyWith<$Res> {
  __$AuthFormDataDefaultCopyWithImpl(this._self, this._then);

  final _AuthFormDataDefault _self;
  final $Res Function(_AuthFormDataDefault) _then;

/// Create a copy of AuthFormData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authLoginCustomMessage = freezed,Object? authOpenIDButtonText = freezed,Object? authOpenIDAutoLaunch = freezed,}) {
  return _then(_AuthFormDataDefault(
authLoginCustomMessage: freezed == authLoginCustomMessage ? _self.authLoginCustomMessage : authLoginCustomMessage // ignore: cast_nullable_to_non_nullable
as String?,authOpenIDButtonText: freezed == authOpenIDButtonText ? _self.authOpenIDButtonText : authOpenIDButtonText // ignore: cast_nullable_to_non_nullable
as String?,authOpenIDAutoLaunch: freezed == authOpenIDAutoLaunch ? _self.authOpenIDAutoLaunch : authOpenIDAutoLaunch // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
