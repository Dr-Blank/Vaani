// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listening_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionPages {

 List<ListeningSession> get sessions; bool get hasMore; bool get loadingMore;/// Why the last page failed; the pages before it stay.
 Object? get moreError;
/// Create a copy of SessionPages
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionPagesCopyWith<SessionPages> get copyWith => _$SessionPagesCopyWithImpl<SessionPages>(this as SessionPages, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionPages;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionPages&&const DeepCollectionEquality().equals(other.sessions, _this.sessions)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&const DeepCollectionEquality().equals(other.moreError, _this.moreError));
}


@override
int get hashCode {
  final _this = this as SessionPages;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sessions),_this.hasMore,_this.loadingMore,const DeepCollectionEquality().hash(_this.moreError));
}

@override
String toString() {
  final _this = this as SessionPages;
  return 'SessionPages(sessions: ${_this.sessions}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, moreError: ${_this.moreError})';
}


}

/// @nodoc
abstract mixin class $SessionPagesCopyWith<$Res>  {
  factory $SessionPagesCopyWith(SessionPages value, $Res Function(SessionPages) _then) = _$SessionPagesCopyWithImpl;
@useResult
$Res call({
 List<ListeningSession> sessions, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class _$SessionPagesCopyWithImpl<$Res>
    implements $SessionPagesCopyWith<$Res> {
  _$SessionPagesCopyWithImpl(this._self, this._then);

  final SessionPages _self;
  final $Res Function(SessionPages) _then;

/// Create a copy of SessionPages
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = null,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(SessionPages(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionPages].
extension SessionPagesPatterns on SessionPages {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionPages value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionPages() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionPages value)  $default,){
final _that = this;
switch (_that) {
case _SessionPages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionPages value)?  $default,){
final _that = this;
switch (_that) {
case _SessionPages() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ListeningSession> sessions,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionPages() when $default != null:
return $default(_that.sessions,_that.hasMore,_that.loadingMore,_that.moreError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ListeningSession> sessions,  bool hasMore,  bool loadingMore,  Object? moreError)  $default,) {final _that = this;
switch (_that) {
case _SessionPages():
return $default(_that.sessions,_that.hasMore,_that.loadingMore,_that.moreError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ListeningSession> sessions,  bool hasMore,  bool loadingMore,  Object? moreError)?  $default,) {final _that = this;
switch (_that) {
case _SessionPages() when $default != null:
return $default(_that.sessions,_that.hasMore,_that.loadingMore,_that.moreError);case _:
  return null;

}
}

}

/// @nodoc


class _SessionPages implements SessionPages {
  const _SessionPages({required  List<ListeningSession> sessions, required this.hasMore, this.loadingMore = false, this.moreError}): _sessions = sessions;
  

 final  List<ListeningSession> _sessions;
@override List<ListeningSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

@override final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
/// Why the last page failed; the pages before it stay.
@override final  Object? moreError;

/// Create a copy of SessionPages
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionPagesCopyWith<_SessionPages> get copyWith => __$SessionPagesCopyWithImpl<_SessionPages>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionPages&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&const DeepCollectionEquality().equals(other.moreError, moreError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sessions),hasMore,loadingMore,const DeepCollectionEquality().hash(moreError));
}

@override
String toString() {
    return 'SessionPages(sessions: $sessions, hasMore: $hasMore, loadingMore: $loadingMore, moreError: $moreError)';
}


}

/// @nodoc
abstract mixin class _$SessionPagesCopyWith<$Res> implements $SessionPagesCopyWith<$Res> {
  factory _$SessionPagesCopyWith(_SessionPages value, $Res Function(_SessionPages) _then) = __$SessionPagesCopyWithImpl;
@override @useResult
$Res call({
 List<ListeningSession> sessions, bool hasMore, bool loadingMore, Object? moreError
});




}
/// @nodoc
class __$SessionPagesCopyWithImpl<$Res>
    implements _$SessionPagesCopyWith<$Res> {
  __$SessionPagesCopyWithImpl(this._self, this._then);

  final _SessionPages _self;
  final $Res Function(_SessionPages) _then;

/// Create a copy of SessionPages
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = null,Object? hasMore = null,Object? loadingMore = null,Object? moreError = freezed,}) {
  return _then(_SessionPages(
sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,moreError: freezed == moreError ? _self.moreError : moreError ,
  ));
}


}

// dart format on
