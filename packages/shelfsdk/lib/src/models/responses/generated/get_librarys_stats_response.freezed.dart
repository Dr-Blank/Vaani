// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../get_librarys_stats_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
GetLibrarysStatsResponse _$GetLibrarysStatsResponseFromJson(
  Map<String, dynamic> json
) {
    return _GetLibrarysStatsResponseDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$GetLibrarysStatsResponse {

 int get totalItems; int get totalAuthors; int get totalGenres; Duration get totalDuration; List<LibraryItemStats> get longestItems; int get numAudioTrack; int get totalSize; List<AuthorStats> get authorsWithCount; List<GenreStats> get genresWithCount;
/// Create a copy of GetLibrarysStatsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetLibrarysStatsResponseCopyWith<GetLibrarysStatsResponse> get copyWith => _$GetLibrarysStatsResponseCopyWithImpl<GetLibrarysStatsResponse>(this as GetLibrarysStatsResponse, _$identity);

  /// Serializes this GetLibrarysStatsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GetLibrarysStatsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetLibrarysStatsResponse&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.totalAuthors, _this.totalAuthors) || other.totalAuthors == _this.totalAuthors)&&(identical(other.totalGenres, _this.totalGenres) || other.totalGenres == _this.totalGenres)&&(identical(other.totalDuration, _this.totalDuration) || other.totalDuration == _this.totalDuration)&&const DeepCollectionEquality().equals(other.longestItems, _this.longestItems)&&(identical(other.numAudioTrack, _this.numAudioTrack) || other.numAudioTrack == _this.numAudioTrack)&&(identical(other.totalSize, _this.totalSize) || other.totalSize == _this.totalSize)&&const DeepCollectionEquality().equals(other.authorsWithCount, _this.authorsWithCount)&&const DeepCollectionEquality().equals(other.genresWithCount, _this.genresWithCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GetLibrarysStatsResponse;
  return Object.hash(runtimeType,_this.totalItems,_this.totalAuthors,_this.totalGenres,_this.totalDuration,const DeepCollectionEquality().hash(_this.longestItems),_this.numAudioTrack,_this.totalSize,const DeepCollectionEquality().hash(_this.authorsWithCount),const DeepCollectionEquality().hash(_this.genresWithCount));
}

@override
String toString() {
  final _this = this as GetLibrarysStatsResponse;
  return 'GetLibrarysStatsResponse(totalItems: ${_this.totalItems}, totalAuthors: ${_this.totalAuthors}, totalGenres: ${_this.totalGenres}, totalDuration: ${_this.totalDuration}, longestItems: ${_this.longestItems}, numAudioTrack: ${_this.numAudioTrack}, totalSize: ${_this.totalSize}, authorsWithCount: ${_this.authorsWithCount}, genresWithCount: ${_this.genresWithCount})';
}


}

