// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../playback_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
PlaybackSession _$PlaybackSessionFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'default':
          return _PlaybackSessionDefault.fromJson(
            json
          );
                case 'expanded':
          return PlaybackSessionExpanded.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'PlaybackSession',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$PlaybackSession {

 String get id; String get userId; String get libraryId; String get libraryItemId; String? get episodeId; MediaType get mediaType; MediaMetadata get mediaMetadata; List<BookChapter> get chapters; String get displayTitle; String get displayAuthor; String? get coverPath; Duration get duration; PlayMethod get playMethod; String get mediaPlayer; DeviceInfo get deviceInfo; String get date; String get dayOfWeek; Duration get timeListening; Duration get startTime; Duration get currentTime; DateTime get startedAt; DateTime get updatedAt;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.mediaMetadata, _this.mediaMetadata) || other.mediaMetadata == _this.mediaMetadata)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.displayTitle, _this.displayTitle) || other.displayTitle == _this.displayTitle)&&(identical(other.displayAuthor, _this.displayAuthor) || other.displayAuthor == _this.displayAuthor)&&(identical(other.coverPath, _this.coverPath) || other.coverPath == _this.coverPath)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod)&&(identical(other.mediaPlayer, _this.mediaPlayer) || other.mediaPlayer == _this.mediaPlayer)&&(identical(other.deviceInfo, _this.deviceInfo) || other.deviceInfo == _this.deviceInfo)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dayOfWeek, _this.dayOfWeek) || other.dayOfWeek == _this.dayOfWeek)&&(identical(other.timeListening, _this.timeListening) || other.timeListening == _this.timeListening)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.currentTime, _this.currentTime) || other.currentTime == _this.currentTime)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackSession;
  return Object.hashAll([runtimeType,_this.id,_this.userId,_this.libraryId,_this.libraryItemId,_this.episodeId,_this.mediaType,_this.mediaMetadata,const DeepCollectionEquality().hash(_this.chapters),_this.displayTitle,_this.displayAuthor,_this.coverPath,_this.duration,_this.playMethod,_this.mediaPlayer,_this.deviceInfo,_this.date,_this.dayOfWeek,_this.timeListening,_this.startTime,_this.currentTime,_this.startedAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as PlaybackSession;
  return 'PlaybackSession(id: ${_this.id}, userId: ${_this.userId}, libraryId: ${_this.libraryId}, libraryItemId: ${_this.libraryItemId}, episodeId: ${_this.episodeId}, mediaType: ${_this.mediaType}, mediaMetadata: ${_this.mediaMetadata}, chapters: ${_this.chapters}, displayTitle: ${_this.displayTitle}, displayAuthor: ${_this.displayAuthor}, coverPath: ${_this.coverPath}, duration: ${_this.duration}, playMethod: ${_this.playMethod}, mediaPlayer: ${_this.mediaPlayer}, deviceInfo: ${_this.deviceInfo}, date: ${_this.date}, dayOfWeek: ${_this.dayOfWeek}, timeListening: ${_this.timeListening}, startTime: ${_this.startTime}, currentTime: ${_this.currentTime}, startedAt: ${_this.startedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PlaybackSessionCopyWith<$Res>  {
  factory $PlaybackSessionCopyWith(PlaybackSession value, $Res Function(PlaybackSession) _then) = _$PlaybackSessionCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String libraryId, String libraryItemId, String? episodeId, MediaType mediaType, MediaMetadata mediaMetadata, List<BookChapter> chapters, String displayTitle, String displayAuthor, String? coverPath, Duration duration, PlayMethod playMethod, String mediaPlayer, DeviceInfo deviceInfo, String date, String dayOfWeek, Duration timeListening, Duration startTime, Duration currentTime, DateTime startedAt, DateTime updatedAt
});


