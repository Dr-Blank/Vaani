// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pager.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Pages<T> {

 List<T> get items;/// Null when the backend does not count.
 int? get total; bool get hasMore; bool get loadingMore;/// Why the last page failed; the pages before it stay.
 Object? get moreError;
/// Create a copy of Pages
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagesCopyWith<T, Pages<T>> get copyWith => _$PagesCopyWithImpl<T, Pages<T>>(this as Pages<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Pages<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pages<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&const DeepCollectionEquality().equals(other.moreError, _this.moreError));
}


@override
int get hashCode {
  final _this = this as Pages<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.hasMore,_this.loadingMore,const DeepCollectionEquality().hash(_this.moreError));
}

@override
String toString() {
  final _this = this as Pages<T>;
  return 'Pages<$T>(items: ${_this.items}, total: ${_this.total}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, moreError: ${_this.moreError})';
}


}

/// @nodoc
abstract mixin class $PagesCopyWith<T,$Res>  {
  factory $PagesCopyWith(Pages<T> value, $Res Function(Pages<T>) _then) = _$PagesCopyWithImpl;
@useResult
$Res call({
 List<T> items, int? total, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class _$PagesCopyWithImpl<T,$Res>
    implements $PagesCopyWith<T, $Res> {
  _$PagesCopyWithImpl(this._self, this._then);

  final Pages<T> _self;
  final $Res Function(Pages<T>) _then;

/// Create a copy of Pages
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = freezed,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(Pages(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}

}


/// Adds pattern-matching-related methods to [Pages].
extension PagesPatterns<T> on Pages<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pages<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pages() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pages<T> value)  $default,){
final _that = this;
switch (_that) {
case _Pages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pages<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Pages() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pages() when $default != null:
return $default(_that.items,_that.total,_that.hasMore,_that.loadingMore,_that.moreError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)  $default,) {final _that = this;
switch (_that) {
case _Pages():
return $default(_that.items,_that.total,_that.hasMore,_that.loadingMore,_that.moreError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,) {final _that = this;
switch (_that) {
case _Pages() when $default != null:
return $default(_that.items,_that.total,_that.hasMore,_that.loadingMore,_that.moreError);case _:
  return null;

}
}

}

/// @nodoc


class _Pages<T> implements Pages<T> {
  const _Pages({required  List<T> items, this.total, required this.hasMore, this.loadingMore = false, this.moreError}): _items = items;
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Null when the backend does not count.
@override final  int? total;
@override final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
/// Why the last page failed; the pages before it stay.
@override final  Object? moreError;

/// Create a copy of Pages
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagesCopyWith<T, _Pages<T>> get copyWith => __$PagesCopyWithImpl<T, _Pages<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pages<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&const DeepCollectionEquality().equals(other.moreError, moreError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,hasMore,loadingMore,const DeepCollectionEquality().hash(moreError));
}

@override
String toString() {
    return 'Pages<$T>(items: $items, total: $total, hasMore: $hasMore, loadingMore: $loadingMore, moreError: $moreError)';
}


}

/// @nodoc
abstract mixin class _$PagesCopyWith<T,$Res> implements $PagesCopyWith<T, $Res> {
  factory _$PagesCopyWith(_Pages<T> value, $Res Function(_Pages<T>) _then) = __$PagesCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int? total, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class __$PagesCopyWithImpl<T,$Res>
    implements _$PagesCopyWith<T, $Res> {
  __$PagesCopyWithImpl(this._self, this._then);

  final _Pages<T> _self;
  final $Res Function(_Pages<T>) _then;

/// Create a copy of Pages
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = freezed,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(_Pages<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}


}

// dart format on