/// @nodoc
abstract mixin class $GetLibrarysStatsResponseCopyWith<$Res>  {
  factory $GetLibrarysStatsResponseCopyWith(GetLibrarysStatsResponse value, $Res Function(GetLibrarysStatsResponse) _then) = _$GetLibrarysStatsResponseCopyWithImpl;
@useResult
$Res call({
 int totalItems, int totalAuthors, int totalGenres, Duration totalDuration, List<LibraryItemStats> longestItems, int numAudioTrack, int totalSize, List<AuthorStats> authorsWithCount, List<GenreStats> genresWithCount
});




}
/// @nodoc
class _$GetLibrarysStatsResponseCopyWithImpl<$Res>
    implements $GetLibrarysStatsResponseCopyWith<$Res> {
  _$GetLibrarysStatsResponseCopyWithImpl(this._self, this._then);

  final GetLibrarysStatsResponse _self;
  final $Res Function(GetLibrarysStatsResponse) _then;

/// Create a copy of GetLibrarysStatsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = null,Object? totalAuthors = null,Object? totalGenres = null,Object? totalDuration = null,Object? longestItems = null,Object? numAudioTrack = null,Object? totalSize = null,Object? authorsWithCount = null,Object? genresWithCount = null,}) {
  return _then(GetLibrarysStatsResponse(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalAuthors: null == totalAuthors ? _self.totalAuthors : totalAuthors // ignore: cast_nullable_to_non_nullable
as int,totalGenres: null == totalGenres ? _self.totalGenres : totalGenres // ignore: cast_nullable_to_non_nullable
as int,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,longestItems: null == longestItems ? _self.longestItems : longestItems // ignore: cast_nullable_to_non_nullable
as List<LibraryItemStats>,numAudioTrack: null == numAudioTrack ? _self.numAudioTrack : numAudioTrack // ignore: cast_nullable_to_non_nullable
as int,totalSize: null == totalSize ? _self.totalSize : totalSize // ignore: cast_nullable_to_non_nullable
as int,authorsWithCount: null == authorsWithCount ? _self.authorsWithCount : authorsWithCount // ignore: cast_nullable_to_non_nullable
as List<AuthorStats>,genresWithCount: null == genresWithCount ? _self.genresWithCount : genresWithCount // ignore: cast_nullable_to_non_nullable
as List<GenreStats>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetLibrarysStatsResponse].
extension GetLibrarysStatsResponsePatterns on GetLibrarysStatsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetLibrarysStatsResponseDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetLibrarysStatsResponseDefault value)  $default,){
final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetLibrarysStatsResponseDefault value)?  $default,){
final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalItems,  int totalAuthors,  int totalGenres,  Duration totalDuration,  List<LibraryItemStats> longestItems,  int numAudioTrack,  int totalSize,  List<AuthorStats> authorsWithCount,  List<GenreStats> genresWithCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault() when $default != null:
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalDuration,_that.longestItems,_that.numAudioTrack,_that.totalSize,_that.authorsWithCount,_that.genresWithCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalItems,  int totalAuthors,  int totalGenres,  Duration totalDuration,  List<LibraryItemStats> longestItems,  int numAudioTrack,  int totalSize,  List<AuthorStats> authorsWithCount,  List<GenreStats> genresWithCount)  $default,) {final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault():
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalDuration,_that.longestItems,_that.numAudioTrack,_that.totalSize,_that.authorsWithCount,_that.genresWithCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalItems,  int totalAuthors,  int totalGenres,  Duration totalDuration,  List<LibraryItemStats> longestItems,  int numAudioTrack,  int totalSize,  List<AuthorStats> authorsWithCount,  List<GenreStats> genresWithCount)?  $default,) {final _that = this;
switch (_that) {
case _GetLibrarysStatsResponseDefault() when $default != null:
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalDuration,_that.longestItems,_that.numAudioTrack,_that.totalSize,_that.authorsWithCount,_that.genresWithCount);case _:
  return null;

}
}

}

/// @nodoc

@jsonConverters
class _GetLibrarysStatsResponseDefault implements GetLibrarysStatsResponse {
  const _GetLibrarysStatsResponseDefault({required this.totalItems, required this.totalAuthors, required this.totalGenres, required this.totalDuration, required  List<LibraryItemStats> longestItems, required this.numAudioTrack, required this.totalSize, required  List<AuthorStats> authorsWithCount, required  List<GenreStats> genresWithCount}): _longestItems = longestItems,_authorsWithCount = authorsWithCount,_genresWithCount = genresWithCount;
  factory _GetLibrarysStatsResponseDefault.fromJson(Map<String, dynamic> json) => _$GetLibrarysStatsResponseDefaultFromJson(json);

@override final  int totalItems;
@override final  int totalAuthors;
@override final  int totalGenres;
@override final  Duration totalDuration;
 final  List<LibraryItemStats> _longestItems;
@override List<LibraryItemStats> get longestItems {
  if (_longestItems is EqualUnmodifiableListView) return _longestItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_longestItems);
}

@override final  int numAudioTrack;
@override final  int totalSize;
 final  List<AuthorStats> _authorsWithCount;
@override List<AuthorStats> get authorsWithCount {
  if (_authorsWithCount is EqualUnmodifiableListView) return _authorsWithCount;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorsWithCount);
}

 final  List<GenreStats> _genresWithCount;
@override List<GenreStats> get genresWithCount {
  if (_genresWithCount is EqualUnmodifiableListView) return _genresWithCount;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genresWithCount);
}


/// Create a copy of GetLibrarysStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetLibrarysStatsResponseDefaultCopyWith<_GetLibrarysStatsResponseDefault> get copyWith => __$GetLibrarysStatsResponseDefaultCopyWithImpl<_GetLibrarysStatsResponseDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetLibrarysStatsResponseDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetLibrarysStatsResponseDefault&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalAuthors, totalAuthors) || other.totalAuthors == totalAuthors)&&(identical(other.totalGenres, totalGenres) || other.totalGenres == totalGenres)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&const DeepCollectionEquality().equals(other.longestItems, _longestItems)&&(identical(other.numAudioTrack, numAudioTrack) || other.numAudioTrack == numAudioTrack)&&(identical(other.totalSize, totalSize) || other.totalSize == totalSize)&&const DeepCollectionEquality().equals(other.authorsWithCount, _authorsWithCount)&&const DeepCollectionEquality().equals(other.genresWithCount, _genresWithCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems,totalAuthors,totalGenres,totalDuration,const DeepCollectionEquality().hash(_longestItems),numAudioTrack,totalSize,const DeepCollectionEquality().hash(_authorsWithCount),const DeepCollectionEquality().hash(_genresWithCount));
}