$MediaMetadataCopyWith<$Res> get mediaMetadata;$DeviceInfoCopyWith<$Res> get deviceInfo;

}
/// @nodoc
class _$PlaybackSessionCopyWithImpl<$Res>
    implements $PlaybackSessionCopyWith<$Res> {
  _$PlaybackSessionCopyWithImpl(this._self, this._then);

  final PlaybackSession _self;
  final $Res Function(PlaybackSession) _then;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? libraryId = null,Object? libraryItemId = null,Object? episodeId = freezed,Object? mediaType = null,Object? mediaMetadata = null,Object? chapters = null,Object? displayTitle = null,Object? displayAuthor = null,Object? coverPath = freezed,Object? duration = null,Object? playMethod = null,Object? mediaPlayer = null,Object? deviceInfo = null,Object? date = null,Object? dayOfWeek = null,Object? timeListening = null,Object? startTime = null,Object? currentTime = null,Object? startedAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,libraryItemId: null == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,mediaMetadata: null == mediaMetadata ? _self.mediaMetadata : mediaMetadata // ignore: cast_nullable_to_non_nullable
as MediaMetadata,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<BookChapter>,displayTitle: null == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String,displayAuthor: null == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,mediaPlayer: null == mediaPlayer ? _self.mediaPlayer : mediaPlayer // ignore: cast_nullable_to_non_nullable
as String,deviceInfo: null == deviceInfo ? _self.deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
as DeviceInfo,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as Duration,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as Duration,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaMetadataCopyWith<$Res> get mediaMetadata {
  
  return $MediaMetadataCopyWith<$Res>(_self.mediaMetadata, (value) {
    return _then(_self.copyWith(mediaMetadata: value));
  });
}/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<$Res> get deviceInfo {
  
  return $DeviceInfoCopyWith<$Res>(_self.deviceInfo, (value) {
    return _then(_self.copyWith(deviceInfo: value));
  });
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackSessionDefault value)?  $default,{TResult Function( PlaybackSessionExpanded value)?  expanded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackSessionDefault() when $default != null:
return $default(_that);case PlaybackSessionExpanded() when expanded != null:
return expanded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackSessionDefault value)  $default,{required TResult Function( PlaybackSessionExpanded value)  expanded,}){
final _that = this;
switch (_that) {
case _PlaybackSessionDefault():
return $default(_that);case PlaybackSessionExpanded():
return expanded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackSessionDefault value)?  $default,{TResult? Function( PlaybackSessionExpanded value)?  expanded,}){
final _that = this;
switch (_that) {
case _PlaybackSessionDefault() when $default != null:
return $default(_that);case PlaybackSessionExpanded() when expanded != null:
return expanded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  SessionUser? user)?  $default,{TResult Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  List<AudioTrack> audioTracks,  LibraryItem libraryItem)?  expanded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackSessionDefault() when $default != null:
return $default(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.user);case PlaybackSessionExpanded() when expanded != null:
return expanded(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.audioTracks,_that.libraryItem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  SessionUser? user)  $default,{required TResult Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  List<AudioTrack> audioTracks,  LibraryItem libraryItem)  expanded,}) {final _that = this;
switch (_that) {
case _PlaybackSessionDefault():
return $default(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.user);case PlaybackSessionExpanded():
return expanded(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.audioTracks,_that.libraryItem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  SessionUser? user)?  $default,{TResult? Function( String id,  String userId,  String libraryId,  String libraryItemId,  String? episodeId,  MediaType mediaType,  MediaMetadata mediaMetadata,  List<BookChapter> chapters,  String displayTitle,  String displayAuthor,  String? coverPath,  Duration duration,  PlayMethod playMethod,  String mediaPlayer,  DeviceInfo deviceInfo,  String date,  String dayOfWeek,  Duration timeListening,  Duration startTime,  Duration currentTime,  DateTime startedAt,  DateTime updatedAt,  List<AudioTrack> audioTracks,  LibraryItem libraryItem)?  expanded,}) {final _that = this;
switch (_that) {
case _PlaybackSessionDefault() when $default != null:
return $default(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.user);case PlaybackSessionExpanded() when expanded != null:
return expanded(_that.id,_that.userId,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.mediaMetadata,_that.chapters,_that.displayTitle,_that.displayAuthor,_that.coverPath,_that.duration,_that.playMethod,_that.mediaPlayer,_that.deviceInfo,_that.date,_that.dayOfWeek,_that.timeListening,_that.startTime,_that.currentTime,_that.startedAt,_that.updatedAt,_that.audioTracks,_that.libraryItem);case _:
  return null;

}
}

}

/// @nodoc

