// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ItemFilter _$ItemFilterFromJson(
  Map<String, dynamic> json
) {
        switch (json['by']) {
                  case 'author':
          return AuthorFilter.fromJson(
            json
          );
                case 'series':
          return SeriesFilter.fromJson(
            json
          );
                case 'narrator':
          return NarratorFilter.fromJson(
            json
          );
                case 'genre':
          return GenreFilter.fromJson(
            json
          );
                case 'tag':
          return TagFilter.fromJson(
            json
          );
                case 'language':
          return LanguageFilter.fromJson(
            json
          );
                case 'publisher':
          return PublisherFilter.fromJson(
            json
          );
                case 'progress':
          return ProgressFilter.fromJson(
            json
          );
                case 'issues':
          return IssuesFilter.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'by',
  'ItemFilter',
  'Invalid union type "${json['by']}"!'
);
        }
      
}

/// @nodoc
mixin _$ItemFilter {



  /// Serializes this ItemFilter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemFilter);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemFilter()';
}


}

/// @nodoc
class $ItemFilterCopyWith<$Res>  {
$ItemFilterCopyWith(ItemFilter _, $Res Function(ItemFilter) __);
}


/// Adds pattern-matching-related methods to [ItemFilter].
extension ItemFilterPatterns on ItemFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthorFilter value)?  author,TResult Function( SeriesFilter value)?  series,TResult Function( NarratorFilter value)?  narrator,TResult Function( GenreFilter value)?  genre,TResult Function( TagFilter value)?  tag,TResult Function( LanguageFilter value)?  language,TResult Function( PublisherFilter value)?  publisher,TResult Function( ProgressFilter value)?  progress,TResult Function( IssuesFilter value)?  issues,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthorFilter() when author != null:
return author(_that);case SeriesFilter() when series != null:
return series(_that);case NarratorFilter() when narrator != null:
return narrator(_that);case GenreFilter() when genre != null:
return genre(_that);case TagFilter() when tag != null:
return tag(_that);case LanguageFilter() when language != null:
return language(_that);case PublisherFilter() when publisher != null:
return publisher(_that);case ProgressFilter() when progress != null:
return progress(_that);case IssuesFilter() when issues != null:
return issues(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthorFilter value)  author,required TResult Function( SeriesFilter value)  series,required TResult Function( NarratorFilter value)  narrator,required TResult Function( GenreFilter value)  genre,required TResult Function( TagFilter value)  tag,required TResult Function( LanguageFilter value)  language,required TResult Function( PublisherFilter value)  publisher,required TResult Function( ProgressFilter value)  progress,required TResult Function( IssuesFilter value)  issues,}){
final _that = this;
switch (_that) {
case AuthorFilter():
return author(_that);case SeriesFilter():
return series(_that);case NarratorFilter():
return narrator(_that);case GenreFilter():
return genre(_that);case TagFilter():
return tag(_that);case LanguageFilter():
return language(_that);case PublisherFilter():
return publisher(_that);case ProgressFilter():
return progress(_that);case IssuesFilter():
return issues(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthorFilter value)?  author,TResult? Function( SeriesFilter value)?  series,TResult? Function( NarratorFilter value)?  narrator,TResult? Function( GenreFilter value)?  genre,TResult? Function( TagFilter value)?  tag,TResult? Function( LanguageFilter value)?  language,TResult? Function( PublisherFilter value)?  publisher,TResult? Function( ProgressFilter value)?  progress,TResult? Function( IssuesFilter value)?  issues,}){
final _that = this;
switch (_that) {
case AuthorFilter() when author != null:
return author(_that);case SeriesFilter() when series != null:
return series(_that);case NarratorFilter() when narrator != null:
return narrator(_that);case GenreFilter() when genre != null:
return genre(_that);case TagFilter() when tag != null:
return tag(_that);case LanguageFilter() when language != null:
return language(_that);case PublisherFilter() when publisher != null:
return publisher(_that);case ProgressFilter() when progress != null:
return progress(_that);case IssuesFilter() when issues != null:
return issues(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AuthorRef author)?  author,TResult Function( SeriesRef series)?  series,TResult Function( String name)?  narrator,TResult Function( String name)?  genre,TResult Function( String name)?  tag,TResult Function( String name)?  language,TResult Function( String name)?  publisher,TResult Function( ProgressState state)?  progress,TResult Function()?  issues,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthorFilter() when author != null:
return author(_that.author);case SeriesFilter() when series != null:
return series(_that.series);case NarratorFilter() when narrator != null:
return narrator(_that.name);case GenreFilter() when genre != null:
return genre(_that.name);case TagFilter() when tag != null:
return tag(_that.name);case LanguageFilter() when language != null:
return language(_that.name);case PublisherFilter() when publisher != null:
return publisher(_that.name);case ProgressFilter() when progress != null:
return progress(_that.state);case IssuesFilter() when issues != null:
return issues();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AuthorRef author)  author,required TResult Function( SeriesRef series)  series,required TResult Function( String name)  narrator,required TResult Function( String name)  genre,required TResult Function( String name)  tag,required TResult Function( String name)  language,required TResult Function( String name)  publisher,required TResult Function( ProgressState state)  progress,required TResult Function()  issues,}) {final _that = this;
switch (_that) {
case AuthorFilter():
return author(_that.author);case SeriesFilter():
return series(_that.series);case NarratorFilter():
return narrator(_that.name);case GenreFilter():
return genre(_that.name);case TagFilter():
return tag(_that.name);case LanguageFilter():
return language(_that.name);case PublisherFilter():
return publisher(_that.name);case ProgressFilter():
return progress(_that.state);case IssuesFilter():
return issues();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AuthorRef author)?  author,TResult? Function( SeriesRef series)?  series,TResult? Function( String name)?  narrator,TResult? Function( String name)?  genre,TResult? Function( String name)?  tag,TResult? Function( String name)?  language,TResult? Function( String name)?  publisher,TResult? Function( ProgressState state)?  progress,TResult? Function()?  issues,}) {final _that = this;
switch (_that) {
case AuthorFilter() when author != null:
return author(_that.author);case SeriesFilter() when series != null:
return series(_that.series);case NarratorFilter() when narrator != null:
return narrator(_that.name);case GenreFilter() when genre != null:
return genre(_that.name);case TagFilter() when tag != null:
return tag(_that.name);case LanguageFilter() when language != null:
return language(_that.name);case PublisherFilter() when publisher != null:
return publisher(_that.name);case ProgressFilter() when progress != null:
return progress(_that.state);case IssuesFilter() when issues != null:
return issues();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class AuthorFilter implements ItemFilter {
  const AuthorFilter(this.author, { String? $type}): $type = $type ?? 'author';
  factory AuthorFilter.fromJson(Map<String, dynamic> json) => _$AuthorFilterFromJson(json);

 final  AuthorRef author;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorFilterCopyWith<AuthorFilter> get copyWith => _$AuthorFilterCopyWithImpl<AuthorFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorFilter&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,author);
}

@override
String toString() {
    return 'ItemFilter.author(author: $author)';
}


}