@override
String toString() {
    return 'GetLibrarysStatsResponse(totalItems: $totalItems, totalAuthors: $totalAuthors, totalGenres: $totalGenres, totalDuration: $totalDuration, longestItems: $longestItems, numAudioTrack: $numAudioTrack, totalSize: $totalSize, authorsWithCount: $authorsWithCount, genresWithCount: $genresWithCount)';
}


}

/// @nodoc
abstract mixin class _$GetLibrarysStatsResponseDefaultCopyWith<$Res> implements $GetLibrarysStatsResponseCopyWith<$Res> {
  factory _$GetLibrarysStatsResponseDefaultCopyWith(_GetLibrarysStatsResponseDefault value, $Res Function(_GetLibrarysStatsResponseDefault) _then) = __$GetLibrarysStatsResponseDefaultCopyWithImpl;
@override @useResult
$Res call({
 int totalItems, int totalAuthors, int totalGenres, Duration totalDuration, List<LibraryItemStats> longestItems, int numAudioTrack, int totalSize, List<AuthorStats> authorsWithCount, List<GenreStats> genresWithCount
});




}
/// @nodoc
class __$GetLibrarysStatsResponseDefaultCopyWithImpl<$Res>
    implements _$GetLibrarysStatsResponseDefaultCopyWith<$Res> {
  __$GetLibrarysStatsResponseDefaultCopyWithImpl(this._self, this._then);

  final _GetLibrarysStatsResponseDefault _self;
  final $Res Function(_GetLibrarysStatsResponseDefault) _then;

/// Create a copy of GetLibrarysStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = null,Object? totalAuthors = null,Object? totalGenres = null,Object? totalDuration = null,Object? longestItems = null,Object? numAudioTrack = null,Object? totalSize = null,Object? authorsWithCount = null,Object? genresWithCount = null,}) {
  return _then(_GetLibrarysStatsResponseDefault(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalAuthors: null == totalAuthors ? _self.totalAuthors : totalAuthors // ignore: cast_nullable_to_non_nullable
as int,totalGenres: null == totalGenres ? _self.totalGenres : totalGenres // ignore: cast_nullable_to_non_nullable
as int,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,longestItems: null == longestItems ? _self._longestItems : longestItems // ignore: cast_nullable_to_non_nullable
as List<LibraryItemStats>,numAudioTrack: null == numAudioTrack ? _self.numAudioTrack : numAudioTrack // ignore: cast_nullable_to_non_nullable
as int,totalSize: null == totalSize ? _self.totalSize : totalSize // ignore: cast_nullable_to_non_nullable
as int,authorsWithCount: null == authorsWithCount ? _self._authorsWithCount : authorsWithCount // ignore: cast_nullable_to_non_nullable
as List<AuthorStats>,genresWithCount: null == genresWithCount ? _self._genresWithCount : genresWithCount // ignore: cast_nullable_to_non_nullable
as List<GenreStats>,
  ));
}


}