@jsonConverters
class _PlaybackSessionDefault extends PlaybackSession {
  const _PlaybackSessionDefault({required this.id, required this.userId, required this.libraryId, required this.libraryItemId, this.episodeId, required this.mediaType, required this.mediaMetadata, required  List<BookChapter> chapters, required this.displayTitle, required this.displayAuthor, this.coverPath, required this.duration, required this.playMethod, required this.mediaPlayer, required this.deviceInfo, required this.date, required this.dayOfWeek, required this.timeListening, required this.startTime, required this.currentTime, required this.startedAt, required this.updatedAt, this.user,  String? $type}): _chapters = chapters,$type = $type ?? 'default',super._();
  factory _PlaybackSessionDefault.fromJson(Map<String, dynamic> json) => _$PlaybackSessionDefaultFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String libraryId;
@override final  String libraryItemId;
@override final  String? episodeId;
@override final  MediaType mediaType;
@override final  MediaMetadata mediaMetadata;
 final  List<BookChapter> _chapters;
@override List<BookChapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override final  String displayTitle;
@override final  String displayAuthor;
@override final  String? coverPath;
@override final  Duration duration;
@override final  PlayMethod playMethod;
@override final  String mediaPlayer;
@override final  DeviceInfo deviceInfo;
@override final  String date;
@override final  String dayOfWeek;
@override final  Duration timeListening;
@override final  Duration startTime;
@override final  Duration currentTime;
@override final  DateTime startedAt;
@override final  DateTime updatedAt;
 final  SessionUser? user;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackSessionDefaultCopyWith<_PlaybackSessionDefault> get copyWith => __$PlaybackSessionDefaultCopyWithImpl<_PlaybackSessionDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackSessionDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackSessionDefault&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.mediaMetadata, mediaMetadata) || other.mediaMetadata == mediaMetadata)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.displayTitle, displayTitle) || other.displayTitle == displayTitle)&&(identical(other.displayAuthor, displayAuthor) || other.displayAuthor == displayAuthor)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&(identical(other.mediaPlayer, mediaPlayer) || other.mediaPlayer == mediaPlayer)&&(identical(other.deviceInfo, deviceInfo) || other.deviceInfo == deviceInfo)&&(identical(other.date, date) || other.date == date)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.timeListening, timeListening) || other.timeListening == timeListening)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,userId,libraryId,libraryItemId,episodeId,mediaType,mediaMetadata,const DeepCollectionEquality().hash(_chapters),displayTitle,displayAuthor,coverPath,duration,playMethod,mediaPlayer,deviceInfo,date,dayOfWeek,timeListening,startTime,currentTime,startedAt,updatedAt,user]);
}

@override
String toString() {
    return 'PlaybackSession(id: $id, userId: $userId, libraryId: $libraryId, libraryItemId: $libraryItemId, episodeId: $episodeId, mediaType: $mediaType, mediaMetadata: $mediaMetadata, chapters: $chapters, displayTitle: $displayTitle, displayAuthor: $displayAuthor, coverPath: $coverPath, duration: $duration, playMethod: $playMethod, mediaPlayer: $mediaPlayer, deviceInfo: $deviceInfo, date: $date, dayOfWeek: $dayOfWeek, timeListening: $timeListening, startTime: $startTime, currentTime: $currentTime, startedAt: $startedAt, updatedAt: $updatedAt, user: $user)';
}


}

/// @nodoc
abstract mixin class _$PlaybackSessionDefaultCopyWith<$Res> implements $PlaybackSessionCopyWith<$Res> {
  factory _$PlaybackSessionDefaultCopyWith(_PlaybackSessionDefault value, $Res Function(_PlaybackSessionDefault) _then) = __$PlaybackSessionDefaultCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String libraryId, String libraryItemId, String? episodeId, MediaType mediaType, MediaMetadata mediaMetadata, List<BookChapter> chapters, String displayTitle, String displayAuthor, String? coverPath, Duration duration, PlayMethod playMethod, String mediaPlayer, DeviceInfo deviceInfo, String date, String dayOfWeek, Duration timeListening, Duration startTime, Duration currentTime, DateTime startedAt, DateTime updatedAt, SessionUser? user
});


