// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_suggestions_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Suggestions {

/// The trimmed text the [results] (or the request in flight) are for.
 String get query;/// The last answer; kept while the next one loads, so the list does not
/// jump on every keystroke. Null before the first answer.
 SearchResults? get results;/// A request is waiting for its debounce or the server.
 bool get loading;/// Why the last request failed; null after a good answer.
 Object? get error;
/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuggestionsCopyWith<Suggestions> get copyWith => _$SuggestionsCopyWithImpl<Suggestions>(this as Suggestions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Suggestions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Suggestions&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.results, _this.results) || other.results == _this.results)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as Suggestions;
  return Object.hash(runtimeType,_this.query,_this.results,_this.loading,const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as Suggestions;
  return 'Suggestions(query: ${_this.query}, results: ${_this.results}, loading: ${_this.loading}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SuggestionsCopyWith<$Res>  {
  factory $SuggestionsCopyWith(Suggestions value, $Res Function(Suggestions) _then) = _$SuggestionsCopyWithImpl;
@useResult
$Res call({
 String query, SearchResults? results, bool loading, Object? error
});


$SearchResultsCopyWith<$Res>? get results;

}
/// @nodoc
class _$SuggestionsCopyWithImpl<$Res>
    implements $SuggestionsCopyWith<$Res> {
  _$SuggestionsCopyWithImpl(this._self, this._then);

  final Suggestions _self;
  final $Res Function(Suggestions) _then;

/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? results = freezed,Object? loading = null,Object? error = freezed,}) {
  return _then(Suggestions(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as SearchResults?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error ,
  ));
}
/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchResultsCopyWith<$Res>? get results {
    if (_self.results == null) {
    return null;
  }

  return $SearchResultsCopyWith<$Res>(_self.results!, (value) {
    return _then(_self.copyWith(results: value));
  });
}
}


/// Adds pattern-matching-related methods to [Suggestions].
extension SuggestionsPatterns on Suggestions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Suggestions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Suggestions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Suggestions value)  $default,){
final _that = this;
switch (_that) {
case _Suggestions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Suggestions value)?  $default,){
final _that = this;
switch (_that) {
case _Suggestions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  SearchResults? results,  bool loading,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Suggestions() when $default != null:
return $default(_that.query,_that.results,_that.loading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  SearchResults? results,  bool loading,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _Suggestions():
return $default(_that.query,_that.results,_that.loading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  SearchResults? results,  bool loading,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _Suggestions() when $default != null:
return $default(_that.query,_that.results,_that.loading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Suggestions implements Suggestions {
  const _Suggestions({this.query = '', this.results, this.loading = false, this.error});
  

/// The trimmed text the [results] (or the request in flight) are for.
@override@JsonKey() final  String query;
/// The last answer; kept while the next one loads, so the list does not
/// jump on every keystroke. Null before the first answer.
@override final  SearchResults? results;
/// A request is waiting for its debounce or the server.
@override@JsonKey() final  bool loading;
/// Why the last request failed; null after a good answer.
@override final  Object? error;

/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuggestionsCopyWith<_Suggestions> get copyWith => __$SuggestionsCopyWithImpl<_Suggestions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Suggestions&&(identical(other.query, query) || other.query == query)&&(identical(other.results, results) || other.results == results)&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,results,loading,const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'Suggestions(query: $query, results: $results, loading: $loading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SuggestionsCopyWith<$Res> implements $SuggestionsCopyWith<$Res> {
  factory _$SuggestionsCopyWith(_Suggestions value, $Res Function(_Suggestions) _then) = __$SuggestionsCopyWithImpl;
@override @useResult
$Res call({
 String query, SearchResults? results, bool loading, Object? error
});


@override $SearchResultsCopyWith<$Res>? get results;

}
/// @nodoc
class __$SuggestionsCopyWithImpl<$Res>
    implements _$SuggestionsCopyWith<$Res> {
  __$SuggestionsCopyWithImpl(this._self, this._then);

  final _Suggestions _self;
  final $Res Function(_Suggestions) _then;

/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? results = freezed,Object? loading = null,Object? error = freezed,}) {
  return _then(_Suggestions(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as SearchResults?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error ,
  ));
}

/// Create a copy of Suggestions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchResultsCopyWith<$Res>? get results {
    if (_self.results == null) {
    return null;
  }

  return $SearchResultsCopyWith<$Res>(_self.results!, (value) {
    return _then(_self.copyWith(results: value));
  });
}
}

// dart format on
