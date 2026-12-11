// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlaybackClient {

 String get clientName; String get clientVersion; String get deviceId;/// The name the user gave the device, shown in the server's sessions.
 String? get deviceName; String? get manufacturer; String? get model;/// OS version: Android API level, iOS version.
 String? get sdkVersion;/// Mime types the player can decode; the server may transcode the rest.
 List<String> get supportedMimeTypes;
/// Create a copy of PlaybackClient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackClientCopyWith<PlaybackClient> get copyWith => _$PlaybackClientCopyWithImpl<PlaybackClient>(this as PlaybackClient, _$identity);

  /// Serializes this PlaybackClient to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaybackClient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackClient&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName)&&(identical(other.clientVersion, _this.clientVersion) || other.clientVersion == _this.clientVersion)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.sdkVersion, _this.sdkVersion) || other.sdkVersion == _this.sdkVersion)&&const DeepCollectionEquality().equals(other.supportedMimeTypes, _this.supportedMimeTypes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackClient;
  return Object.hash(runtimeType,_this.clientName,_this.clientVersion,_this.deviceId,_this.deviceName,_this.manufacturer,_this.model,_this.sdkVersion,const DeepCollectionEquality().hash(_this.supportedMimeTypes));
}

@override
String toString() {
  final _this = this as PlaybackClient;
  return 'PlaybackClient(clientName: ${_this.clientName}, clientVersion: ${_this.clientVersion}, deviceId: ${_this.deviceId}, deviceName: ${_this.deviceName}, manufacturer: ${_this.manufacturer}, model: ${_this.model}, sdkVersion: ${_this.sdkVersion}, supportedMimeTypes: ${_this.supportedMimeTypes})';
}


}