/// @nodoc
abstract mixin class $AuthorFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $AuthorFilterCopyWith(AuthorFilter value, $Res Function(AuthorFilter) _then) = _$AuthorFilterCopyWithImpl;
@useResult
$Res call({
 AuthorRef author
});


$AuthorRefCopyWith<$Res> get author;

}
/// @nodoc
class _$AuthorFilterCopyWithImpl<$Res>
    implements $AuthorFilterCopyWith<$Res> {
  _$AuthorFilterCopyWithImpl(this._self, this._then);

  final AuthorFilter _self;
  final $Res Function(AuthorFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? author = null,}) {
  return _then(AuthorFilter(
null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as AuthorRef,
  ));
}

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthorRefCopyWith<$Res> get author {
  
  return $AuthorRefCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class SeriesFilter implements ItemFilter {
  const SeriesFilter(this.series, { String? $type}): $type = $type ?? 'series';
  factory SeriesFilter.fromJson(Map<String, dynamic> json) => _$SeriesFilterFromJson(json);

 final  SeriesRef series;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesFilterCopyWith<SeriesFilter> get copyWith => _$SeriesFilterCopyWithImpl<SeriesFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesFilter&&(identical(other.series, series) || other.series == series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series);
}

@override
String toString() {
    return 'ItemFilter.series(series: $series)';
}


}

