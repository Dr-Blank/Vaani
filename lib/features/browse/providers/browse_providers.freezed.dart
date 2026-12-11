// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'browse_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BrowsePages {

 List<ItemSummary> get items;/// Null when the backend does not count.
 int? get total; bool get hasMore; bool get loadingMore;/// Why the last page failed; the pages before it stay.
 Object? get moreError;
/// Create a copy of BrowsePages
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrowsePagesCopyWith<BrowsePages> get copyWith => _$BrowsePagesCopyWithImpl<BrowsePages>(this as BrowsePages, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BrowsePages;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrowsePages&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&const DeepCollectionEquality().equals(other.moreError, _this.moreError));
}


@override
int get hashCode {
  final _this = this as BrowsePages;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.hasMore,_this.loadingMore,const DeepCollectionEquality().hash(_this.moreError));
}

@override
String toString() {
  final _this = this as BrowsePages;
  return 'BrowsePages(items: ${_this.items}, total: ${_this.total}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, moreError: ${_this.moreError})';
}


}

/// @nodoc
abstract mixin class $BrowsePagesCopyWith<$Res>  {
  factory $BrowsePagesCopyWith(BrowsePages value, $Res Function(BrowsePages) _then) = _$BrowsePagesCopyWithImpl;
@useResult
$Res call({
 List<ItemSummary> items, int? total, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class _$BrowsePagesCopyWithImpl<$Res>
    implements $BrowsePagesCopyWith<$Res> {
  _$BrowsePagesCopyWithImpl(this._self, this._then);

  final BrowsePages _self;
  final $Res Function(BrowsePages) _then;

/// Create a copy of BrowsePages
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = freezed,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(BrowsePages(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}

}


/// Adds pattern-matching-related methods to [BrowsePages].
extension BrowsePagesPatterns on BrowsePages {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrowsePages value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrowsePages() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrowsePages value)  $default,){
final _that = this;
switch (_that) {
case _BrowsePages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrowsePages value)?  $default,){
final _that = this;
switch (_that) {
case _BrowsePages() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemSummary> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrowsePages() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemSummary> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)  $default,) {final _that = this;
switch (_that) {
case _BrowsePages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemSummary> items,  int? total,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,) {final _that = this;
switch (_that) {
case _BrowsePages() when $default != null:
return $default(_that.items,_that.total,_that.hasMore,_that.loadingMore,_that.moreError);case _:
  return null;

}
}

}

/// @nodoc


class _BrowsePages implements BrowsePages {
  const _BrowsePages({required  List<ItemSummary> items, required this.total, required this.hasMore, this.loadingMore = false, this.moreError}): _items = items;
  

 final  List<ItemSummary> _items;
@override List<ItemSummary> get items {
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

/// Create a copy of BrowsePages
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrowsePagesCopyWith<_BrowsePages> get copyWith => __$BrowsePagesCopyWithImpl<_BrowsePages>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrowsePages&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&const DeepCollectionEquality().equals(other.moreError, moreError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,hasMore,loadingMore,const DeepCollectionEquality().hash(moreError));
}

@override
String toString() {
    return 'BrowsePages(items: $items, total: $total, hasMore: $hasMore, loadingMore: $loadingMore, moreError: $moreError)';
}


}

/// @nodoc
abstract mixin class _$BrowsePagesCopyWith<$Res> implements $BrowsePagesCopyWith<$Res> {
  factory _$BrowsePagesCopyWith(_BrowsePages value, $Res Function(_BrowsePages) _then) = __$BrowsePagesCopyWithImpl;
@override @useResult
$Res call({
 List<ItemSummary> items, int? total, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class __$BrowsePagesCopyWithImpl<$Res>
    implements _$BrowsePagesCopyWith<$Res> {
  __$BrowsePagesCopyWithImpl(this._self, this._then);

  final _BrowsePages _self;
  final $Res Function(_BrowsePages) _then;

/// Create a copy of BrowsePages
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = freezed,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(_BrowsePages(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}


}

// dart format on
