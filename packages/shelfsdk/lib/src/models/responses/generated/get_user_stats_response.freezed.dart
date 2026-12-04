// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../get_user_stats_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
GetUserStatsResponse _$GetUserStatsResponseFromJson(
  Map<String, dynamic> json
) {
    return _GetUserStatsResponseDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$GetUserStatsResponse {

 Duration get totalTime; Map<String, ItemsListenedToResponse> get items;@JsonKey(toJson: _daysToJson) Map<DateTime, Duration> get days; Map<DayOfTheWeek, Duration> get dayOfWeek; Duration get today; List<PlaybackSession> get recentSessions;
/// Create a copy of GetUserStatsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetUserStatsResponseCopyWith<GetUserStatsResponse> get copyWith => _$GetUserStatsResponseCopyWithImpl<GetUserStatsResponse>(this as GetUserStatsResponse, _$identity);

  /// Serializes this GetUserStatsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GetUserStatsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetUserStatsResponse&&(identical(other.totalTime, _this.totalTime) || other.totalTime == _this.totalTime)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _this.dayOfWeek)&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.recentSessions, _this.recentSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GetUserStatsResponse;
  return Object.hash(runtimeType,_this.totalTime,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.dayOfWeek),_this.today,const DeepCollectionEquality().hash(_this.recentSessions));
}

@override
String toString() {
  final _this = this as GetUserStatsResponse;
  return 'GetUserStatsResponse(totalTime: ${_this.totalTime}, items: ${_this.items}, days: ${_this.days}, dayOfWeek: ${_this.dayOfWeek}, today: ${_this.today}, recentSessions: ${_this.recentSessions})';
}


}

/// @nodoc
abstract mixin class $GetUserStatsResponseCopyWith<$Res>  {
  factory $GetUserStatsResponseCopyWith(GetUserStatsResponse value, $Res Function(GetUserStatsResponse) _then) = _$GetUserStatsResponseCopyWithImpl;
@useResult
$Res call({
 Duration totalTime, Map<String, ItemsListenedToResponse> items,@JsonKey(toJson: _daysToJson) Map<DateTime, Duration> days, Map<DayOfTheWeek, Duration> dayOfWeek, Duration today, List<PlaybackSession> recentSessions
});




}
/// @nodoc
class _$GetUserStatsResponseCopyWithImpl<$Res>
    implements $GetUserStatsResponseCopyWith<$Res> {
  _$GetUserStatsResponseCopyWithImpl(this._self, this._then);

  final GetUserStatsResponse _self;
  final $Res Function(GetUserStatsResponse) _then;

/// Create a copy of GetUserStatsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTime = null,Object? items = null,Object? days = null,Object? dayOfWeek = null,Object? today = null,Object? recentSessions = null,}) {
  return _then(GetUserStatsResponse(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as Map<String, ItemsListenedToResponse>,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<DateTime, Duration>,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<DayOfTheWeek, Duration>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as Duration,recentSessions: null == recentSessions ? _self.recentSessions : recentSessions // ignore: cast_nullable_to_non_nullable
as List<PlaybackSession>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetUserStatsResponse].
extension GetUserStatsResponsePatterns on GetUserStatsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetUserStatsResponseDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetUserStatsResponseDefault value)  $default,){
final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetUserStatsResponseDefault value)?  $default,){
final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration totalTime,  Map<String, ItemsListenedToResponse> items, @JsonKey(toJson: _daysToJson)  Map<DateTime, Duration> days,  Map<DayOfTheWeek, Duration> dayOfWeek,  Duration today,  List<PlaybackSession> recentSessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault() when $default != null:
return $default(_that.totalTime,_that.items,_that.days,_that.dayOfWeek,_that.today,_that.recentSessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration totalTime,  Map<String, ItemsListenedToResponse> items, @JsonKey(toJson: _daysToJson)  Map<DateTime, Duration> days,  Map<DayOfTheWeek, Duration> dayOfWeek,  Duration today,  List<PlaybackSession> recentSessions)  $default,) {final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault():
return $default(_that.totalTime,_that.items,_that.days,_that.dayOfWeek,_that.today,_that.recentSessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration totalTime,  Map<String, ItemsListenedToResponse> items, @JsonKey(toJson: _daysToJson)  Map<DateTime, Duration> days,  Map<DayOfTheWeek, Duration> dayOfWeek,  Duration today,  List<PlaybackSession> recentSessions)?  $default,) {final _that = this;
switch (_that) {
case _GetUserStatsResponseDefault() when $default != null:
return $default(_that.totalTime,_that.items,_that.days,_that.dayOfWeek,_that.today,_that.recentSessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@DurationSecConverter()
class _GetUserStatsResponseDefault implements GetUserStatsResponse {
  const _GetUserStatsResponseDefault({required this.totalTime, required  Map<String, ItemsListenedToResponse> items, @JsonKey(toJson: _daysToJson) required  Map<DateTime, Duration> days, required  Map<DayOfTheWeek, Duration> dayOfWeek, required this.today, required  List<PlaybackSession> recentSessions}): _items = items,_days = days,_dayOfWeek = dayOfWeek,_recentSessions = recentSessions;
  factory _GetUserStatsResponseDefault.fromJson(Map<String, dynamic> json) => _$GetUserStatsResponseDefaultFromJson(json);

@override final  Duration totalTime;
 final  Map<String, ItemsListenedToResponse> _items;
@override Map<String, ItemsListenedToResponse> get items {
  if (_items is EqualUnmodifiableMapView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_items);
}

 final  Map<DateTime, Duration> _days;
@override@JsonKey(toJson: _daysToJson) Map<DateTime, Duration> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}

 final  Map<DayOfTheWeek, Duration> _dayOfWeek;
@override Map<DayOfTheWeek, Duration> get dayOfWeek {
  if (_dayOfWeek is EqualUnmodifiableMapView) return _dayOfWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dayOfWeek);
}

@override final  Duration today;
 final  List<PlaybackSession> _recentSessions;
@override List<PlaybackSession> get recentSessions {
  if (_recentSessions is EqualUnmodifiableListView) return _recentSessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSessions);
}


/// Create a copy of GetUserStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetUserStatsResponseDefaultCopyWith<_GetUserStatsResponseDefault> get copyWith => __$GetUserStatsResponseDefaultCopyWithImpl<_GetUserStatsResponseDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetUserStatsResponseDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetUserStatsResponseDefault&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _dayOfWeek)&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.recentSessions, _recentSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalTime,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_dayOfWeek),today,const DeepCollectionEquality().hash(_recentSessions));
}

