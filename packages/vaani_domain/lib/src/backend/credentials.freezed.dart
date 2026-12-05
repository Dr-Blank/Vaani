// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credentials.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
Credentials _$CredentialsFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'tokens':
          return TokenCredentials.fromJson(
            json
          );
                case 'apiKey':
          return ApiKeyCredentials.fromJson(
            json
          );
                case 'legacyToken':
          return LegacyTokenCredentials.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'Credentials',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$Credentials {



  /// Serializes this Credentials to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Credentials);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Credentials()';
}


}

/// @nodoc
class $CredentialsCopyWith<$Res>  {
$CredentialsCopyWith(Credentials _, $Res Function(Credentials) __);
}


/// Adds pattern-matching-related methods to [Credentials].
extension CredentialsPatterns on Credentials {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TokenCredentials value)?  tokens,TResult Function( ApiKeyCredentials value)?  apiKey,TResult Function( LegacyTokenCredentials value)?  legacyToken,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TokenCredentials() when tokens != null:
return tokens(_that);case ApiKeyCredentials() when apiKey != null:
return apiKey(_that);case LegacyTokenCredentials() when legacyToken != null:
return legacyToken(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TokenCredentials value)  tokens,required TResult Function( ApiKeyCredentials value)  apiKey,required TResult Function( LegacyTokenCredentials value)  legacyToken,}){
final _that = this;
switch (_that) {
case TokenCredentials():
return tokens(_that);case ApiKeyCredentials():
return apiKey(_that);case LegacyTokenCredentials():
return legacyToken(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TokenCredentials value)?  tokens,TResult? Function( ApiKeyCredentials value)?  apiKey,TResult? Function( LegacyTokenCredentials value)?  legacyToken,}){
final _that = this;
switch (_that) {
case TokenCredentials() when tokens != null:
return tokens(_that);case ApiKeyCredentials() when apiKey != null:
return apiKey(_that);case LegacyTokenCredentials() when legacyToken != null:
return legacyToken(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String accessToken,  String refreshToken)?  tokens,TResult Function( String key)?  apiKey,TResult Function( String token)?  legacyToken,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TokenCredentials() when tokens != null:
return tokens(_that.accessToken,_that.refreshToken);case ApiKeyCredentials() when apiKey != null:
return apiKey(_that.key);case LegacyTokenCredentials() when legacyToken != null:
return legacyToken(_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String accessToken,  String refreshToken)  tokens,required TResult Function( String key)  apiKey,required TResult Function( String token)  legacyToken,}) {final _that = this;
switch (_that) {
case TokenCredentials():
return tokens(_that.accessToken,_that.refreshToken);case ApiKeyCredentials():
return apiKey(_that.key);case LegacyTokenCredentials():
return legacyToken(_that.token);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String accessToken,  String refreshToken)?  tokens,TResult? Function( String key)?  apiKey,TResult? Function( String token)?  legacyToken,}) {final _that = this;
switch (_that) {
case TokenCredentials() when tokens != null:
return tokens(_that.accessToken,_that.refreshToken);case ApiKeyCredentials() when apiKey != null:
return apiKey(_that.key);case LegacyTokenCredentials() when legacyToken != null:
return legacyToken(_that.token);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class TokenCredentials implements Credentials {
  const TokenCredentials({required this.accessToken, required this.refreshToken,  String? $type}): $type = $type ?? 'tokens';
  factory TokenCredentials.fromJson(Map<String, dynamic> json) => _$TokenCredentialsFromJson(json);

 final  String accessToken;
 final  String refreshToken;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TokenCredentialsCopyWith<TokenCredentials> get copyWith => _$TokenCredentialsCopyWithImpl<TokenCredentials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TokenCredentialsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenCredentials&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,refreshToken);
}

@override
String toString() {
    return 'Credentials.tokens(accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class $TokenCredentialsCopyWith<$Res> implements $CredentialsCopyWith<$Res> {
  factory $TokenCredentialsCopyWith(TokenCredentials value, $Res Function(TokenCredentials) _then) = _$TokenCredentialsCopyWithImpl;
@useResult
$Res call({
 String accessToken, String refreshToken
});




}
/// @nodoc
class _$TokenCredentialsCopyWithImpl<$Res>
    implements $TokenCredentialsCopyWith<$Res> {
  _$TokenCredentialsCopyWithImpl(this._self, this._then);

  final TokenCredentials _self;
  final $Res Function(TokenCredentials) _then;

/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? refreshToken = null,}) {
  return _then(TokenCredentials(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ApiKeyCredentials implements Credentials {
  const ApiKeyCredentials(this.key, { String? $type}): $type = $type ?? 'apiKey';
  factory ApiKeyCredentials.fromJson(Map<String, dynamic> json) => _$ApiKeyCredentialsFromJson(json);

 final  String key;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiKeyCredentialsCopyWith<ApiKeyCredentials> get copyWith => _$ApiKeyCredentialsCopyWithImpl<ApiKeyCredentials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiKeyCredentialsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiKeyCredentials&&(identical(other.key, key) || other.key == key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'Credentials.apiKey(key: $key)';
}


}

/// @nodoc
abstract mixin class $ApiKeyCredentialsCopyWith<$Res> implements $CredentialsCopyWith<$Res> {
  factory $ApiKeyCredentialsCopyWith(ApiKeyCredentials value, $Res Function(ApiKeyCredentials) _then) = _$ApiKeyCredentialsCopyWithImpl;
@useResult
$Res call({
 String key
});




}
/// @nodoc
class _$ApiKeyCredentialsCopyWithImpl<$Res>
    implements $ApiKeyCredentialsCopyWith<$Res> {
  _$ApiKeyCredentialsCopyWithImpl(this._self, this._then);

  final ApiKeyCredentials _self;
  final $Res Function(ApiKeyCredentials) _then;

/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(ApiKeyCredentials(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class LegacyTokenCredentials implements Credentials {
  const LegacyTokenCredentials(this.token, { String? $type}): $type = $type ?? 'legacyToken';
  factory LegacyTokenCredentials.fromJson(Map<String, dynamic> json) => _$LegacyTokenCredentialsFromJson(json);

 final  String token;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegacyTokenCredentialsCopyWith<LegacyTokenCredentials> get copyWith => _$LegacyTokenCredentialsCopyWithImpl<LegacyTokenCredentials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegacyTokenCredentialsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LegacyTokenCredentials&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token);
}

@override
String toString() {
    return 'Credentials.legacyToken(token: $token)';
}


}

/// @nodoc
abstract mixin class $LegacyTokenCredentialsCopyWith<$Res> implements $CredentialsCopyWith<$Res> {
  factory $LegacyTokenCredentialsCopyWith(LegacyTokenCredentials value, $Res Function(LegacyTokenCredentials) _then) = _$LegacyTokenCredentialsCopyWithImpl;
@useResult
$Res call({
 String token
});




}
/// @nodoc
class _$LegacyTokenCredentialsCopyWithImpl<$Res>
    implements $LegacyTokenCredentialsCopyWith<$Res> {
  _$LegacyTokenCredentialsCopyWithImpl(this._self, this._then);

  final LegacyTokenCredentials _self;
  final $Res Function(LegacyTokenCredentials) _then;

/// Create a copy of Credentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,}) {
  return _then(LegacyTokenCredentials(
null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
