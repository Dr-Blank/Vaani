// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Progress {

 ItemId get itemId; EpisodeId? get episodeId; Duration get position; Duration get duration;/// 0..1. Stored, not computed: servers round and clamp it their own way.
 double get fraction; bool get isFinished; DateTime? get finishedAt; DateTime get lastUpdate; bool get hideFromContinueListening; String? get ebookLocation; double? get ebookProgress;
/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressCopyWith<Progress> get copyWith => _$ProgressCopyWithImpl<Progress>(this as Progress, _$identity);

  /// Serializes this Progress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Progress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Progress&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.fraction, _this.fraction) || other.fraction == _this.fraction)&&(identical(other.isFinished, _this.isFinished) || other.isFinished == _this.isFinished)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt)&&(identical(other.lastUpdate, _this.lastUpdate) || other.lastUpdate == _this.lastUpdate)&&(identical(other.hideFromContinueListening, _this.hideFromContinueListening) || other.hideFromContinueListening == _this.hideFromContinueListening)&&(identical(other.ebookLocation, _this.ebookLocation) || other.ebookLocation == _this.ebookLocation)&&(identical(other.ebookProgress, _this.ebookProgress) || other.ebookProgress == _this.ebookProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Progress;
  return Object.hash(runtimeType,_this.itemId,_this.episodeId,_this.position,_this.duration,_this.fraction,_this.isFinished,_this.finishedAt,_this.lastUpdate,_this.hideFromContinueListening,_this.ebookLocation,_this.ebookProgress);
}

@override
String toString() {
  final _this = this as Progress;
  return 'Progress(itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, position: ${_this.position}, duration: ${_this.duration}, fraction: ${_this.fraction}, isFinished: ${_this.isFinished}, finishedAt: ${_this.finishedAt}, lastUpdate: ${_this.lastUpdate}, hideFromContinueListening: ${_this.hideFromContinueListening}, ebookLocation: ${_this.ebookLocation}, ebookProgress: ${_this.ebookProgress})';
}


}

