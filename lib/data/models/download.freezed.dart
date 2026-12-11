// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Download {

/// As it was when the download was started.
 ItemDetail get item; EpisodeId? get episode; DownloadState get state; int get filesDone; int get filesTotal;/// Null when the backend didn't tell the size of every file.
 int? get bytesTotal;/// Bytes of the files finished so far; null as [bytesTotal].
 int? get bytesDone; DateTime get addedAt;
/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadCopyWith<Download> get copyWith => _$DownloadCopyWithImpl<Download>(this as Download, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Download;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Download&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.episode, _this.episode) || other.episode == _this.episode)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.filesDone, _this.filesDone) || other.filesDone == _this.filesDone)&&(identical(other.filesTotal, _this.filesTotal) || other.filesTotal == _this.filesTotal)&&(identical(other.bytesTotal, _this.bytesTotal) || other.bytesTotal == _this.bytesTotal)&&(identical(other.bytesDone, _this.bytesDone) || other.bytesDone == _this.bytesDone)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt));
}


@override
int get hashCode {
  final _this = this as Download;
  return Object.hash(runtimeType,_this.item,_this.episode,_this.state,_this.filesDone,_this.filesTotal,_this.bytesTotal,_this.bytesDone,_this.addedAt);
}

@override
String toString() {
  final _this = this as Download;
  return 'Download(item: ${_this.item}, episode: ${_this.episode}, state: ${_this.state}, filesDone: ${_this.filesDone}, filesTotal: ${_this.filesTotal}, bytesTotal: ${_this.bytesTotal}, bytesDone: ${_this.bytesDone}, addedAt: ${_this.addedAt})';
}


}

/// @nodoc
abstract mixin class $DownloadCopyWith<$Res>  {
  factory $DownloadCopyWith(Download value, $Res Function(Download) _then) = _$DownloadCopyWithImpl;
@useResult
$Res call({
 ItemDetail item, EpisodeId? episode, DownloadState state, int filesDone, int filesTotal, int? bytesTotal, int? bytesDone, DateTime addedAt
});


$ItemDetailCopyWith<$Res> get item;

}
/// @nodoc
class _$DownloadCopyWithImpl<$Res>
    implements $DownloadCopyWith<$Res> {
  _$DownloadCopyWithImpl(this._self, this._then);

  final Download _self;
  final $Res Function(Download) _then;

/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? episode = freezed,Object? state = null,Object? filesDone = null,Object? filesTotal = null,Object? bytesTotal = freezed,Object? bytesDone = freezed,Object? addedAt = null,}) {
  return _then(Download(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemDetail,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as EpisodeId?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as DownloadState,filesDone: null == filesDone ? _self.filesDone : filesDone // ignore: cast_nullable_to_non_nullable
as int,filesTotal: null == filesTotal ? _self.filesTotal : filesTotal // ignore: cast_nullable_to_non_nullable
as int,bytesTotal: freezed == bytesTotal ? _self.bytesTotal : bytesTotal // ignore: cast_nullable_to_non_nullable
as int?,bytesDone: freezed == bytesDone ? _self.bytesDone : bytesDone // ignore: cast_nullable_to_non_nullable
as int?,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemDetailCopyWith<$Res> get item {
  
  return $ItemDetailCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [Download].
extension DownloadPatterns on Download {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Download value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Download() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Download value)  $default,){
final _that = this;
switch (_that) {
case _Download():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Download value)?  $default,){
final _that = this;
switch (_that) {
case _Download() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemDetail item,  EpisodeId? episode,  DownloadState state,  int filesDone,  int filesTotal,  int? bytesTotal,  int? bytesDone,  DateTime addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Download() when $default != null:
return $default(_that.item,_that.episode,_that.state,_that.filesDone,_that.filesTotal,_that.bytesTotal,_that.bytesDone,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemDetail item,  EpisodeId? episode,  DownloadState state,  int filesDone,  int filesTotal,  int? bytesTotal,  int? bytesDone,  DateTime addedAt)  $default,) {final _that = this;
switch (_that) {
case _Download():
return $default(_that.item,_that.episode,_that.state,_that.filesDone,_that.filesTotal,_that.bytesTotal,_that.bytesDone,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemDetail item,  EpisodeId? episode,  DownloadState state,  int filesDone,  int filesTotal,  int? bytesTotal,  int? bytesDone,  DateTime addedAt)?  $default,) {final _that = this;
switch (_that) {
case _Download() when $default != null:
return $default(_that.item,_that.episode,_that.state,_that.filesDone,_that.filesTotal,_that.bytesTotal,_that.bytesDone,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Download extends Download {
  const _Download({required this.item, this.episode, required this.state, required this.filesDone, required this.filesTotal, this.bytesTotal, this.bytesDone, required this.addedAt}): super._();
  

/// As it was when the download was started.
@override final  ItemDetail item;
@override final  EpisodeId? episode;
@override final  DownloadState state;
@override final  int filesDone;
@override final  int filesTotal;
/// Null when the backend didn't tell the size of every file.
@override final  int? bytesTotal;
/// Bytes of the files finished so far; null as [bytesTotal].
@override final  int? bytesDone;
@override final  DateTime addedAt;

/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadCopyWith<_Download> get copyWith => __$DownloadCopyWithImpl<_Download>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Download&&(identical(other.item, item) || other.item == item)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.state, state) || other.state == state)&&(identical(other.filesDone, filesDone) || other.filesDone == filesDone)&&(identical(other.filesTotal, filesTotal) || other.filesTotal == filesTotal)&&(identical(other.bytesTotal, bytesTotal) || other.bytesTotal == bytesTotal)&&(identical(other.bytesDone, bytesDone) || other.bytesDone == bytesDone)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,episode,state,filesDone,filesTotal,bytesTotal,bytesDone,addedAt);
}

@override
String toString() {
    return 'Download(item: $item, episode: $episode, state: $state, filesDone: $filesDone, filesTotal: $filesTotal, bytesTotal: $bytesTotal, bytesDone: $bytesDone, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$DownloadCopyWith<$Res> implements $DownloadCopyWith<$Res> {
  factory _$DownloadCopyWith(_Download value, $Res Function(_Download) _then) = __$DownloadCopyWithImpl;
@override @useResult
$Res call({
 ItemDetail item, EpisodeId? episode, DownloadState state, int filesDone, int filesTotal, int? bytesTotal, int? bytesDone, DateTime addedAt
});


@override $ItemDetailCopyWith<$Res> get item;

}
/// @nodoc
class __$DownloadCopyWithImpl<$Res>
    implements _$DownloadCopyWith<$Res> {
  __$DownloadCopyWithImpl(this._self, this._then);

  final _Download _self;
  final $Res Function(_Download) _then;

/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? episode = freezed,Object? state = null,Object? filesDone = null,Object? filesTotal = null,Object? bytesTotal = freezed,Object? bytesDone = freezed,Object? addedAt = null,}) {
  return _then(_Download(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemDetail,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as EpisodeId?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as DownloadState,filesDone: null == filesDone ? _self.filesDone : filesDone // ignore: cast_nullable_to_non_nullable
as int,filesTotal: null == filesTotal ? _self.filesTotal : filesTotal // ignore: cast_nullable_to_non_nullable
as int,bytesTotal: freezed == bytesTotal ? _self.bytesTotal : bytesTotal // ignore: cast_nullable_to_non_nullable
as int?,bytesDone: freezed == bytesDone ? _self.bytesDone : bytesDone // ignore: cast_nullable_to_non_nullable
as int?,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Download
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemDetailCopyWith<$Res> get item {
  
  return $ItemDetailCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