@override $MediaMetadataCopyWith<$Res> get mediaMetadata;@override $DeviceInfoCopyWith<$Res> get deviceInfo;$SessionUserCopyWith<$Res>? get user;

}
/// @nodoc
class __$PlaybackSessionDefaultCopyWithImpl<$Res>
    implements _$PlaybackSessionDefaultCopyWith<$Res> {
  __$PlaybackSessionDefaultCopyWithImpl(this._self, this._then);

  final _PlaybackSessionDefault _self;
  final $Res Function(_PlaybackSessionDefault) _then;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? libraryId = null,Object? libraryItemId = null,Object? episodeId = freezed,Object? mediaType = null,Object? mediaMetadata = null,Object? chapters = null,Object? displayTitle = null,Object? displayAuthor = null,Object? coverPath = freezed,Object? duration = null,Object? playMethod = null,Object? mediaPlayer = null,Object? deviceInfo = null,Object? date = null,Object? dayOfWeek = null,Object? timeListening = null,Object? startTime = null,Object? currentTime = null,Object? startedAt = null,Object? updatedAt = null,Object? user = freezed,}) {
  return _then(_PlaybackSessionDefault(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,libraryItemId: null == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,mediaMetadata: null == mediaMetadata ? _self.mediaMetadata : mediaMetadata // ignore: cast_nullable_to_non_nullable
as MediaMetadata,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<BookChapter>,displayTitle: null == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String,displayAuthor: null == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,mediaPlayer: null == mediaPlayer ? _self.mediaPlayer : mediaPlayer // ignore: cast_nullable_to_non_nullable
as String,deviceInfo: null == deviceInfo ? _self.deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
as DeviceInfo,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as Duration,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as Duration,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as SessionUser?,
  ));
}

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaMetadataCopyWith<$Res> get mediaMetadata {
  
  return $MediaMetadataCopyWith<$Res>(_self.mediaMetadata, (value) {
    return _then(_self.copyWith(mediaMetadata: value));
  });
}/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<$Res> get deviceInfo {
  
  return $DeviceInfoCopyWith<$Res>(_self.deviceInfo, (value) {
    return _then(_self.copyWith(deviceInfo: value));
  });
}/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $SessionUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc

@jsonConverters
class PlaybackSessionExpanded extends PlaybackSession {
  const PlaybackSessionExpanded({required this.id, required this.userId, required this.libraryId, required this.libraryItemId, this.episodeId, required this.mediaType, required this.mediaMetadata, required  List<BookChapter> chapters, required this.displayTitle, required this.displayAuthor, this.coverPath, required this.duration, required this.playMethod, required this.mediaPlayer, required this.deviceInfo, required this.date, required this.dayOfWeek, required this.timeListening, required this.startTime, required this.currentTime, required this.startedAt, required this.updatedAt, required  List<AudioTrack> audioTracks, required this.libraryItem,  String? $type}): _chapters = chapters,_audioTracks = audioTracks,$type = $type ?? 'expanded',super._();
  factory PlaybackSessionExpanded.fromJson(Map<String, dynamic> json) => _$PlaybackSessionExpandedFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String libraryId;
@override final  String libraryItemId;
@override final  String? episodeId;
@override final  MediaType mediaType;
@override final  MediaMetadata mediaMetadata;
 final  List<BookChapter> _chapters;
@override List<BookChapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override final  String displayTitle;
@override final  String displayAuthor;
@override final  String? coverPath;
@override final  Duration duration;
@override final  PlayMethod playMethod;
@override final  String mediaPlayer;
@override final  DeviceInfo deviceInfo;
@override final  String date;
@override final  String dayOfWeek;
@override final  Duration timeListening;
@override final  Duration startTime;
@override final  Duration currentTime;
@override final  DateTime startedAt;
@override final  DateTime updatedAt;
 final  List<AudioTrack> _audioTracks;
 List<AudioTrack> get audioTracks {
  if (_audioTracks is EqualUnmodifiableListView) return _audioTracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioTracks);
}

 final  LibraryItem libraryItem;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackSessionExpandedCopyWith<PlaybackSessionExpanded> get copyWith => _$PlaybackSessionExpandedCopyWithImpl<PlaybackSessionExpanded>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackSessionExpandedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackSessionExpanded&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.mediaMetadata, mediaMetadata) || other.mediaMetadata == mediaMetadata)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.displayTitle, displayTitle) || other.displayTitle == displayTitle)&&(identical(other.displayAuthor, displayAuthor) || other.displayAuthor == displayAuthor)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&(identical(other.mediaPlayer, mediaPlayer) || other.mediaPlayer == mediaPlayer)&&(identical(other.deviceInfo, deviceInfo) || other.deviceInfo == deviceInfo)&&(identical(other.date, date) || other.date == date)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.timeListening, timeListening) || other.timeListening == timeListening)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.audioTracks, _audioTracks)&&(identical(other.libraryItem, libraryItem) || other.libraryItem == libraryItem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,userId,libraryId,libraryItemId,episodeId,mediaType,mediaMetadata,const DeepCollectionEquality().hash(_chapters),displayTitle,displayAuthor,coverPath,duration,playMethod,mediaPlayer,deviceInfo,date,dayOfWeek,timeListening,startTime,currentTime,startedAt,updatedAt,const DeepCollectionEquality().hash(_audioTracks),libraryItem]);
}

