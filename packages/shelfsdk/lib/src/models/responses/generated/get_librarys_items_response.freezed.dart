// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../get_librarys_items_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetLibrarysItemsResponse {

 List<LibraryItem> get results; int get total; int get limit; int get page; String? get sortBy; bool get sortDesc; Filter? get filterBy; MediaType get mediaType; bool get minified;@JsonKey(name: 'collapseseries') bool get collapseSeries; String get include;
/// Create a copy of GetLibrarysItemsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetLibrarysItemsResponseCopyWith<GetLibrarysItemsResponse> get copyWith => _$GetLibrarysItemsResponseCopyWithImpl<GetLibrarysItemsResponse>(this as GetLibrarysItemsResponse, _$identity);

  /// Serializes this GetLibrarysItemsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GetLibrarysItemsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetLibrarysItemsResponse&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.sortBy, _this.sortBy) || other.sortBy == _this.sortBy)&&(identical(other.sortDesc, _this.sortDesc) || other.sortDesc == _this.sortDesc)&&(identical(other.filterBy, _this.filterBy) || other.filterBy == _this.filterBy)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.minified, _this.minified) || other.minified == _this.minified)&&(identical(other.collapseSeries, _this.collapseSeries) || other.collapseSeries == _this.collapseSeries)&&(identical(other.include, _this.include) || other.include == _this.include));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GetLibrarysItemsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results),_this.total,_this.limit,_this.page,_this.sortBy,_this.sortDesc,_this.filterBy,_this.mediaType,_this.minified,_this.collapseSeries,_this.include);
}

@override
String toString() {
  final _this = this as GetLibrarysItemsResponse;
  return 'GetLibrarysItemsResponse(results: ${_this.results}, total: ${_this.total}, limit: ${_this.limit}, page: ${_this.page}, sortBy: ${_this.sortBy}, sortDesc: ${_this.sortDesc}, filterBy: ${_this.filterBy}, mediaType: ${_this.mediaType}, minified: ${_this.minified}, collapseSeries: ${_this.collapseSeries}, include: ${_this.include})';
}


}