@override
String toString() {
    return 'GetUserStatsResponse(totalTime: $totalTime, items: $items, days: $days, dayOfWeek: $dayOfWeek, today: $today, recentSessions: $recentSessions)';
}


}

/// @nodoc
abstract mixin class _$GetUserStatsResponseDefaultCopyWith<$Res> implements $GetUserStatsResponseCopyWith<$Res> {
  factory _$GetUserStatsResponseDefaultCopyWith(_GetUserStatsResponseDefault value, $Res Function(_GetUserStatsResponseDefault) _then) = __$GetUserStatsResponseDefaultCopyWithImpl;
@override @useResult
$Res call({
 Duration totalTime, Map<String, ItemsListenedToResponse> items,@JsonKey(toJson: _daysToJson) Map<DateTime, Duration> days, Map<DayOfTheWeek, Duration> dayOfWeek, Duration today, List<PlaybackSession> recentSessions
});




}
/// @nodoc
class __$GetUserStatsResponseDefaultCopyWithImpl<$Res>
    implements _$GetUserStatsResponseDefaultCopyWith<$Res> {
  __$GetUserStatsResponseDefaultCopyWithImpl(this._self, this._then);

  final _GetUserStatsResponseDefault _self;
  final $Res Function(_GetUserStatsResponseDefault) _then;

/// Create a copy of GetUserStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTime = null,Object? items = null,Object? days = null,Object? dayOfWeek = null,Object? today = null,Object? recentSessions = null,}) {
  return _then(_GetUserStatsResponseDefault(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as Duration,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as Map<String, ItemsListenedToResponse>,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<DateTime, Duration>,dayOfWeek: null == dayOfWeek ? _self._dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<DayOfTheWeek, Duration>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as Duration,recentSessions: null == recentSessions ? _self._recentSessions : recentSessions // ignore: cast_nullable_to_non_nullable
as List<PlaybackSession>,
  ));
}


}

ItemsListenedToResponse _$ItemsListenedToResponseFromJson(
  Map<String, dynamic> json
) {
    return _ItemsListenedToResponseDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$ItemsListenedToResponse {

@JsonKey(name: 'id') String get libraryItemId; Duration get timeListening; MediaMetadata get mediaMetadata;
/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemsListenedToResponseCopyWith<ItemsListenedToResponse> get copyWith => _$ItemsListenedToResponseCopyWithImpl<ItemsListenedToResponse>(this as ItemsListenedToResponse, _$identity);

  /// Serializes this ItemsListenedToResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemsListenedToResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemsListenedToResponse&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.timeListening, _this.timeListening) || other.timeListening == _this.timeListening)&&(identical(other.mediaMetadata, _this.mediaMetadata) || other.mediaMetadata == _this.mediaMetadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemsListenedToResponse;
  return Object.hash(runtimeType,_this.libraryItemId,_this.timeListening,_this.mediaMetadata);
}

@override
String toString() {
  final _this = this as ItemsListenedToResponse;
  return 'ItemsListenedToResponse(libraryItemId: ${_this.libraryItemId}, timeListening: ${_this.timeListening}, mediaMetadata: ${_this.mediaMetadata})';
}


}

/// @nodoc
abstract mixin class $ItemsListenedToResponseCopyWith<$Res>  {
  factory $ItemsListenedToResponseCopyWith(ItemsListenedToResponse value, $Res Function(ItemsListenedToResponse) _then) = _$ItemsListenedToResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String libraryItemId, Duration timeListening, MediaMetadata mediaMetadata
});