LibraryItemStats _$LibraryItemStatsFromJson(
  Map<String, dynamic> json
) {
    return _LibraryItemStatsDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$LibraryItemStats {

 String get id; String get title; Duration get duration;
/// Create a copy of LibraryItemStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryItemStatsCopyWith<LibraryItemStats> get copyWith => _$LibraryItemStatsCopyWithImpl<LibraryItemStats>(this as LibraryItemStats, _$identity);

  /// Serializes this LibraryItemStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryItemStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryItemStats&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryItemStats;
  return Object.hash(runtimeType,_this.id,_this.title,_this.duration);
}

@override
String toString() {
  final _this = this as LibraryItemStats;
  return 'LibraryItemStats(id: ${_this.id}, title: ${_this.title}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $LibraryItemStatsCopyWith<$Res>  {
  factory $LibraryItemStatsCopyWith(LibraryItemStats value, $Res Function(LibraryItemStats) _then) = _$LibraryItemStatsCopyWithImpl;
@useResult
$Res call({
 String id, String title, Duration duration
});




}
/// @nodoc
class _$LibraryItemStatsCopyWithImpl<$Res>
    implements $LibraryItemStatsCopyWith<$Res> {
  _$LibraryItemStatsCopyWithImpl(this._self, this._then);

  final LibraryItemStats _self;
  final $Res Function(LibraryItemStats) _then;

/// Create a copy of LibraryItemStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? duration = null,}) {
  return _then(LibraryItemStats(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryItemStats].
extension LibraryItemStatsPatterns on LibraryItemStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryItemStatsDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryItemStatsDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryItemStatsDefault value)  $default,){
final _that = this;
switch (_that) {
case _LibraryItemStatsDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryItemStatsDefault value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryItemStatsDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  Duration duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryItemStatsDefault() when $default != null:
return $default(_that.id,_that.title,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  Duration duration)  $default,) {final _that = this;
switch (_that) {
case _LibraryItemStatsDefault():
return $default(_that.id,_that.title,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  Duration duration)?  $default,) {final _that = this;
switch (_that) {
case _LibraryItemStatsDefault() when $default != null:
return $default(_that.id,_that.title,_that.duration);case _:
  return null;

}
}

}

/// @nodoc

@jsonConverters
class _LibraryItemStatsDefault implements LibraryItemStats {
  const _LibraryItemStatsDefault({required this.id, required this.title, required this.duration});
  factory _LibraryItemStatsDefault.fromJson(Map<String, dynamic> json) => _$LibraryItemStatsDefaultFromJson(json);

@override final  String id;
@override final  String title;
@override final  Duration duration;

/// Create a copy of LibraryItemStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryItemStatsDefaultCopyWith<_LibraryItemStatsDefault> get copyWith => __$LibraryItemStatsDefaultCopyWithImpl<_LibraryItemStatsDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryItemStatsDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryItemStatsDefault&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,duration);
}

@override
String toString() {
    return 'LibraryItemStats(id: $id, title: $title, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$LibraryItemStatsDefaultCopyWith<$Res> implements $LibraryItemStatsCopyWith<$Res> {
  factory _$LibraryItemStatsDefaultCopyWith(_LibraryItemStatsDefault value, $Res Function(_LibraryItemStatsDefault) _then) = __$LibraryItemStatsDefaultCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, Duration duration
});




}
/// @nodoc
class __$LibraryItemStatsDefaultCopyWithImpl<$Res>
    implements _$LibraryItemStatsDefaultCopyWith<$Res> {
  __$LibraryItemStatsDefaultCopyWithImpl(this._self, this._then);

  final _LibraryItemStatsDefault _self;
  final $Res Function(_LibraryItemStatsDefault) _then;

/// Create a copy of LibraryItemStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? duration = null,}) {
  return _then(_LibraryItemStatsDefault(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

AuthorStats _$AuthorStatsFromJson(
  Map<String, dynamic> json
) {
    return _AuthorStatsDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$AuthorStats {

 String get id; String get name; int get count;
/// Create a copy of AuthorStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorStatsCopyWith<AuthorStats> get copyWith => _$AuthorStatsCopyWithImpl<AuthorStats>(this as AuthorStats, _$identity);

  /// Serializes this AuthorStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthorStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorStats&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthorStats;
  return Object.hash(runtimeType,_this.id,_this.name,_this.count);
}

@override
String toString() {
  final _this = this as AuthorStats;
  return 'AuthorStats(id: ${_this.id}, name: ${_this.name}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $AuthorStatsCopyWith<$Res>  {
  factory $AuthorStatsCopyWith(AuthorStats value, $Res Function(AuthorStats) _then) = _$AuthorStatsCopyWithImpl;
@useResult
$Res call({
 String id, String name, int count
});




}
/// @nodoc
class _$AuthorStatsCopyWithImpl<$Res>
    implements $AuthorStatsCopyWith<$Res> {
  _$AuthorStatsCopyWithImpl(this._self, this._then);

  final AuthorStats _self;
  final $Res Function(AuthorStats) _then;

/// Create a copy of AuthorStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? count = null,}) {
  return _then(AuthorStats(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorStats].
extension AuthorStatsPatterns on AuthorStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorStatsDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorStatsDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorStatsDefault value)  $default,){
final _that = this;
switch (_that) {
case _AuthorStatsDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorStatsDefault value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorStatsDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorStatsDefault() when $default != null:
return $default(_that.id,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int count)  $default,) {final _that = this;
switch (_that) {
case _AuthorStatsDefault():
return $default(_that.id,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _AuthorStatsDefault() when $default != null:
return $default(_that.id,_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorStatsDefault implements AuthorStats {
  const _AuthorStatsDefault({required this.id, required this.name, required this.count});
  factory _AuthorStatsDefault.fromJson(Map<String, dynamic> json) => _$AuthorStatsDefaultFromJson(json);

@override final  String id;
@override final  String name;
@override final  int count;

/// Create a copy of AuthorStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorStatsDefaultCopyWith<_AuthorStatsDefault> get copyWith => __$AuthorStatsDefaultCopyWithImpl<_AuthorStatsDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorStatsDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorStatsDefault&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,count);
}

@override
String toString() {
    return 'AuthorStats(id: $id, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AuthorStatsDefaultCopyWith<$Res> implements $AuthorStatsCopyWith<$Res> {
  factory _$AuthorStatsDefaultCopyWith(_AuthorStatsDefault value, $Res Function(_AuthorStatsDefault) _then) = __$AuthorStatsDefaultCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int count
});




}
/// @nodoc
class __$AuthorStatsDefaultCopyWithImpl<$Res>
    implements _$AuthorStatsDefaultCopyWith<$Res> {
  __$AuthorStatsDefaultCopyWithImpl(this._self, this._then);

  final _AuthorStatsDefault _self;
  final $Res Function(_AuthorStatsDefault) _then;

/// Create a copy of AuthorStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? count = null,}) {
  return _then(_AuthorStatsDefault(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

GenreStats _$GenreStatsFromJson(
  Map<String, dynamic> json
) {
    return _GenreStatsDefault.fromJson(
      json
    );
}

/// @nodoc
mixin _$GenreStats {

 String get genre; int get count;
/// Create a copy of GenreStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenreStatsCopyWith<GenreStats> get copyWith => _$GenreStatsCopyWithImpl<GenreStats>(this as GenreStats, _$identity);

  /// Serializes this GenreStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GenreStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenreStats&&(identical(other.genre, _this.genre) || other.genre == _this.genre)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GenreStats;
  return Object.hash(runtimeType,_this.genre,_this.count);
}

@override
String toString() {
  final _this = this as GenreStats;
  return 'GenreStats(genre: ${_this.genre}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $GenreStatsCopyWith<$Res>  {
  factory $GenreStatsCopyWith(GenreStats value, $Res Function(GenreStats) _then) = _$GenreStatsCopyWithImpl;
@useResult
$Res call({
 String genre, int count
});




}
/// @nodoc
class _$GenreStatsCopyWithImpl<$Res>
    implements $GenreStatsCopyWith<$Res> {
  _$GenreStatsCopyWithImpl(this._self, this._then);

  final GenreStats _self;
  final $Res Function(GenreStats) _then;

/// Create a copy of GenreStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genre = null,Object? count = null,}) {
  return _then(GenreStats(
genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GenreStats].
extension GenreStatsPatterns on GenreStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenreStatsDefault value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenreStatsDefault() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenreStatsDefault value)  $default,){
final _that = this;
switch (_that) {
case _GenreStatsDefault():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenreStatsDefault value)?  $default,){
final _that = this;
switch (_that) {
case _GenreStatsDefault() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String genre,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenreStatsDefault() when $default != null:
return $default(_that.genre,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String genre,  int count)  $default,) {final _that = this;
switch (_that) {
case _GenreStatsDefault():
return $default(_that.genre,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String genre,  int count)?  $default,) {final _that = this;
switch (_that) {
case _GenreStatsDefault() when $default != null:
return $default(_that.genre,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GenreStatsDefault implements GenreStats {
  const _GenreStatsDefault({required this.genre, required this.count});
  factory _GenreStatsDefault.fromJson(Map<String, dynamic> json) => _$GenreStatsDefaultFromJson(json);

@override final  String genre;
@override final  int count;

/// Create a copy of GenreStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenreStatsDefaultCopyWith<_GenreStatsDefault> get copyWith => __$GenreStatsDefaultCopyWithImpl<_GenreStatsDefault>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenreStatsDefaultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenreStatsDefault&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,genre,count);
}

@override
String toString() {
    return 'GenreStats(genre: $genre, count: $count)';
}


}

/// @nodoc
abstract mixin class _$GenreStatsDefaultCopyWith<$Res> implements $GenreStatsCopyWith<$Res> {
  factory _$GenreStatsDefaultCopyWith(_GenreStatsDefault value, $Res Function(_GenreStatsDefault) _then) = __$GenreStatsDefaultCopyWithImpl;
@override @useResult
$Res call({
 String genre, int count
});




}
/// @nodoc
class __$GenreStatsDefaultCopyWithImpl<$Res>
    implements _$GenreStatsDefaultCopyWith<$Res> {
  __$GenreStatsDefaultCopyWithImpl(this._self, this._then);

  final _GenreStatsDefault _self;
  final $Res Function(_GenreStatsDefault) _then;

/// Create a copy of GenreStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genre = null,Object? count = null,}) {
  return _then(_GenreStatsDefault(
genre: null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