/// @nodoc
abstract mixin class $GetLibrarysItemsResponseCopyWith<$Res>  {
  factory $GetLibrarysItemsResponseCopyWith(GetLibrarysItemsResponse value, $Res Function(GetLibrarysItemsResponse) _then) = _$GetLibrarysItemsResponseCopyWithImpl;
@useResult
$Res call({
 List<LibraryItem> results, int total, int limit, int page, String? sortBy, bool sortDesc, Filter? filterBy, MediaType mediaType, bool minified,@JsonKey(name: 'collapseseries') bool collapseSeries, String include
});




}
/// @nodoc
class _$GetLibrarysItemsResponseCopyWithImpl<$Res>
    implements $GetLibrarysItemsResponseCopyWith<$Res> {
  _$GetLibrarysItemsResponseCopyWithImpl(this._self, this._then);

  final GetLibrarysItemsResponse _self;
  final $Res Function(GetLibrarysItemsResponse) _then;

/// Create a copy of GetLibrarysItemsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,Object? total = null,Object? limit = null,Object? page = null,Object? sortBy = freezed,Object? sortDesc = null,Object? filterBy = freezed,Object? mediaType = null,Object? minified = null,Object? collapseSeries = null,Object? include = null,}) {
  return _then(GetLibrarysItemsResponse(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<LibraryItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortDesc: null == sortDesc ? _self.sortDesc : sortDesc // ignore: cast_nullable_to_non_nullable
as bool,filterBy: freezed == filterBy ? _self.filterBy : filterBy // ignore: cast_nullable_to_non_nullable
as Filter?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,minified: null == minified ? _self.minified : minified // ignore: cast_nullable_to_non_nullable
as bool,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GetLibrarysItemsResponse].
extension GetLibrarysItemsResponsePatterns on GetLibrarysItemsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetLibrarysItemsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetLibrarysItemsResponse value)  $default,){
final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetLibrarysItemsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LibraryItem> results,  int total,  int limit,  int page,  String? sortBy,  bool sortDesc,  Filter? filterBy,  MediaType mediaType,  bool minified, @JsonKey(name: 'collapseseries')  bool collapseSeries,  String include)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse() when $default != null:
return $default(_that.results,_that.total,_that.limit,_that.page,_that.sortBy,_that.sortDesc,_that.filterBy,_that.mediaType,_that.minified,_that.collapseSeries,_that.include);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LibraryItem> results,  int total,  int limit,  int page,  String? sortBy,  bool sortDesc,  Filter? filterBy,  MediaType mediaType,  bool minified, @JsonKey(name: 'collapseseries')  bool collapseSeries,  String include)  $default,) {final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse():
return $default(_that.results,_that.total,_that.limit,_that.page,_that.sortBy,_that.sortDesc,_that.filterBy,_that.mediaType,_that.minified,_that.collapseSeries,_that.include);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LibraryItem> results,  int total,  int limit,  int page,  String? sortBy,  bool sortDesc,  Filter? filterBy,  MediaType mediaType,  bool minified, @JsonKey(name: 'collapseseries')  bool collapseSeries,  String include)?  $default,) {final _that = this;
switch (_that) {
case _GetLibrarysItemsResponse() when $default != null:
return $default(_that.results,_that.total,_that.limit,_that.page,_that.sortBy,_that.sortDesc,_that.filterBy,_that.mediaType,_that.minified,_that.collapseSeries,_that.include);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@FilterConverter()
class _GetLibrarysItemsResponse implements GetLibrarysItemsResponse {
  const _GetLibrarysItemsResponse({required  List<LibraryItem> results, required this.total, required this.limit, required this.page, this.sortBy, required this.sortDesc, this.filterBy, required this.mediaType, required this.minified, @JsonKey(name: 'collapseseries') required this.collapseSeries, required this.include}): _results = results;
  factory _GetLibrarysItemsResponse.fromJson(Map<String, dynamic> json) => _$GetLibrarysItemsResponseFromJson(json);

 final  List<LibraryItem> _results;
@override List<LibraryItem> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  int total;
@override final  int limit;
@override final  int page;
@override final  String? sortBy;
@override final  bool sortDesc;
@override final  Filter? filterBy;
@override final  MediaType mediaType;
@override final  bool minified;
@override@JsonKey(name: 'collapseseries') final  bool collapseSeries;
@override final  String include;

/// Create a copy of GetLibrarysItemsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetLibrarysItemsResponseCopyWith<_GetLibrarysItemsResponse> get copyWith => __$GetLibrarysItemsResponseCopyWithImpl<_GetLibrarysItemsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetLibrarysItemsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetLibrarysItemsResponse&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.total, total) || other.total == total)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.page, page) || other.page == page)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDesc, sortDesc) || other.sortDesc == sortDesc)&&(identical(other.filterBy, filterBy) || other.filterBy == filterBy)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.minified, minified) || other.minified == minified)&&(identical(other.collapseSeries, collapseSeries) || other.collapseSeries == collapseSeries)&&(identical(other.include, include) || other.include == include));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results),total,limit,page,sortBy,sortDesc,filterBy,mediaType,minified,collapseSeries,include);
}

@override
String toString() {
    return 'GetLibrarysItemsResponse(results: $results, total: $total, limit: $limit, page: $page, sortBy: $sortBy, sortDesc: $sortDesc, filterBy: $filterBy, mediaType: $mediaType, minified: $minified, collapseSeries: $collapseSeries, include: $include)';
}


}

/// @nodoc
abstract mixin class _$GetLibrarysItemsResponseCopyWith<$Res> implements $GetLibrarysItemsResponseCopyWith<$Res> {
  factory _$GetLibrarysItemsResponseCopyWith(_GetLibrarysItemsResponse value, $Res Function(_GetLibrarysItemsResponse) _then) = __$GetLibrarysItemsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<LibraryItem> results, int total, int limit, int page, String? sortBy, bool sortDesc, Filter? filterBy, MediaType mediaType, bool minified,@JsonKey(name: 'collapseseries') bool collapseSeries, String include
});




}
/// @nodoc
class __$GetLibrarysItemsResponseCopyWithImpl<$Res>
    implements _$GetLibrarysItemsResponseCopyWith<$Res> {
  __$GetLibrarysItemsResponseCopyWithImpl(this._self, this._then);

  final _GetLibrarysItemsResponse _self;
  final $Res Function(_GetLibrarysItemsResponse) _then;

/// Create a copy of GetLibrarysItemsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,Object? total = null,Object? limit = null,Object? page = null,Object? sortBy = freezed,Object? sortDesc = null,Object? filterBy = freezed,Object? mediaType = null,Object? minified = null,Object? collapseSeries = null,Object? include = null,}) {
  return _then(_GetLibrarysItemsResponse(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<LibraryItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortDesc: null == sortDesc ? _self.sortDesc : sortDesc // ignore: cast_nullable_to_non_nullable
as bool,filterBy: freezed == filterBy ? _self.filterBy : filterBy // ignore: cast_nullable_to_non_nullable
as Filter?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,minified: null == minified ? _self.minified : minified // ignore: cast_nullable_to_non_nullable
as bool,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