/// @nodoc
abstract mixin class $PlaybackClientCopyWith<$Res>  {
  factory $PlaybackClientCopyWith(PlaybackClient value, $Res Function(PlaybackClient) _then) = _$PlaybackClientCopyWithImpl;
@useResult
$Res call({
 String clientName, String clientVersion, String deviceId, String? deviceName, String? manufacturer, String? model, String? sdkVersion, List<String> supportedMimeTypes
});




}
/// @nodoc
class _$PlaybackClientCopyWithImpl<$Res>
    implements $PlaybackClientCopyWith<$Res> {
  _$PlaybackClientCopyWithImpl(this._self, this._then);

  final PlaybackClient _self;
  final $Res Function(PlaybackClient) _then;

/// Create a copy of PlaybackClient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientName = null,Object? clientVersion = null,Object? deviceId = null,Object? deviceName = freezed,Object? manufacturer = freezed,Object? model = freezed,Object? sdkVersion = freezed,Object? supportedMimeTypes = null,}) {
  return _then(PlaybackClient(
clientName: null == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String,clientVersion: null == clientVersion ? _self.clientVersion : clientVersion // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,sdkVersion: freezed == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String?,supportedMimeTypes: null == supportedMimeTypes ? _self.supportedMimeTypes : supportedMimeTypes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaybackClient].
extension PlaybackClientPatterns on PlaybackClient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackClient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackClient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackClient value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackClient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackClient value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackClient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientName,  String clientVersion,  String deviceId,  String? deviceName,  String? manufacturer,  String? model,  String? sdkVersion,  List<String> supportedMimeTypes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackClient() when $default != null:
return $default(_that.clientName,_that.clientVersion,_that.deviceId,_that.deviceName,_that.manufacturer,_that.model,_that.sdkVersion,_that.supportedMimeTypes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientName,  String clientVersion,  String deviceId,  String? deviceName,  String? manufacturer,  String? model,  String? sdkVersion,  List<String> supportedMimeTypes)  $default,) {final _that = this;
switch (_that) {
case _PlaybackClient():
return $default(_that.clientName,_that.clientVersion,_that.deviceId,_that.deviceName,_that.manufacturer,_that.model,_that.sdkVersion,_that.supportedMimeTypes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientName,  String clientVersion,  String deviceId,  String? deviceName,  String? manufacturer,  String? model,  String? sdkVersion,  List<String> supportedMimeTypes)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackClient() when $default != null:
return $default(_that.clientName,_that.clientVersion,_that.deviceId,_that.deviceName,_that.manufacturer,_that.model,_that.sdkVersion,_that.supportedMimeTypes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackClient implements PlaybackClient {
  const _PlaybackClient({required this.clientName, required this.clientVersion, required this.deviceId, this.deviceName, this.manufacturer, this.model, this.sdkVersion,  List<String> supportedMimeTypes = const []}): _supportedMimeTypes = supportedMimeTypes;
  factory _PlaybackClient.fromJson(Map<String, dynamic> json) => _$PlaybackClientFromJson(json);

@override final  String clientName;
@override final  String clientVersion;
@override final  String deviceId;
/// The name the user gave the device, shown in the server's sessions.
@override final  String? deviceName;
@override final  String? manufacturer;
@override final  String? model;
/// OS version: Android API level, iOS version.
@override final  String? sdkVersion;
/// Mime types the player can decode; the server may transcode the rest.
 final  List<String> _supportedMimeTypes;
/// Mime types the player can decode; the server may transcode the rest.
@override@JsonKey() List<String> get supportedMimeTypes {
  if (_supportedMimeTypes is EqualUnmodifiableListView) return _supportedMimeTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportedMimeTypes);
}


/// Create a copy of PlaybackClient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackClientCopyWith<_PlaybackClient> get copyWith => __$PlaybackClientCopyWithImpl<_PlaybackClient>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackClientToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackClient&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.clientVersion, clientVersion) || other.clientVersion == clientVersion)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.model, model) || other.model == model)&&(identical(other.sdkVersion, sdkVersion) || other.sdkVersion == sdkVersion)&&const DeepCollectionEquality().equals(other.supportedMimeTypes, _supportedMimeTypes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientName,clientVersion,deviceId,deviceName,manufacturer,model,sdkVersion,const DeepCollectionEquality().hash(_supportedMimeTypes));
}

@override
String toString() {
    return 'PlaybackClient(clientName: $clientName, clientVersion: $clientVersion, deviceId: $deviceId, deviceName: $deviceName, manufacturer: $manufacturer, model: $model, sdkVersion: $sdkVersion, supportedMimeTypes: $supportedMimeTypes)';
}


}

/// @nodoc
abstract mixin class _$PlaybackClientCopyWith<$Res> implements $PlaybackClientCopyWith<$Res> {
  factory _$PlaybackClientCopyWith(_PlaybackClient value, $Res Function(_PlaybackClient) _then) = __$PlaybackClientCopyWithImpl;
@override @useResult
$Res call({
 String clientName, String clientVersion, String deviceId, String? deviceName, String? manufacturer, String? model, String? sdkVersion, List<String> supportedMimeTypes
});




}
/// @nodoc
class __$PlaybackClientCopyWithImpl<$Res>
    implements _$PlaybackClientCopyWith<$Res> {
  __$PlaybackClientCopyWithImpl(this._self, this._then);

  final _PlaybackClient _self;
  final $Res Function(_PlaybackClient) _then;

/// Create a copy of PlaybackClient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientName = null,Object? clientVersion = null,Object? deviceId = null,Object? deviceName = freezed,Object? manufacturer = freezed,Object? model = freezed,Object? sdkVersion = freezed,Object? supportedMimeTypes = null,}) {
  return _then(_PlaybackClient(
clientName: null == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String,clientVersion: null == clientVersion ? _self.clientVersion : clientVersion // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,sdkVersion: freezed == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String?,supportedMimeTypes: null == supportedMimeTypes ? _self._supportedMimeTypes : supportedMimeTypes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PlayableTrack {

 int get index; Uri get uri; Map<String, String> get headers; Duration get startOffset; Duration get duration; String? get mimeType;
/// Create a copy of PlayableTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayableTrackCopyWith<PlayableTrack> get copyWith => _$PlayableTrackCopyWithImpl<PlayableTrack>(this as PlayableTrack, _$identity);

  /// Serializes this PlayableTrack to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayableTrack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayableTrack&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.uri, _this.uri) || other.uri == _this.uri)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&(identical(other.startOffset, _this.startOffset) || other.startOffset == _this.startOffset)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayableTrack;
  return Object.hash(runtimeType,_this.index,_this.uri,const DeepCollectionEquality().hash(_this.headers),_this.startOffset,_this.duration,_this.mimeType);
}

@override
String toString() {
  final _this = this as PlayableTrack;
  return 'PlayableTrack(index: ${_this.index}, uri: ${_this.uri}, headers: ${_this.headers}, startOffset: ${_this.startOffset}, duration: ${_this.duration}, mimeType: ${_this.mimeType})';
}


}

/// @nodoc
abstract mixin class $PlayableTrackCopyWith<$Res>  {
  factory $PlayableTrackCopyWith(PlayableTrack value, $Res Function(PlayableTrack) _then) = _$PlayableTrackCopyWithImpl;
@useResult
$Res call({
 int index, Uri uri, Map<String, String> headers, Duration startOffset, Duration duration, String? mimeType
});




}
/// @nodoc
class _$PlayableTrackCopyWithImpl<$Res>
    implements $PlayableTrackCopyWith<$Res> {
  _$PlayableTrackCopyWithImpl(this._self, this._then);

  final PlayableTrack _self;
  final $Res Function(PlayableTrack) _then;

/// Create a copy of PlayableTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? uri = null,Object? headers = null,Object? startOffset = null,Object? duration = null,Object? mimeType = freezed,}) {
  return _then(PlayableTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayableTrack].
extension PlayableTrackPatterns on PlayableTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayableTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayableTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayableTrack value)  $default,){
final _that = this;
switch (_that) {
case _PlayableTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayableTrack value)?  $default,){
final _that = this;
switch (_that) {
case _PlayableTrack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  Uri uri,  Map<String, String> headers,  Duration startOffset,  Duration duration,  String? mimeType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayableTrack() when $default != null:
return $default(_that.index,_that.uri,_that.headers,_that.startOffset,_that.duration,_that.mimeType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  Uri uri,  Map<String, String> headers,  Duration startOffset,  Duration duration,  String? mimeType)  $default,) {final _that = this;
switch (_that) {
case _PlayableTrack():
return $default(_that.index,_that.uri,_that.headers,_that.startOffset,_that.duration,_that.mimeType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  Uri uri,  Map<String, String> headers,  Duration startOffset,  Duration duration,  String? mimeType)?  $default,) {final _that = this;
switch (_that) {
case _PlayableTrack() when $default != null:
return $default(_that.index,_that.uri,_that.headers,_that.startOffset,_that.duration,_that.mimeType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayableTrack implements PlayableTrack {
  const _PlayableTrack({required this.index, required this.uri,  Map<String, String> headers = const {}, required this.startOffset, required this.duration, this.mimeType}): _headers = headers;
  factory _PlayableTrack.fromJson(Map<String, dynamic> json) => _$PlayableTrackFromJson(json);

@override final  int index;
@override final  Uri uri;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

@override final  Duration startOffset;
@override final  Duration duration;
@override final  String? mimeType;

/// Create a copy of PlayableTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayableTrackCopyWith<_PlayableTrack> get copyWith => __$PlayableTrackCopyWithImpl<_PlayableTrack>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayableTrackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayableTrack&&(identical(other.index, index) || other.index == index)&&(identical(other.uri, uri) || other.uri == uri)&&const DeepCollectionEquality().equals(other.headers, _headers)&&(identical(other.startOffset, startOffset) || other.startOffset == startOffset)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,uri,const DeepCollectionEquality().hash(_headers),startOffset,duration,mimeType);
}

@override
String toString() {
    return 'PlayableTrack(index: $index, uri: $uri, headers: $headers, startOffset: $startOffset, duration: $duration, mimeType: $mimeType)';
}


}

/// @nodoc
abstract mixin class _$PlayableTrackCopyWith<$Res> implements $PlayableTrackCopyWith<$Res> {
  factory _$PlayableTrackCopyWith(_PlayableTrack value, $Res Function(_PlayableTrack) _then) = __$PlayableTrackCopyWithImpl;
@override @useResult
$Res call({
 int index, Uri uri, Map<String, String> headers, Duration startOffset, Duration duration, String? mimeType
});




}
/// @nodoc
class __$PlayableTrackCopyWithImpl<$Res>
    implements _$PlayableTrackCopyWith<$Res> {
  __$PlayableTrackCopyWithImpl(this._self, this._then);

  final _PlayableTrack _self;
  final $Res Function(_PlayableTrack) _then;

/// Create a copy of PlayableTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? uri = null,Object? headers = null,Object? startOffset = null,Object? duration = null,Object? mimeType = freezed,}) {
  return _then(_PlayableTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlaybackSession {

 SessionId get id; ItemId get itemId; EpisodeId? get episodeId; List<PlayableTrack> get tracks; List<Chapter> get chapters; Duration get startPosition; PlayMethod get playMethod;
/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackSessionCopyWith<PlaybackSession> get copyWith => _$PlaybackSessionCopyWithImpl<PlaybackSession>(this as PlaybackSession, _$identity);

  /// Serializes this PlaybackSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaybackSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&const DeepCollectionEquality().equals(other.tracks, _this.tracks)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.startPosition, _this.startPosition) || other.startPosition == _this.startPosition)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackSession;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.episodeId,const DeepCollectionEquality().hash(_this.tracks),const DeepCollectionEquality().hash(_this.chapters),_this.startPosition,_this.playMethod);
}

@override
String toString() {
  final _this = this as PlaybackSession;
  return 'PlaybackSession(id: ${_this.id}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, tracks: ${_this.tracks}, chapters: ${_this.chapters}, startPosition: ${_this.startPosition}, playMethod: ${_this.playMethod})';
}


}

/// @nodoc
abstract mixin class $PlaybackSessionCopyWith<$Res>  {
  factory $PlaybackSessionCopyWith(PlaybackSession value, $Res Function(PlaybackSession) _then) = _$PlaybackSessionCopyWithImpl;
@useResult
$Res call({
 SessionId id, ItemId itemId, EpisodeId? episodeId, List<PlayableTrack> tracks, List<Chapter> chapters, Duration startPosition, PlayMethod playMethod
});




}
/// @nodoc
class _$PlaybackSessionCopyWithImpl<$Res>
    implements $PlaybackSessionCopyWith<$Res> {
  _$PlaybackSessionCopyWithImpl(this._self, this._then);

  final PlaybackSession _self;
  final $Res Function(PlaybackSession) _then;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? tracks = null,Object? chapters = null,Object? startPosition = null,Object? playMethod = null,}) {
  return _then(PlaybackSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SessionId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<PlayableTrack>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<Chapter>,startPosition: null == startPosition ? _self.startPosition : startPosition // ignore: cast_nullable_to_non_nullable
as Duration,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaybackSession].
extension PlaybackSessionPatterns on PlaybackSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackSession value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackSession value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  List<PlayableTrack> tracks,  List<Chapter> chapters,  Duration startPosition,  PlayMethod playMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackSession() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.tracks,_that.chapters,_that.startPosition,_that.playMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  List<PlayableTrack> tracks,  List<Chapter> chapters,  Duration startPosition,  PlayMethod playMethod)  $default,) {final _that = this;
switch (_that) {
case _PlaybackSession():
return $default(_that.id,_that.itemId,_that.episodeId,_that.tracks,_that.chapters,_that.startPosition,_that.playMethod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  List<PlayableTrack> tracks,  List<Chapter> chapters,  Duration startPosition,  PlayMethod playMethod)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackSession() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.tracks,_that.chapters,_that.startPosition,_that.playMethod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackSession implements PlaybackSession {
  const _PlaybackSession({required this.id, required this.itemId, this.episodeId, required  List<PlayableTrack> tracks,  List<Chapter> chapters = const [], required this.startPosition, required this.playMethod}): _tracks = tracks,_chapters = chapters;
  factory _PlaybackSession.fromJson(Map<String, dynamic> json) => _$PlaybackSessionFromJson(json);

@override final  SessionId id;
@override final  ItemId itemId;
@override final  EpisodeId? episodeId;
 final  List<PlayableTrack> _tracks;
@override List<PlayableTrack> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  List<Chapter> _chapters;
@override@JsonKey() List<Chapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override final  Duration startPosition;
@override final  PlayMethod playMethod;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackSessionCopyWith<_PlaybackSession> get copyWith => __$PlaybackSessionCopyWithImpl<_PlaybackSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackSession&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.startPosition, startPosition) || other.startPosition == startPosition)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,episodeId,const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_chapters),startPosition,playMethod);
}

@override
String toString() {
    return 'PlaybackSession(id: $id, itemId: $itemId, episodeId: $episodeId, tracks: $tracks, chapters: $chapters, startPosition: $startPosition, playMethod: $playMethod)';
}


}

/// @nodoc
abstract mixin class _$PlaybackSessionCopyWith<$Res> implements $PlaybackSessionCopyWith<$Res> {
  factory _$PlaybackSessionCopyWith(_PlaybackSession value, $Res Function(_PlaybackSession) _then) = __$PlaybackSessionCopyWithImpl;
@override @useResult
$Res call({
 SessionId id, ItemId itemId, EpisodeId? episodeId, List<PlayableTrack> tracks, List<Chapter> chapters, Duration startPosition, PlayMethod playMethod
});




}
/// @nodoc
class __$PlaybackSessionCopyWithImpl<$Res>
    implements _$PlaybackSessionCopyWith<$Res> {
  __$PlaybackSessionCopyWithImpl(this._self, this._then);

  final _PlaybackSession _self;
  final $Res Function(_PlaybackSession) _then;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? tracks = null,Object? chapters = null,Object? startPosition = null,Object? playMethod = null,}) {
  return _then(_PlaybackSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SessionId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<PlayableTrack>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<Chapter>,startPosition: null == startPosition ? _self.startPosition : startPosition // ignore: cast_nullable_to_non_nullable
as Duration,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,
  ));
}


}