$MediaMetadataCopyWith<$Res> get mediaMetadata;

}
/// @nodoc
class _$ItemsListenedToResponseCopyWithImpl<$Res>
    implements $ItemsListenedToResponseCopyWith<$Res> {
  _$ItemsListenedToResponseCopyWithImpl(this._self, this._then);

  final ItemsListenedToResponse _self;
  final $Res Function(ItemsListenedToResponse) _then;

/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryItemId = null,Object? timeListening = null,Object? mediaMetadata = null,}) {
  return _then(ItemsListenedToResponse(
libraryItemId: null == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,mediaMetadata: null == mediaMetadata ? _self.mediaMetadata : mediaMetadata // ignore: cast_nullable_to_non_nullable
as MediaMetadata,
  ));
}
/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaMetadataCopyWith<$Res> get mediaMetadata {
  
  return $MediaMetadataCopyWith<$Res>(_self.mediaMetadata, (value) {
    return _then(_self.copyWith(mediaMetadata: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemsListenedToResponse].
extension ItemsListenedToResponsePatterns on ItemsListenedToResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemsListenedToResponseDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemsListenedToResponseDefault value)  $default,){
final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemsListenedToResponseDefault value)?  $default,){
final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String libraryItemId,  Duration timeListening,  MediaMetadata mediaMetadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault() when $default != null:
return $default(_that.libraryItemId,_that.timeListening,_that.mediaMetadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String libraryItemId,  Duration timeListening,  MediaMetadata mediaMetadata)  $default,) {final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault():
return $default(_that.libraryItemId,_that.timeListening,_that.mediaMetadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String libraryItemId,  Duration timeListening,  MediaMetadata mediaMetadata)?  $default,) {final _that = this;
switch (_that) {
case _ItemsListenedToResponseDefault() when $default != null:
return $default(_that.libraryItemId,_that.timeListening,_that.mediaMetadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@DurationSecConverter()
class _ItemsListenedToResponseDefault implements ItemsListenedToResponse {
  const _ItemsListenedToResponseDefault({@JsonKey(name: 'id') required this.libraryItemId, required this.timeListening, required this.mediaMetadata});
  factory _ItemsListenedToResponseDefault.fromJson(Map<String, dynamic> json) => _$ItemsListenedToResponseDefaultFromJson(json);

@override@JsonKey(name: 'id') final  String libraryItemId;
@override final  Duration timeListening;
@override final  MediaMetadata mediaMetadata;

/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemsListenedToResponseDefaultCopyWith<_ItemsListenedToResponseDefault> get copyWith => __$ItemsListenedToResponseDefaultCopyWithImpl<_ItemsListenedToResponseDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemsListenedToResponseDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemsListenedToResponseDefault&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.timeListening, timeListening) || other.timeListening == timeListening)&&(identical(other.mediaMetadata, mediaMetadata) || other.mediaMetadata == mediaMetadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryItemId,timeListening,mediaMetadata);
}

@override
String toString() {
    return 'ItemsListenedToResponse(libraryItemId: $libraryItemId, timeListening: $timeListening, mediaMetadata: $mediaMetadata)';
}


}

/// @nodoc
abstract mixin class _$ItemsListenedToResponseDefaultCopyWith<$Res> implements $ItemsListenedToResponseCopyWith<$Res> {
  factory _$ItemsListenedToResponseDefaultCopyWith(_ItemsListenedToResponseDefault value, $Res Function(_ItemsListenedToResponseDefault) _then) = __$ItemsListenedToResponseDefaultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String libraryItemId, Duration timeListening, MediaMetadata mediaMetadata
});


@override $MediaMetadataCopyWith<$Res> get mediaMetadata;

}
/// @nodoc
class __$ItemsListenedToResponseDefaultCopyWithImpl<$Res>
    implements _$ItemsListenedToResponseDefaultCopyWith<$Res> {
  __$ItemsListenedToResponseDefaultCopyWithImpl(this._self, this._then);

  final _ItemsListenedToResponseDefault _self;
  final $Res Function(_ItemsListenedToResponseDefault) _then;

/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryItemId = null,Object? timeListening = null,Object? mediaMetadata = null,}) {
  return _then(_ItemsListenedToResponseDefault(
libraryItemId: null == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String,timeListening: null == timeListening ? _self.timeListening : timeListening // ignore: cast_nullable_to_non_nullable
as Duration,mediaMetadata: null == mediaMetadata ? _self.mediaMetadata : mediaMetadata // ignore: cast_nullable_to_non_nullable
as MediaMetadata,
  ));
}

/// Create a copy of ItemsListenedToResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaMetadataCopyWith<$Res> get mediaMetadata {
  
  return $MediaMetadataCopyWith<$Res>(_self.mediaMetadata, (value) {
    return _then(_self.copyWith(mediaMetadata: value));
  });
}
}

// dart format on