/// @nodoc
abstract mixin class $SeriesFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $SeriesFilterCopyWith(SeriesFilter value, $Res Function(SeriesFilter) _then) = _$SeriesFilterCopyWithImpl;
@useResult
$Res call({
 SeriesRef series
});


$SeriesRefCopyWith<$Res> get series;

}
/// @nodoc
class _$SeriesFilterCopyWithImpl<$Res>
    implements $SeriesFilterCopyWith<$Res> {
  _$SeriesFilterCopyWithImpl(this._self, this._then);

  final SeriesFilter _self;
  final $Res Function(SeriesFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? series = null,}) {
  return _then(SeriesFilter(
null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as SeriesRef,
  ));
}

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesRefCopyWith<$Res> get series {
  
  return $SeriesRefCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class NarratorFilter implements ItemFilter {
  const NarratorFilter(this.name, { String? $type}): $type = $type ?? 'narrator';
  factory NarratorFilter.fromJson(Map<String, dynamic> json) => _$NarratorFilterFromJson(json);

 final  String name;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarratorFilterCopyWith<NarratorFilter> get copyWith => _$NarratorFilterCopyWithImpl<NarratorFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NarratorFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NarratorFilter&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemFilter.narrator(name: $name)';
}


}

/// @nodoc
abstract mixin class $NarratorFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $NarratorFilterCopyWith(NarratorFilter value, $Res Function(NarratorFilter) _then) = _$NarratorFilterCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$NarratorFilterCopyWithImpl<$Res>
    implements $NarratorFilterCopyWith<$Res> {
  _$NarratorFilterCopyWithImpl(this._self, this._then);

  final NarratorFilter _self;
  final $Res Function(NarratorFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(NarratorFilter(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GenreFilter implements ItemFilter {
  const GenreFilter(this.name, { String? $type}): $type = $type ?? 'genre';
  factory GenreFilter.fromJson(Map<String, dynamic> json) => _$GenreFilterFromJson(json);

 final  String name;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenreFilterCopyWith<GenreFilter> get copyWith => _$GenreFilterCopyWithImpl<GenreFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenreFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GenreFilter&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemFilter.genre(name: $name)';
}


}

/// @nodoc
abstract mixin class $GenreFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $GenreFilterCopyWith(GenreFilter value, $Res Function(GenreFilter) _then) = _$GenreFilterCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$GenreFilterCopyWithImpl<$Res>
    implements $GenreFilterCopyWith<$Res> {
  _$GenreFilterCopyWithImpl(this._self, this._then);

  final GenreFilter _self;
  final $Res Function(GenreFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(GenreFilter(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class TagFilter implements ItemFilter {
  const TagFilter(this.name, { String? $type}): $type = $type ?? 'tag';
  factory TagFilter.fromJson(Map<String, dynamic> json) => _$TagFilterFromJson(json);

 final  String name;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagFilterCopyWith<TagFilter> get copyWith => _$TagFilterCopyWithImpl<TagFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TagFilter&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemFilter.tag(name: $name)';
}


}

/// @nodoc
abstract mixin class $TagFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $TagFilterCopyWith(TagFilter value, $Res Function(TagFilter) _then) = _$TagFilterCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$TagFilterCopyWithImpl<$Res>
    implements $TagFilterCopyWith<$Res> {
  _$TagFilterCopyWithImpl(this._self, this._then);

  final TagFilter _self;
  final $Res Function(TagFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(TagFilter(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class LanguageFilter implements ItemFilter {
  const LanguageFilter(this.name, { String? $type}): $type = $type ?? 'language';
  factory LanguageFilter.fromJson(Map<String, dynamic> json) => _$LanguageFilterFromJson(json);

 final  String name;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageFilterCopyWith<LanguageFilter> get copyWith => _$LanguageFilterCopyWithImpl<LanguageFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageFilter&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemFilter.language(name: $name)';
}


}

/// @nodoc
abstract mixin class $LanguageFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $LanguageFilterCopyWith(LanguageFilter value, $Res Function(LanguageFilter) _then) = _$LanguageFilterCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$LanguageFilterCopyWithImpl<$Res>
    implements $LanguageFilterCopyWith<$Res> {
  _$LanguageFilterCopyWithImpl(this._self, this._then);

  final LanguageFilter _self;
  final $Res Function(LanguageFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(LanguageFilter(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class PublisherFilter implements ItemFilter {
  const PublisherFilter(this.name, { String? $type}): $type = $type ?? 'publisher';
  factory PublisherFilter.fromJson(Map<String, dynamic> json) => _$PublisherFilterFromJson(json);

 final  String name;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublisherFilterCopyWith<PublisherFilter> get copyWith => _$PublisherFilterCopyWithImpl<PublisherFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublisherFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PublisherFilter&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ItemFilter.publisher(name: $name)';
}


}

/// @nodoc
abstract mixin class $PublisherFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $PublisherFilterCopyWith(PublisherFilter value, $Res Function(PublisherFilter) _then) = _$PublisherFilterCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$PublisherFilterCopyWithImpl<$Res>
    implements $PublisherFilterCopyWith<$Res> {
  _$PublisherFilterCopyWithImpl(this._self, this._then);

  final PublisherFilter _self;
  final $Res Function(PublisherFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(PublisherFilter(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ProgressFilter implements ItemFilter {
  const ProgressFilter(this.state, { String? $type}): $type = $type ?? 'progress';
  factory ProgressFilter.fromJson(Map<String, dynamic> json) => _$ProgressFilterFromJson(json);

 final  ProgressState state;

@JsonKey(name: 'by')
final String $type;


/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressFilterCopyWith<ProgressFilter> get copyWith => _$ProgressFilterCopyWithImpl<ProgressFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressFilter&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state);
}

@override
String toString() {
    return 'ItemFilter.progress(state: $state)';
}


}

/// @nodoc
abstract mixin class $ProgressFilterCopyWith<$Res> implements $ItemFilterCopyWith<$Res> {
  factory $ProgressFilterCopyWith(ProgressFilter value, $Res Function(ProgressFilter) _then) = _$ProgressFilterCopyWithImpl;
@useResult
$Res call({
 ProgressState state
});




}
/// @nodoc
class _$ProgressFilterCopyWithImpl<$Res>
    implements $ProgressFilterCopyWith<$Res> {
  _$ProgressFilterCopyWithImpl(this._self, this._then);

  final ProgressFilter _self;
  final $Res Function(ProgressFilter) _then;

/// Create a copy of ItemFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? state = null,}) {
  return _then(ProgressFilter(
null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ProgressState,
  ));
}


}

/// @nodoc
@JsonSerializable()

class IssuesFilter implements ItemFilter {
  const IssuesFilter({ String? $type}): $type = $type ?? 'issues';
  factory IssuesFilter.fromJson(Map<String, dynamic> json) => _$IssuesFilterFromJson(json);



@JsonKey(name: 'by')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$IssuesFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuesFilter);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemFilter.issues()';
}


}





/// @nodoc
mixin _$ItemSort {

 SortField get field; bool get descending;
/// Create a copy of ItemSort
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSortCopyWith<ItemSort> get copyWith => _$ItemSortCopyWithImpl<ItemSort>(this as ItemSort, _$identity);

  /// Serializes this ItemSort to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemSort;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSort&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.descending, _this.descending) || other.descending == _this.descending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemSort;
  return Object.hash(runtimeType,_this.field,_this.descending);
}

@override
String toString() {
  final _this = this as ItemSort;
  return 'ItemSort(field: ${_this.field}, descending: ${_this.descending})';
}


}

/// @nodoc
abstract mixin class $ItemSortCopyWith<$Res>  {
  factory $ItemSortCopyWith(ItemSort value, $Res Function(ItemSort) _then) = _$ItemSortCopyWithImpl;
@useResult
$Res call({
 SortField field, bool descending
});




}
/// @nodoc
class _$ItemSortCopyWithImpl<$Res>
    implements $ItemSortCopyWith<$Res> {
  _$ItemSortCopyWithImpl(this._self, this._then);

  final ItemSort _self;
  final $Res Function(ItemSort) _then;

/// Create a copy of ItemSort
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = null,Object? descending = null,}) {
  return _then(ItemSort(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as SortField,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemSort].
extension ItemSortPatterns on ItemSort {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSort value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSort() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSort value)  $default,){
final _that = this;
switch (_that) {
case _ItemSort():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSort value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSort() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SortField field,  bool descending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSort() when $default != null:
return $default(_that.field,_that.descending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SortField field,  bool descending)  $default,) {final _that = this;
switch (_that) {
case _ItemSort():
return $default(_that.field,_that.descending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SortField field,  bool descending)?  $default,) {final _that = this;
switch (_that) {
case _ItemSort() when $default != null:
return $default(_that.field,_that.descending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemSort implements ItemSort {
  const _ItemSort({required this.field, this.descending = false});
  factory _ItemSort.fromJson(Map<String, dynamic> json) => _$ItemSortFromJson(json);

@override final  SortField field;
@override@JsonKey() final  bool descending;

/// Create a copy of ItemSort
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSortCopyWith<_ItemSort> get copyWith => __$ItemSortCopyWithImpl<_ItemSort>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemSortToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSort&&(identical(other.field, field) || other.field == field)&&(identical(other.descending, descending) || other.descending == descending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field,descending);
}

@override
String toString() {
    return 'ItemSort(field: $field, descending: $descending)';
}


}

/// @nodoc
abstract mixin class _$ItemSortCopyWith<$Res> implements $ItemSortCopyWith<$Res> {
  factory _$ItemSortCopyWith(_ItemSort value, $Res Function(_ItemSort) _then) = __$ItemSortCopyWithImpl;
@override @useResult
$Res call({
 SortField field, bool descending
});




}
/// @nodoc
class __$ItemSortCopyWithImpl<$Res>
    implements _$ItemSortCopyWith<$Res> {
  __$ItemSortCopyWithImpl(this._self, this._then);

  final _ItemSort _self;
  final $Res Function(_ItemSort) _then;

/// Create a copy of ItemSort
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = null,Object? descending = null,}) {
  return _then(_ItemSort(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as SortField,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ItemQuery {

 LibraryId get libraryId; ItemFilter? get filter; ItemSort get sort;/// Zero-based.
 int get page; int get limit; bool get collapseSeries;
/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemQueryCopyWith<ItemQuery> get copyWith => _$ItemQueryCopyWithImpl<ItemQuery>(this as ItemQuery, _$identity);

  /// Serializes this ItemQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemQuery&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.collapseSeries, _this.collapseSeries) || other.collapseSeries == _this.collapseSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemQuery;
  return Object.hash(runtimeType,_this.libraryId,_this.filter,_this.sort,_this.page,_this.limit,_this.collapseSeries);
}

@override
String toString() {
  final _this = this as ItemQuery;
  return 'ItemQuery(libraryId: ${_this.libraryId}, filter: ${_this.filter}, sort: ${_this.sort}, page: ${_this.page}, limit: ${_this.limit}, collapseSeries: ${_this.collapseSeries})';
}


}

/// @nodoc
abstract mixin class $ItemQueryCopyWith<$Res>  {
  factory $ItemQueryCopyWith(ItemQuery value, $Res Function(ItemQuery) _then) = _$ItemQueryCopyWithImpl;
@useResult
$Res call({
 LibraryId libraryId, ItemFilter? filter, ItemSort sort, int page, int limit, bool collapseSeries
});


$ItemFilterCopyWith<$Res>? get filter;$ItemSortCopyWith<$Res> get sort;

}
/// @nodoc
class _$ItemQueryCopyWithImpl<$Res>
    implements $ItemQueryCopyWith<$Res> {
  _$ItemQueryCopyWithImpl(this._self, this._then);

  final ItemQuery _self;
  final $Res Function(ItemQuery) _then;

/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = null,Object? filter = freezed,Object? sort = null,Object? page = null,Object? limit = null,Object? collapseSeries = null,}) {
  return _then(ItemQuery(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ItemFilter?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ItemSort,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $ItemFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSortCopyWith<$Res> get sort {
  
  return $ItemSortCopyWith<$Res>(_self.sort, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemQuery].
extension ItemQueryPatterns on ItemQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemQuery value)  $default,){
final _that = this;
switch (_that) {
case _ItemQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ItemQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryId libraryId,  ItemFilter? filter,  ItemSort sort,  int page,  int limit,  bool collapseSeries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemQuery() when $default != null:
return $default(_that.libraryId,_that.filter,_that.sort,_that.page,_that.limit,_that.collapseSeries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryId libraryId,  ItemFilter? filter,  ItemSort sort,  int page,  int limit,  bool collapseSeries)  $default,) {final _that = this;
switch (_that) {
case _ItemQuery():
return $default(_that.libraryId,_that.filter,_that.sort,_that.page,_that.limit,_that.collapseSeries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryId libraryId,  ItemFilter? filter,  ItemSort sort,  int page,  int limit,  bool collapseSeries)?  $default,) {final _that = this;
switch (_that) {
case _ItemQuery() when $default != null:
return $default(_that.libraryId,_that.filter,_that.sort,_that.page,_that.limit,_that.collapseSeries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemQuery implements ItemQuery {
  const _ItemQuery({required this.libraryId, this.filter, this.sort = const ItemSort(field: SortField.title), this.page = 0, this.limit = 50, this.collapseSeries = false});
  factory _ItemQuery.fromJson(Map<String, dynamic> json) => _$ItemQueryFromJson(json);

@override final  LibraryId libraryId;
@override final  ItemFilter? filter;
@override@JsonKey() final  ItemSort sort;
/// Zero-based.
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;
@override@JsonKey() final  bool collapseSeries;

/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemQueryCopyWith<_ItemQuery> get copyWith => __$ItemQueryCopyWithImpl<_ItemQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemQuery&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.collapseSeries, collapseSeries) || other.collapseSeries == collapseSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,filter,sort,page,limit,collapseSeries);
}

@override
String toString() {
    return 'ItemQuery(libraryId: $libraryId, filter: $filter, sort: $sort, page: $page, limit: $limit, collapseSeries: $collapseSeries)';
}


}

/// @nodoc
abstract mixin class _$ItemQueryCopyWith<$Res> implements $ItemQueryCopyWith<$Res> {
  factory _$ItemQueryCopyWith(_ItemQuery value, $Res Function(_ItemQuery) _then) = __$ItemQueryCopyWithImpl;
@override @useResult
$Res call({
 LibraryId libraryId, ItemFilter? filter, ItemSort sort, int page, int limit, bool collapseSeries
});


@override $ItemFilterCopyWith<$Res>? get filter;@override $ItemSortCopyWith<$Res> get sort;

}
/// @nodoc
class __$ItemQueryCopyWithImpl<$Res>
    implements _$ItemQueryCopyWith<$Res> {
  __$ItemQueryCopyWithImpl(this._self, this._then);

  final _ItemQuery _self;
  final $Res Function(_ItemQuery) _then;

/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = null,Object? filter = freezed,Object? sort = null,Object? page = null,Object? limit = null,Object? collapseSeries = null,}) {
  return _then(_ItemQuery(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ItemFilter?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ItemSort,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $ItemFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of ItemQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSortCopyWith<$Res> get sort {
  
  return $ItemSortCopyWith<$Res>(_self.sort, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// @nodoc
mixin _$Paged<T> {

 List<T> get items; int get page; int get limit; int? get total;
/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagedCopyWith<T, Paged<T>> get copyWith => _$PagedCopyWithImpl<T, Paged<T>>(this as Paged<T>, _$identity);

  /// Serializes this Paged to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  final _this = this as Paged<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Paged<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Paged<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.limit,_this.total);
}

@override
String toString() {
  final _this = this as Paged<T>;
  return 'Paged<$T>(items: ${_this.items}, page: ${_this.page}, limit: ${_this.limit}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PagedCopyWith<T,$Res>  {
  factory $PagedCopyWith(Paged<T> value, $Res Function(Paged<T>) _then) = _$PagedCopyWithImpl;
@useResult
$Res call({
 List<T> items, int page, int limit, int? total
});




}
/// @nodoc
class _$PagedCopyWithImpl<T,$Res>
    implements $PagedCopyWith<T, $Res> {
  _$PagedCopyWithImpl(this._self, this._then);

  final Paged<T> _self;
  final $Res Function(Paged<T>) _then;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? limit = null,Object? total = freezed,}) {
  return _then(Paged(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Paged].
extension PagedPatterns<T> on Paged<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Paged<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Paged() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Paged<T> value)  $default,){
final _that = this;
switch (_that) {
case _Paged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Paged<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Paged() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int page,  int limit,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Paged() when $default != null:
return $default(_that.items,_that.page,_that.limit,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int page,  int limit,  int? total)  $default,) {final _that = this;
switch (_that) {
case _Paged():
return $default(_that.items,_that.page,_that.limit,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int page,  int limit,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _Paged() when $default != null:
return $default(_that.items,_that.page,_that.limit,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _Paged<T> extends Paged<T> {
  const _Paged({required  List<T> items, required this.page, required this.limit, this.total}): _items = items,super._();
  factory _Paged.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PagedFromJson(json,fromJsonT);

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  int limit;
@override final  int? total;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagedCopyWith<T, _Paged<T>> get copyWith => __$PagedCopyWithImpl<T, _Paged<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PagedToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Paged<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,limit,total);
}

@override
String toString() {
    return 'Paged<$T>(items: $items, page: $page, limit: $limit, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PagedCopyWith<T,$Res> implements $PagedCopyWith<T, $Res> {
  factory _$PagedCopyWith(_Paged<T> value, $Res Function(_Paged<T>) _then) = __$PagedCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int page, int limit, int? total
});




}
/// @nodoc
class __$PagedCopyWithImpl<T,$Res>
    implements _$PagedCopyWith<T, $Res> {
  __$PagedCopyWithImpl(this._self, this._then);

  final _Paged<T> _self;
  final $Res Function(_Paged<T>) _then;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? limit = null,Object? total = freezed,}) {
  return _then(_Paged<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SearchResults {

 List<BookSummary> get books; List<PodcastSummary> get podcasts; List<Author> get authors; List<SeriesDetail> get series; List<Narrator> get narrators; List<String> get tags; List<String> get genres;
/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultsCopyWith<SearchResults> get copyWith => _$SearchResultsCopyWithImpl<SearchResults>(this as SearchResults, _$identity);

  /// Serializes this SearchResults to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SearchResults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResults&&const DeepCollectionEquality().equals(other.books, _this.books)&&const DeepCollectionEquality().equals(other.podcasts, _this.podcasts)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.genres, _this.genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SearchResults;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.books),const DeepCollectionEquality().hash(_this.podcasts),const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.genres));
}

@override
String toString() {
  final _this = this as SearchResults;
  return 'SearchResults(books: ${_this.books}, podcasts: ${_this.podcasts}, authors: ${_this.authors}, series: ${_this.series}, narrators: ${_this.narrators}, tags: ${_this.tags}, genres: ${_this.genres})';
}


}

/// @nodoc
abstract mixin class $SearchResultsCopyWith<$Res>  {
  factory $SearchResultsCopyWith(SearchResults value, $Res Function(SearchResults) _then) = _$SearchResultsCopyWithImpl;
@useResult
$Res call({
 List<BookSummary> books, List<PodcastSummary> podcasts, List<Author> authors, List<SeriesDetail> series, List<Narrator> narrators, List<String> tags, List<String> genres
});




}
/// @nodoc
class _$SearchResultsCopyWithImpl<$Res>
    implements $SearchResultsCopyWith<$Res> {
  _$SearchResultsCopyWithImpl(this._self, this._then);

  final SearchResults _self;
  final $Res Function(SearchResults) _then;

/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? books = null,Object? podcasts = null,Object? authors = null,Object? series = null,Object? narrators = null,Object? tags = null,Object? genres = null,}) {
  return _then(SearchResults(
books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,podcasts: null == podcasts ? _self.podcasts : podcasts // ignore: cast_nullable_to_non_nullable
as List<PodcastSummary>,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesDetail>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<Narrator>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResults].
extension SearchResultsPatterns on SearchResults {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResults value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResults value)  $default,){
final _that = this;
switch (_that) {
case _SearchResults():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResults value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BookSummary> books,  List<PodcastSummary> podcasts,  List<Author> authors,  List<SeriesDetail> series,  List<Narrator> narrators,  List<String> tags,  List<String> genres)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
return $default(_that.books,_that.podcasts,_that.authors,_that.series,_that.narrators,_that.tags,_that.genres);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BookSummary> books,  List<PodcastSummary> podcasts,  List<Author> authors,  List<SeriesDetail> series,  List<Narrator> narrators,  List<String> tags,  List<String> genres)  $default,) {final _that = this;
switch (_that) {
case _SearchResults():
return $default(_that.books,_that.podcasts,_that.authors,_that.series,_that.narrators,_that.tags,_that.genres);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BookSummary> books,  List<PodcastSummary> podcasts,  List<Author> authors,  List<SeriesDetail> series,  List<Narrator> narrators,  List<String> tags,  List<String> genres)?  $default,) {final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
return $default(_that.books,_that.podcasts,_that.authors,_that.series,_that.narrators,_that.tags,_that.genres);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchResults implements SearchResults {
  const _SearchResults({ List<BookSummary> books = const [],  List<PodcastSummary> podcasts = const [],  List<Author> authors = const [],  List<SeriesDetail> series = const [],  List<Narrator> narrators = const [],  List<String> tags = const [],  List<String> genres = const []}): _books = books,_podcasts = podcasts,_authors = authors,_series = series,_narrators = narrators,_tags = tags,_genres = genres;
  factory _SearchResults.fromJson(Map<String, dynamic> json) => _$SearchResultsFromJson(json);

 final  List<BookSummary> _books;
@override@JsonKey() List<BookSummary> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

 final  List<PodcastSummary> _podcasts;
@override@JsonKey() List<PodcastSummary> get podcasts {
  if (_podcasts is EqualUnmodifiableListView) return _podcasts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_podcasts);
}

 final  List<Author> _authors;
@override@JsonKey() List<Author> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<SeriesDetail> _series;
@override@JsonKey() List<SeriesDetail> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<Narrator> _narrators;
@override@JsonKey() List<Narrator> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}


/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultsCopyWith<_SearchResults> get copyWith => __$SearchResultsCopyWithImpl<_SearchResults>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResults&&const DeepCollectionEquality().equals(other.books, _books)&&const DeepCollectionEquality().equals(other.podcasts, _podcasts)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.genres, _genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),const DeepCollectionEquality().hash(_podcasts),const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_genres));
}

@override
String toString() {
    return 'SearchResults(books: $books, podcasts: $podcasts, authors: $authors, series: $series, narrators: $narrators, tags: $tags, genres: $genres)';
}


}

/// @nodoc
abstract mixin class _$SearchResultsCopyWith<$Res> implements $SearchResultsCopyWith<$Res> {
  factory _$SearchResultsCopyWith(_SearchResults value, $Res Function(_SearchResults) _then) = __$SearchResultsCopyWithImpl;
@override @useResult
$Res call({
 List<BookSummary> books, List<PodcastSummary> podcasts, List<Author> authors, List<SeriesDetail> series, List<Narrator> narrators, List<String> tags, List<String> genres
});




}
/// @nodoc
class __$SearchResultsCopyWithImpl<$Res>
    implements _$SearchResultsCopyWith<$Res> {
  __$SearchResultsCopyWithImpl(this._self, this._then);

  final _SearchResults _self;
  final $Res Function(_SearchResults) _then;

/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? podcasts = null,Object? authors = null,Object? series = null,Object? narrators = null,Object? tags = null,Object? genres = null,}) {
  return _then(_SearchResults(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,podcasts: null == podcasts ? _self._podcasts : podcasts // ignore: cast_nullable_to_non_nullable
as List<PodcastSummary>,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesDetail>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<Narrator>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