/// @nodoc
mixin _$DownloadFile {

 Uri get uri; Map<String, String> get headers; String get relativePath; int? get size;
/// Create a copy of DownloadFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadFileCopyWith<DownloadFile> get copyWith => _$DownloadFileCopyWithImpl<DownloadFile>(this as DownloadFile, _$identity);

  /// Serializes this DownloadFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadFile&&(identical(other.uri, _this.uri) || other.uri == _this.uri)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&(identical(other.relativePath, _this.relativePath) || other.relativePath == _this.relativePath)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadFile;
  return Object.hash(runtimeType,_this.uri,const DeepCollectionEquality().hash(_this.headers),_this.relativePath,_this.size);
}

@override
String toString() {
  final _this = this as DownloadFile;
  return 'DownloadFile(uri: ${_this.uri}, headers: ${_this.headers}, relativePath: ${_this.relativePath}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $DownloadFileCopyWith<$Res>  {
  factory $DownloadFileCopyWith(DownloadFile value, $Res Function(DownloadFile) _then) = _$DownloadFileCopyWithImpl;
@useResult
$Res call({
 Uri uri, Map<String, String> headers, String relativePath, int? size
});




}
/// @nodoc
class _$DownloadFileCopyWithImpl<$Res>
    implements $DownloadFileCopyWith<$Res> {
  _$DownloadFileCopyWithImpl(this._self, this._then);

  final DownloadFile _self;
  final $Res Function(DownloadFile) _then;

/// Create a copy of DownloadFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uri = null,Object? headers = null,Object? relativePath = null,Object? size = freezed,}) {
  return _then(DownloadFile(
uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadFile].
extension DownloadFilePatterns on DownloadFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadFile value)  $default,){
final _that = this;
switch (_that) {
case _DownloadFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadFile value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uri uri,  Map<String, String> headers,  String relativePath,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadFile() when $default != null:
return $default(_that.uri,_that.headers,_that.relativePath,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uri uri,  Map<String, String> headers,  String relativePath,  int? size)  $default,) {final _that = this;
switch (_that) {
case _DownloadFile():
return $default(_that.uri,_that.headers,_that.relativePath,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uri uri,  Map<String, String> headers,  String relativePath,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _DownloadFile() when $default != null:
return $default(_that.uri,_that.headers,_that.relativePath,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadFile implements DownloadFile {
  const _DownloadFile({required this.uri,  Map<String, String> headers = const {}, required this.relativePath, this.size}): _headers = headers;
  factory _DownloadFile.fromJson(Map<String, dynamic> json) => _$DownloadFileFromJson(json);

@override final  Uri uri;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

@override final  String relativePath;
@override final  int? size;

/// Create a copy of DownloadFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadFileCopyWith<_DownloadFile> get copyWith => __$DownloadFileCopyWithImpl<_DownloadFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadFile&&(identical(other.uri, uri) || other.uri == uri)&&const DeepCollectionEquality().equals(other.headers, _headers)&&(identical(other.relativePath, relativePath) || other.relativePath == relativePath)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uri,const DeepCollectionEquality().hash(_headers),relativePath,size);
}

@override
String toString() {
    return 'DownloadFile(uri: $uri, headers: $headers, relativePath: $relativePath, size: $size)';
}


}

/// @nodoc
abstract mixin class _$DownloadFileCopyWith<$Res> implements $DownloadFileCopyWith<$Res> {
  factory _$DownloadFileCopyWith(_DownloadFile value, $Res Function(_DownloadFile) _then) = __$DownloadFileCopyWithImpl;
@override @useResult
$Res call({
 Uri uri, Map<String, String> headers, String relativePath, int? size
});




}
/// @nodoc
class __$DownloadFileCopyWithImpl<$Res>
    implements _$DownloadFileCopyWith<$Res> {
  __$DownloadFileCopyWithImpl(this._self, this._then);

  final _DownloadFile _self;
  final $Res Function(_DownloadFile) _then;

/// Create a copy of DownloadFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uri = null,Object? headers = null,Object? relativePath = null,Object? size = freezed,}) {
  return _then(_DownloadFile(
uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ListeningSession {

 SessionId get id; ItemId get itemId; EpisodeId? get episodeId; String get displayTitle; String? get displayAuthor; Duration get duration; Duration get startPosition; Duration get currentPosition; Duration get timeListening; DateTime get startedAt; DateTime get updatedAt; PlayMethod? get playMethod; String? get deviceName;
/// Create a copy of ListeningSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningSessionCopyWith<ListeningSession> get copyWith => _$ListeningSessionCopyWithImpl<ListeningSession>(this as ListeningSession, _$identity);

  /// Serializes this ListeningSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.displayTitle, _this.displayTitle) || other.displayTitle == _this.displayTitle)&&(identical(other.displayAuthor, _this.displayAuthor) || other.displayAuthor == _this.displayAuthor)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.startPosition, _this.startPosition) || other.startPosition == _this.startPosition)&&(identical(other.currentPosition, _this.currentPosition) || other.currentPosition == _this.currentPosition)&&(identical(other.timeListening, _this.timeListening) || other.timeListening == _this.timeListening)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningSession;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.episodeId,_this.displayTitle,_this.displayAuthor,_this.duration,_this.startPosition,_this.currentPosition,_this.timeListening,_this.startedAt,_this.updatedAt,_this.playMethod,_this.deviceName);
}

@override
String toString() {
  final _this = this as ListeningSession;
  return 'ListeningSession(id: ${_this.id}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, displayTitle: ${_this.displayTitle}, displayAuthor: ${_this.displayAuthor}, duration: ${_this.duration}, startPosition: ${_this.startPosition}, currentPosition: ${_this.currentPosition}, timeListening: ${_this.timeListening}, startedAt: ${_this.startedAt}, updatedAt: ${_this.updatedAt}, playMethod: ${_this.playMethod}, deviceName: ${_this.deviceName})';
}


}

/// @nodoc
abstract mixin class $ListeningSessionCopyWith<$Res>  {
  factory $ListeningSessionCopyWith(ListeningSession value, $Res Function(ListeningSession) _then) = _$ListeningSessionCopyWithImpl;
@useResult
$Res call({
 SessionId id, ItemId itemId, EpisodeId? episodeId, String displayTitle, String? displayAuthor, Duration duration, Duration startPosition, Duration currentPosition, Duration timeListening, DateTime startedAt, DateTime updatedAt, PlayMethod? playMethod, String? deviceName
});




}
/// @nodoc
class _$ListeningSessionCopyWithImpl<$Res>
    implements $ListeningSessionCopyWith<$Res> {
  _$ListeningSessionCopyWithImpl(this._self, this._then);

  final ListeningSession _self;
  final $Res Function(ListeningSession) _then;

/// Create a copy of ListeningSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? displayTitle = null,Object? displayAuthor = freezed,Object? duration = null,Object? startPosition = null,Object? currentPosition = null,Object? timeListening = null,Object? startedAt = null,Object? updatedAt = null,Object? playMethod = freezed,Object? deviceName = freezed,}) {
  return _then(ListeningSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SessionId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,displayTitle: null == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String,displayAuthor: freezed == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,startPosition: null == startPosition ? _self.startPosition : startPosition // ignore: cast_nullable_to_non_nullable
as Duration,currentPosition: null == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as Duration,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningSession].
extension ListeningSessionPatterns on ListeningSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningSession value)  $default,){
final _that = this;
switch (_that) {
case _ListeningSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningSession value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  String displayTitle,  String? displayAuthor,  Duration duration,  Duration startPosition,  Duration currentPosition,  Duration timeListening,  DateTime startedAt,  DateTime updatedAt,  PlayMethod? playMethod,  String? deviceName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningSession() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.displayTitle,_that.displayAuthor,_that.duration,_that.startPosition,_that.currentPosition,_that.timeListening,_that.startedAt,_that.updatedAt,_that.playMethod,_that.deviceName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  String displayTitle,  String? displayAuthor,  Duration duration,  Duration startPosition,  Duration currentPosition,  Duration timeListening,  DateTime startedAt,  DateTime updatedAt,  PlayMethod? playMethod,  String? deviceName)  $default,) {final _that = this;
switch (_that) {
case _ListeningSession():
return $default(_that.id,_that.itemId,_that.episodeId,_that.displayTitle,_that.displayAuthor,_that.duration,_that.startPosition,_that.currentPosition,_that.timeListening,_that.startedAt,_that.updatedAt,_that.playMethod,_that.deviceName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionId id,  ItemId itemId,  EpisodeId? episodeId,  String displayTitle,  String? displayAuthor,  Duration duration,  Duration startPosition,  Duration currentPosition,  Duration timeListening,  DateTime startedAt,  DateTime updatedAt,  PlayMethod? playMethod,  String? deviceName)?  $default,) {final _that = this;
switch (_that) {
case _ListeningSession() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.displayTitle,_that.displayAuthor,_that.duration,_that.startPosition,_that.currentPosition,_that.timeListening,_that.startedAt,_that.updatedAt,_that.playMethod,_that.deviceName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningSession implements ListeningSession {
  const _ListeningSession({required this.id, required this.itemId, this.episodeId, required this.displayTitle, this.displayAuthor, required this.duration, required this.startPosition, required this.currentPosition, required this.timeListening, required this.startedAt, required this.updatedAt, this.playMethod, this.deviceName});
  factory _ListeningSession.fromJson(Map<String, dynamic> json) => _$ListeningSessionFromJson(json);

@override final  SessionId id;
@override final  ItemId itemId;
@override final  EpisodeId? episodeId;
@override final  String displayTitle;
@override final  String? displayAuthor;
@override final  Duration duration;
@override final  Duration startPosition;
@override final  Duration currentPosition;
@override final  Duration timeListening;
@override final  DateTime startedAt;
@override final  DateTime updatedAt;
@override final  PlayMethod? playMethod;
@override final  String? deviceName;

/// Create a copy of ListeningSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningSessionCopyWith<_ListeningSession> get copyWith => __$ListeningSessionCopyWithImpl<_ListeningSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningSession&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.displayTitle, displayTitle) || other.displayTitle == displayTitle)&&(identical(other.displayAuthor, displayAuthor) || other.displayAuthor == displayAuthor)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.startPosition, startPosition) || other.startPosition == startPosition)&&(identical(other.currentPosition, currentPosition) || other.currentPosition == currentPosition)&&(identical(other.timeListening, timeListening) || other.timeListening == timeListening)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,episodeId,displayTitle,displayAuthor,duration,startPosition,currentPosition,timeListening,startedAt,updatedAt,playMethod,deviceName);
}

@override
String toString() {
    return 'ListeningSession(id: $id, itemId: $itemId, episodeId: $episodeId, displayTitle: $displayTitle, displayAuthor: $displayAuthor, duration: $duration, startPosition: $startPosition, currentPosition: $currentPosition, timeListening: $timeListening, startedAt: $startedAt, updatedAt: $updatedAt, playMethod: $playMethod, deviceName: $deviceName)';
}


}

/// @nodoc
abstract mixin class _$ListeningSessionCopyWith<$Res> implements $ListeningSessionCopyWith<$Res> {
  factory _$ListeningSessionCopyWith(_ListeningSession value, $Res Function(_ListeningSession) _then) = __$ListeningSessionCopyWithImpl;
@override @useResult
$Res call({
 SessionId id, ItemId itemId, EpisodeId? episodeId, String displayTitle, String? displayAuthor, Duration duration, Duration startPosition, Duration currentPosition, Duration timeListening, DateTime startedAt, DateTime updatedAt, PlayMethod? playMethod, String? deviceName
});




}
/// @nodoc
class __$ListeningSessionCopyWithImpl<$Res>
    implements _$ListeningSessionCopyWith<$Res> {
  __$ListeningSessionCopyWithImpl(this._self, this._then);

  final _ListeningSession _self;
  final $Res Function(_ListeningSession) _then;

/// Create a copy of ListeningSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? displayTitle = null,Object? displayAuthor = freezed,Object? duration = null,Object? startPosition = null,Object? currentPosition = null,Object? timeListening = null,Object? startedAt = null,Object? updatedAt = null,Object? playMethod = freezed,Object? deviceName = freezed,}) {
  return _then(_ListeningSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SessionId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,displayTitle: null == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String,displayAuthor: freezed == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,startPosition: null == startPosition ? _self.startPosition : startPosition // ignore: cast_nullable_to_non_nullable
as Duration,currentPosition: null == currentPosition ? _self.currentPosition : currentPosition // ignore: cast_nullable_to_non_nullable
as Duration,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemListening {

 ItemId get itemId; String get title; Duration get timeListening;
/// Create a copy of ItemListening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemListeningCopyWith<ItemListening> get copyWith => _$ItemListeningCopyWithImpl<ItemListening>(this as ItemListening, _$identity);

  /// Serializes this ItemListening to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemListening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemListening&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.timeListening, _this.timeListening) || other.timeListening == _this.timeListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemListening;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.timeListening);
}

@override
String toString() {
  final _this = this as ItemListening;
  return 'ItemListening(itemId: ${_this.itemId}, title: ${_this.title}, timeListening: ${_this.timeListening})';
}


}

/// @nodoc
abstract mixin class $ItemListeningCopyWith<$Res>  {
  factory $ItemListeningCopyWith(ItemListening value, $Res Function(ItemListening) _then) = _$ItemListeningCopyWithImpl;
@useResult
$Res call({
 ItemId itemId, String title, Duration timeListening
});




}
/// @nodoc
class _$ItemListeningCopyWithImpl<$Res>
    implements $ItemListeningCopyWith<$Res> {
  _$ItemListeningCopyWithImpl(this._self, this._then);

  final ItemListening _self;
  final $Res Function(ItemListening) _then;

/// Create a copy of ItemListening
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? title = null,Object? timeListening = null,}) {
  return _then(ItemListening(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemListening].
extension ItemListeningPatterns on ItemListening {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemListening value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemListening() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemListening value)  $default,){
final _that = this;
switch (_that) {
case _ItemListening():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemListening value)?  $default,){
final _that = this;
switch (_that) {
case _ItemListening() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemId itemId,  String title,  Duration timeListening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemListening() when $default != null:
return $default(_that.itemId,_that.title,_that.timeListening);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemId itemId,  String title,  Duration timeListening)  $default,) {final _that = this;
switch (_that) {
case _ItemListening():
return $default(_that.itemId,_that.title,_that.timeListening);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemId itemId,  String title,  Duration timeListening)?  $default,) {final _that = this;
switch (_that) {
case _ItemListening() when $default != null:
return $default(_that.itemId,_that.title,_that.timeListening);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemListening implements ItemListening {
  const _ItemListening({required this.itemId, required this.title, required this.timeListening});
  factory _ItemListening.fromJson(Map<String, dynamic> json) => _$ItemListeningFromJson(json);

@override final  ItemId itemId;
@override final  String title;
@override final  Duration timeListening;

/// Create a copy of ItemListening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemListeningCopyWith<_ItemListening> get copyWith => __$ItemListeningCopyWithImpl<_ItemListening>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemListeningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemListening&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.timeListening, timeListening) || other.timeListening == timeListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,timeListening);
}

@override
String toString() {
    return 'ItemListening(itemId: $itemId, title: $title, timeListening: $timeListening)';
}


}

/// @nodoc
abstract mixin class _$ItemListeningCopyWith<$Res> implements $ItemListeningCopyWith<$Res> {
  factory _$ItemListeningCopyWith(_ItemListening value, $Res Function(_ItemListening) _then) = __$ItemListeningCopyWithImpl;
@override @useResult
$Res call({
 ItemId itemId, String title, Duration timeListening
});




}
/// @nodoc
class __$ItemListeningCopyWithImpl<$Res>
    implements _$ItemListeningCopyWith<$Res> {
  __$ItemListeningCopyWithImpl(this._self, this._then);

  final _ItemListening _self;
  final $Res Function(_ItemListening) _then;

/// Create a copy of ItemListening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? title = null,Object? timeListening = null,}) {
  return _then(_ItemListening(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}


/// @nodoc
mixin _$ListeningStats {

 Duration get totalTime;/// Keyed by local date, `yyyy-MM-dd`.
 Map<String, Duration> get days;/// Keyed by weekday, 1 = Monday as in [DateTime.weekday].
 Map<int, Duration> get dayOfWeek; List<ItemListening> get items; List<ListeningSession> get recentSessions;
/// Create a copy of ListeningStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningStatsCopyWith<ListeningStats> get copyWith => _$ListeningStatsCopyWithImpl<ListeningStats>(this as ListeningStats, _$identity);

  /// Serializes this ListeningStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningStats&&(identical(other.totalTime, _this.totalTime) || other.totalTime == _this.totalTime)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _this.dayOfWeek)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.recentSessions, _this.recentSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningStats;
  return Object.hash(runtimeType,_this.totalTime,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.dayOfWeek),const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.recentSessions));
}

@override
String toString() {
  final _this = this as ListeningStats;
  return 'ListeningStats(totalTime: ${_this.totalTime}, days: ${_this.days}, dayOfWeek: ${_this.dayOfWeek}, items: ${_this.items}, recentSessions: ${_this.recentSessions})';
}


}

/// @nodoc
abstract mixin class $ListeningStatsCopyWith<$Res>  {
  factory $ListeningStatsCopyWith(ListeningStats value, $Res Function(ListeningStats) _then) = _$ListeningStatsCopyWithImpl;
@useResult
$Res call({
 Duration totalTime, Map<String, Duration> days, Map<int, Duration> dayOfWeek, List<ItemListening> items, List<ListeningSession> recentSessions
});




}
/// @nodoc
class _$ListeningStatsCopyWithImpl<$Res>
    implements $ListeningStatsCopyWith<$Res> {
  _$ListeningStatsCopyWithImpl(this._self, this._then);

  final ListeningStats _self;
  final $Res Function(ListeningStats) _then;

/// Create a copy of ListeningStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTime = null,Object? days = null,Object? dayOfWeek = null,Object? items = null,Object? recentSessions = null,}) {
  return _then(ListeningStats(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<String, Duration>,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<int, Duration>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemListening>,recentSessions: null == recentSessions ? _self.recentSessions : recentSessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningStats].
extension ListeningStatsPatterns on ListeningStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningStats value)  $default,){
final _that = this;
switch (_that) {
case _ListeningStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningStats value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration totalTime,  Map<String, Duration> days,  Map<int, Duration> dayOfWeek,  List<ItemListening> items,  List<ListeningSession> recentSessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningStats() when $default != null:
return $default(_that.totalTime,_that.days,_that.dayOfWeek,_that.items,_that.recentSessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration totalTime,  Map<String, Duration> days,  Map<int, Duration> dayOfWeek,  List<ItemListening> items,  List<ListeningSession> recentSessions)  $default,) {final _that = this;
switch (_that) {
case _ListeningStats():
return $default(_that.totalTime,_that.days,_that.dayOfWeek,_that.items,_that.recentSessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration totalTime,  Map<String, Duration> days,  Map<int, Duration> dayOfWeek,  List<ItemListening> items,  List<ListeningSession> recentSessions)?  $default,) {final _that = this;
switch (_that) {
case _ListeningStats() when $default != null:
return $default(_that.totalTime,_that.days,_that.dayOfWeek,_that.items,_that.recentSessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningStats implements ListeningStats {
  const _ListeningStats({required this.totalTime,  Map<String, Duration> days = const {},  Map<int, Duration> dayOfWeek = const {},  List<ItemListening> items = const [],  List<ListeningSession> recentSessions = const []}): _days = days,_dayOfWeek = dayOfWeek,_items = items,_recentSessions = recentSessions;
  factory _ListeningStats.fromJson(Map<String, dynamic> json) => _$ListeningStatsFromJson(json);

@override final  Duration totalTime;
/// Keyed by local date, `yyyy-MM-dd`.
 final  Map<String, Duration> _days;
/// Keyed by local date, `yyyy-MM-dd`.
@override@JsonKey() Map<String, Duration> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}

/// Keyed by weekday, 1 = Monday as in [DateTime.weekday].
 final  Map<int, Duration> _dayOfWeek;
/// Keyed by weekday, 1 = Monday as in [DateTime.weekday].
@override@JsonKey() Map<int, Duration> get dayOfWeek {
  if (_dayOfWeek is EqualUnmodifiableMapView) return _dayOfWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dayOfWeek);
}

 final  List<ItemListening> _items;
@override@JsonKey() List<ItemListening> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<ListeningSession> _recentSessions;
@override@JsonKey() List<ListeningSession> get recentSessions {
  if (_recentSessions is EqualUnmodifiableListView) return _recentSessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSessions);
}


/// Create a copy of ListeningStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningStatsCopyWith<_ListeningStats> get copyWith => __$ListeningStatsCopyWithImpl<_ListeningStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningStats&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _dayOfWeek)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.recentSessions, _recentSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalTime,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_dayOfWeek),const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_recentSessions));
}

@override
String toString() {
    return 'ListeningStats(totalTime: $totalTime, days: $days, dayOfWeek: $dayOfWeek, items: $items, recentSessions: $recentSessions)';
}


}

/// @nodoc
abstract mixin class _$ListeningStatsCopyWith<$Res> implements $ListeningStatsCopyWith<$Res> {
  factory _$ListeningStatsCopyWith(_ListeningStats value, $Res Function(_ListeningStats) _then) = __$ListeningStatsCopyWithImpl;
@override @useResult
$Res call({
 Duration totalTime, Map<String, Duration> days, Map<int, Duration> dayOfWeek, List<ItemListening> items, List<ListeningSession> recentSessions
});




}
/// @nodoc
class __$ListeningStatsCopyWithImpl<$Res>
    implements _$ListeningStatsCopyWith<$Res> {
  __$ListeningStatsCopyWithImpl(this._self, this._then);

  final _ListeningStats _self;
  final $Res Function(_ListeningStats) _then;

/// Create a copy of ListeningStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTime = null,Object? days = null,Object? dayOfWeek = null,Object? items = null,Object? recentSessions = null,}) {
  return _then(_ListeningStats(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<String, Duration>,dayOfWeek: null == dayOfWeek ? _self._dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<int, Duration>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemListening>,recentSessions: null == recentSessions ? _self._recentSessions : recentSessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,
  ));
}


}

// dart format on