/// @nodoc
abstract mixin class $ProgressCopyWith<$Res>  {
  factory $ProgressCopyWith(Progress value, $Res Function(Progress) _then) = _$ProgressCopyWithImpl;
@useResult
$Res call({
 ItemId itemId, EpisodeId? episodeId, Duration position, Duration duration, double fraction, bool isFinished, DateTime? finishedAt, DateTime lastUpdate, bool hideFromContinueListening, String? ebookLocation, double? ebookProgress
});




}
/// @nodoc
class _$ProgressCopyWithImpl<$Res>
    implements $ProgressCopyWith<$Res> {
  _$ProgressCopyWithImpl(this._self, this._then);

  final Progress _self;
  final $Res Function(Progress) _then;

/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? episodeId = freezed,Object? position = null,Object? duration = null,Object? fraction = null,Object? isFinished = null,Object? finishedAt = freezed,Object? lastUpdate = null,Object? hideFromContinueListening = null,Object? ebookLocation = freezed,Object? ebookProgress = freezed,}) {
  return _then(Progress(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUpdate: null == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as DateTime,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,ebookLocation: freezed == ebookLocation ? _self.ebookLocation : ebookLocation // ignore: cast_nullable_to_non_nullable
as String?,ebookProgress: freezed == ebookProgress ? _self.ebookProgress : ebookProgress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Progress].
extension ProgressPatterns on Progress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Progress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Progress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Progress value)  $default,){
final _that = this;
switch (_that) {
case _Progress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Progress value)?  $default,){
final _that = this;
switch (_that) {
case _Progress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemId itemId,  EpisodeId? episodeId,  Duration position,  Duration duration,  double fraction,  bool isFinished,  DateTime? finishedAt,  DateTime lastUpdate,  bool hideFromContinueListening,  String? ebookLocation,  double? ebookProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Progress() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.position,_that.duration,_that.fraction,_that.isFinished,_that.finishedAt,_that.lastUpdate,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemId itemId,  EpisodeId? episodeId,  Duration position,  Duration duration,  double fraction,  bool isFinished,  DateTime? finishedAt,  DateTime lastUpdate,  bool hideFromContinueListening,  String? ebookLocation,  double? ebookProgress)  $default,) {final _that = this;
switch (_that) {
case _Progress():
return $default(_that.itemId,_that.episodeId,_that.position,_that.duration,_that.fraction,_that.isFinished,_that.finishedAt,_that.lastUpdate,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemId itemId,  EpisodeId? episodeId,  Duration position,  Duration duration,  double fraction,  bool isFinished,  DateTime? finishedAt,  DateTime lastUpdate,  bool hideFromContinueListening,  String? ebookLocation,  double? ebookProgress)?  $default,) {final _that = this;
switch (_that) {
case _Progress() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.position,_that.duration,_that.fraction,_that.isFinished,_that.finishedAt,_that.lastUpdate,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Progress implements Progress {
  const _Progress({required this.itemId, this.episodeId, required this.position, required this.duration, required this.fraction, this.isFinished = false, this.finishedAt, required this.lastUpdate, this.hideFromContinueListening = false, this.ebookLocation, this.ebookProgress});
  factory _Progress.fromJson(Map<String, dynamic> json) => _$ProgressFromJson(json);

@override final  ItemId itemId;
@override final  EpisodeId? episodeId;
@override final  Duration position;
@override final  Duration duration;
/// 0..1. Stored, not computed: servers round and clamp it their own way.
@override final  double fraction;
@override@JsonKey() final  bool isFinished;
@override final  DateTime? finishedAt;
@override final  DateTime lastUpdate;
@override@JsonKey() final  bool hideFromContinueListening;
@override final  String? ebookLocation;
@override final  double? ebookProgress;

/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressCopyWith<_Progress> get copyWith => __$ProgressCopyWithImpl<_Progress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Progress&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.fraction, fraction) || other.fraction == fraction)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.lastUpdate, lastUpdate) || other.lastUpdate == lastUpdate)&&(identical(other.hideFromContinueListening, hideFromContinueListening) || other.hideFromContinueListening == hideFromContinueListening)&&(identical(other.ebookLocation, ebookLocation) || other.ebookLocation == ebookLocation)&&(identical(other.ebookProgress, ebookProgress) || other.ebookProgress == ebookProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,episodeId,position,duration,fraction,isFinished,finishedAt,lastUpdate,hideFromContinueListening,ebookLocation,ebookProgress);
}

@override
String toString() {
    return 'Progress(itemId: $itemId, episodeId: $episodeId, position: $position, duration: $duration, fraction: $fraction, isFinished: $isFinished, finishedAt: $finishedAt, lastUpdate: $lastUpdate, hideFromContinueListening: $hideFromContinueListening, ebookLocation: $ebookLocation, ebookProgress: $ebookProgress)';
}


}

/// @nodoc
abstract mixin class _$ProgressCopyWith<$Res> implements $ProgressCopyWith<$Res> {
  factory _$ProgressCopyWith(_Progress value, $Res Function(_Progress) _then) = __$ProgressCopyWithImpl;
@override @useResult
$Res call({
 ItemId itemId, EpisodeId? episodeId, Duration position, Duration duration, double fraction, bool isFinished, DateTime? finishedAt, DateTime lastUpdate, bool hideFromContinueListening, String? ebookLocation, double? ebookProgress
});




}
/// @nodoc
class __$ProgressCopyWithImpl<$Res>
    implements _$ProgressCopyWith<$Res> {
  __$ProgressCopyWithImpl(this._self, this._then);

  final _Progress _self;
  final $Res Function(_Progress) _then;

/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? episodeId = freezed,Object? position = null,Object? duration = null,Object? fraction = null,Object? isFinished = null,Object? finishedAt = freezed,Object? lastUpdate = null,Object? hideFromContinueListening = null,Object? ebookLocation = freezed,Object? ebookProgress = freezed,}) {
  return _then(_Progress(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as EpisodeId?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUpdate: null == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as DateTime,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,ebookLocation: freezed == ebookLocation ? _self.ebookLocation : ebookLocation // ignore: cast_nullable_to_non_nullable
as String?,ebookProgress: freezed == ebookProgress ? _self.ebookProgress : ebookProgress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