@override
String toString() {
    return 'PlaybackSession.expanded(id: $id, userId: $userId, libraryId: $libraryId, libraryItemId: $libraryItemId, episodeId: $episodeId, mediaType: $mediaType, mediaMetadata: $mediaMetadata, chapters: $chapters, displayTitle: $displayTitle, displayAuthor: $displayAuthor, coverPath: $coverPath, duration: $duration, playMethod: $playMethod, mediaPlayer: $mediaPlayer, deviceInfo: $deviceInfo, date: $date, dayOfWeek: $dayOfWeek, timeListening: $timeListening, startTime: $startTime, currentTime: $currentTime, startedAt: $startedAt, updatedAt: $updatedAt, audioTracks: $audioTracks, libraryItem: $libraryItem)';
}


}

/// @nodoc
abstract mixin class $PlaybackSessionExpandedCopyWith<$Res> implements $PlaybackSessionCopyWith<$Res> {
  factory $PlaybackSessionExpandedCopyWith(PlaybackSessionExpanded value, $Res Function(PlaybackSessionExpanded) _then) = _$PlaybackSessionExpandedCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String libraryId, String libraryItemId, String? episodeId, MediaType mediaType, MediaMetadata mediaMetadata, List<BookChapter> chapters, String displayTitle, String displayAuthor, String? coverPath, Duration duration, PlayMethod playMethod, String mediaPlayer, DeviceInfo deviceInfo, String date, String dayOfWeek, Duration timeListening, Duration startTime, Duration currentTime, DateTime startedAt, DateTime updatedAt, List<AudioTrack> audioTracks, LibraryItem libraryItem
});


@override $MediaMetadataCopyWith<$Res> get mediaMetadata;@override $DeviceInfoCopyWith<$Res> get deviceInfo;$LibraryItemCopyWith<$Res> get libraryItem;

}
/// @nodoc
class _$PlaybackSessionExpandedCopyWithImpl<$Res>
    implements $PlaybackSessionExpandedCopyWith<$Res> {
  _$PlaybackSessionExpandedCopyWithImpl(this._self, this._then);

  final PlaybackSessionExpanded _self;
  final $Res Function(PlaybackSessionExpanded) _then;

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? libraryId = null,Object? libraryItemId = null,Object? episodeId = freezed,Object? mediaType = null,Object? mediaMetadata = null,Object? chapters = null,Object? displayTitle = null,Object? displayAuthor = null,Object? coverPath = freezed,Object? duration = null,Object? playMethod = null,Object? mediaPlayer = null,Object? deviceInfo = null,Object? date = null,Object? dayOfWeek = null,Object? timeListening = null,Object? startTime = null,Object? currentTime = null,Object? startedAt = null,Object? updatedAt = null,Object? audioTracks = null,Object? libraryItem = null,}) {
  return _then(PlaybackSessionExpanded(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,libraryItemId: null == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,mediaMetadata: null == mediaMetadata ? _self.mediaMetadata : mediaMetadata // ignore: cast_nullable_to_non_nullable
as MediaMetadata,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<BookChapter>,displayTitle: null == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String,displayAuthor: null == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,mediaPlayer: null == mediaPlayer ? _self.mediaPlayer : mediaPlayer // ignore: cast_nullable_to_non_nullable
as String,deviceInfo: null == deviceInfo ? _self.deviceInfo : deviceInfo // ignore: cast_nullable_to_non_nullable
as DeviceInfo,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as Duration,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as Duration,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,audioTracks: null == audioTracks ? _self._audioTracks : audioTracks // ignore: cast_nullable_to_non_nullable
as List<AudioTrack>,libraryItem: null == libraryItem ? _self.libraryItem : libraryItem // ignore: cast_nullable_to_non_nullable
as LibraryItem,
  ));
}

/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaMetadataCopyWith<$Res> get mediaMetadata {
  
  return $MediaMetadataCopyWith<$Res>(_self.mediaMetadata, (value) {
    return _then(_self.copyWith(mediaMetadata: value));
  });
}/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<$Res> get deviceInfo {
  
  return $DeviceInfoCopyWith<$Res>(_self.deviceInfo, (value) {
    return _then(_self.copyWith(deviceInfo: value));
  });
}/// Create a copy of PlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryItemCopyWith<$Res> get libraryItem {
  
  return $LibraryItemCopyWith<$Res>(_self.libraryItem, (value) {
    return _then(_self.copyWith(libraryItem: value));
  });
}
}

// dart format on
