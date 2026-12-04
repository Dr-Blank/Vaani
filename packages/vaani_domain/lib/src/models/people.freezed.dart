// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Author {

 AuthorId get id; LibraryId get libraryId; String get name; String? get description; ImageRef? get image; int get numBooks;
/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorCopyWith<Author> get copyWith => _$AuthorCopyWithImpl<Author>(this as Author, _$identity);

  /// Serializes this Author to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Author;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Author&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Author;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.name,_this.description,_this.image,_this.numBooks);
}

@override
String toString() {
  final _this = this as Author;
  return 'Author(id: ${_this.id}, libraryId: ${_this.libraryId}, name: ${_this.name}, description: ${_this.description}, image: ${_this.image}, numBooks: ${_this.numBooks})';
}


}

/// @nodoc
abstract mixin class $AuthorCopyWith<$Res>  {
  factory $AuthorCopyWith(Author value, $Res Function(Author) _then) = _$AuthorCopyWithImpl;
@useResult
$Res call({
 AuthorId id, LibraryId libraryId, String name, String? description, ImageRef? image, int numBooks
});


$ImageRefCopyWith<$Res>? get image;

}
/// @nodoc
class _$AuthorCopyWithImpl<$Res>
    implements $AuthorCopyWith<$Res> {
  _$AuthorCopyWithImpl(this._self, this._then);

  final Author _self;
  final $Res Function(Author) _then;

/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? name = null,Object? description = freezed,Object? image = freezed,Object? numBooks = null,}) {
  return _then(Author(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AuthorId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageRef?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageRefCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageRefCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// Adds pattern-matching-related methods to [Author].
extension AuthorPatterns on Author {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Author value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Author() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Author value)  $default,){
final _that = this;
switch (_that) {
case _Author():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Author value)?  $default,){
final _that = this;
switch (_that) {
case _Author() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthorId id,  LibraryId libraryId,  String name,  String? description,  ImageRef? image,  int numBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Author() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.image,_that.numBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthorId id,  LibraryId libraryId,  String name,  String? description,  ImageRef? image,  int numBooks)  $default,) {final _that = this;
switch (_that) {
case _Author():
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.image,_that.numBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthorId id,  LibraryId libraryId,  String name,  String? description,  ImageRef? image,  int numBooks)?  $default,) {final _that = this;
switch (_that) {
case _Author() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.image,_that.numBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Author implements Author {
  const _Author({required this.id, required this.libraryId, required this.name, this.description, this.image, this.numBooks = 0});
  factory _Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);

@override final  AuthorId id;
@override final  LibraryId libraryId;
@override final  String name;
@override final  String? description;
@override final  ImageRef? image;
@override@JsonKey() final  int numBooks;

/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorCopyWith<_Author> get copyWith => __$AuthorCopyWithImpl<_Author>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Author&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,name,description,image,numBooks);
}

@override
String toString() {
    return 'Author(id: $id, libraryId: $libraryId, name: $name, description: $description, image: $image, numBooks: $numBooks)';
}


}

/// @nodoc
abstract mixin class _$AuthorCopyWith<$Res> implements $AuthorCopyWith<$Res> {
  factory _$AuthorCopyWith(_Author value, $Res Function(_Author) _then) = __$AuthorCopyWithImpl;
@override @useResult
$Res call({
 AuthorId id, LibraryId libraryId, String name, String? description, ImageRef? image, int numBooks
});


@override $ImageRefCopyWith<$Res>? get image;

}
/// @nodoc
class __$AuthorCopyWithImpl<$Res>
    implements _$AuthorCopyWith<$Res> {
  __$AuthorCopyWithImpl(this._self, this._then);

  final _Author _self;
  final $Res Function(_Author) _then;

/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? name = null,Object? description = freezed,Object? image = freezed,Object? numBooks = null,}) {
  return _then(_Author(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AuthorId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ImageRef?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Author
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageRefCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $ImageRefCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// @nodoc
mixin _$AuthorDetail {

 Author get author; List<BookSummary> get books; List<SeriesDetail> get series;
/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorDetailCopyWith<AuthorDetail> get copyWith => _$AuthorDetailCopyWithImpl<AuthorDetail>(this as AuthorDetail, _$identity);

  /// Serializes this AuthorDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthorDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorDetail&&(identical(other.author, _this.author) || other.author == _this.author)&&const DeepCollectionEquality().equals(other.books, _this.books)&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthorDetail;
  return Object.hash(runtimeType,_this.author,const DeepCollectionEquality().hash(_this.books),const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as AuthorDetail;
  return 'AuthorDetail(author: ${_this.author}, books: ${_this.books}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AuthorDetailCopyWith<$Res>  {
  factory $AuthorDetailCopyWith(AuthorDetail value, $Res Function(AuthorDetail) _then) = _$AuthorDetailCopyWithImpl;
@useResult
$Res call({
 Author author, List<BookSummary> books, List<SeriesDetail> series
});


$AuthorCopyWith<$Res> get author;

}
/// @nodoc
class _$AuthorDetailCopyWithImpl<$Res>
    implements $AuthorDetailCopyWith<$Res> {
  _$AuthorDetailCopyWithImpl(this._self, this._then);

  final AuthorDetail _self;
  final $Res Function(AuthorDetail) _then;

/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? author = null,Object? books = null,Object? series = null,}) {
  return _then(AuthorDetail(
author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as Author,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesDetail>,
  ));
}
/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthorCopyWith<$Res> get author {
  
  return $AuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthorDetail].
extension AuthorDetailPatterns on AuthorDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorDetail value)  $default,){
final _that = this;
switch (_that) {
case _AuthorDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorDetail value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Author author,  List<BookSummary> books,  List<SeriesDetail> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorDetail() when $default != null:
return $default(_that.author,_that.books,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Author author,  List<BookSummary> books,  List<SeriesDetail> series)  $default,) {final _that = this;
switch (_that) {
case _AuthorDetail():
return $default(_that.author,_that.books,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Author author,  List<BookSummary> books,  List<SeriesDetail> series)?  $default,) {final _that = this;
switch (_that) {
case _AuthorDetail() when $default != null:
return $default(_that.author,_that.books,_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorDetail implements AuthorDetail {
  const _AuthorDetail({required this.author,  List<BookSummary> books = const [],  List<SeriesDetail> series = const []}): _books = books,_series = series;
  factory _AuthorDetail.fromJson(Map<String, dynamic> json) => _$AuthorDetailFromJson(json);

@override final  Author author;
 final  List<BookSummary> _books;
@override@JsonKey() List<BookSummary> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

 final  List<SeriesDetail> _series;
@override@JsonKey() List<SeriesDetail> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorDetailCopyWith<_AuthorDetail> get copyWith => __$AuthorDetailCopyWithImpl<_AuthorDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorDetail&&(identical(other.author, author) || other.author == author)&&const DeepCollectionEquality().equals(other.books, _books)&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,author,const DeepCollectionEquality().hash(_books),const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'AuthorDetail(author: $author, books: $books, series: $series)';
}


}

/// @nodoc
abstract mixin class _$AuthorDetailCopyWith<$Res> implements $AuthorDetailCopyWith<$Res> {
  factory _$AuthorDetailCopyWith(_AuthorDetail value, $Res Function(_AuthorDetail) _then) = __$AuthorDetailCopyWithImpl;
@override @useResult
$Res call({
 Author author, List<BookSummary> books, List<SeriesDetail> series
});


@override $AuthorCopyWith<$Res> get author;

}
/// @nodoc
class __$AuthorDetailCopyWithImpl<$Res>
    implements _$AuthorDetailCopyWith<$Res> {
  __$AuthorDetailCopyWithImpl(this._self, this._then);

  final _AuthorDetail _self;
  final $Res Function(_AuthorDetail) _then;

/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? author = null,Object? books = null,Object? series = null,}) {
  return _then(_AuthorDetail(
author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as Author,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesDetail>,
  ));
}

/// Create a copy of AuthorDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthorCopyWith<$Res> get author {
  
  return $AuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// @nodoc
mixin _$Series {

 SeriesId get id; LibraryId get libraryId; String get name; String? get description; int get numBooks;/// Covers of the first few books, for a stacked series tile.
 List<ImageRef> get covers;
/// Create a copy of Series
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesCopyWith<Series> get copyWith => _$SeriesCopyWithImpl<Series>(this as Series, _$identity);

  /// Serializes this Series to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Series;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Series&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks)&&const DeepCollectionEquality().equals(other.covers, _this.covers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Series;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.name,_this.description,_this.numBooks,const DeepCollectionEquality().hash(_this.covers));
}

@override
String toString() {
  final _this = this as Series;
  return 'Series(id: ${_this.id}, libraryId: ${_this.libraryId}, name: ${_this.name}, description: ${_this.description}, numBooks: ${_this.numBooks}, covers: ${_this.covers})';
}


}

/// @nodoc
abstract mixin class $SeriesCopyWith<$Res>  {
  factory $SeriesCopyWith(Series value, $Res Function(Series) _then) = _$SeriesCopyWithImpl;
@useResult
$Res call({
 SeriesId id, LibraryId libraryId, String name, String? description, int numBooks, List<ImageRef> covers
});




}
/// @nodoc
class _$SeriesCopyWithImpl<$Res>
    implements $SeriesCopyWith<$Res> {
  _$SeriesCopyWithImpl(this._self, this._then);

  final Series _self;
  final $Res Function(Series) _then;

/// Create a copy of Series
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? name = null,Object? description = freezed,Object? numBooks = null,Object? covers = null,}) {
  return _then(Series(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,covers: null == covers ? _self.covers : covers // ignore: cast_nullable_to_non_nullable
as List<ImageRef>,
  ));
}

}


/// Adds pattern-matching-related methods to [Series].
extension SeriesPatterns on Series {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Series value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Series() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Series value)  $default,){
final _that = this;
switch (_that) {
case _Series():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Series value)?  $default,){
final _that = this;
switch (_that) {
case _Series() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SeriesId id,  LibraryId libraryId,  String name,  String? description,  int numBooks,  List<ImageRef> covers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Series() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.numBooks,_that.covers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SeriesId id,  LibraryId libraryId,  String name,  String? description,  int numBooks,  List<ImageRef> covers)  $default,) {final _that = this;
switch (_that) {
case _Series():
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.numBooks,_that.covers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SeriesId id,  LibraryId libraryId,  String name,  String? description,  int numBooks,  List<ImageRef> covers)?  $default,) {final _that = this;
switch (_that) {
case _Series() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.numBooks,_that.covers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Series implements Series {
  const _Series({required this.id, required this.libraryId, required this.name, this.description, this.numBooks = 0,  List<ImageRef> covers = const []}): _covers = covers;
  factory _Series.fromJson(Map<String, dynamic> json) => _$SeriesFromJson(json);

@override final  SeriesId id;
@override final  LibraryId libraryId;
@override final  String name;
@override final  String? description;
@override@JsonKey() final  int numBooks;
/// Covers of the first few books, for a stacked series tile.
 final  List<ImageRef> _covers;
/// Covers of the first few books, for a stacked series tile.
@override@JsonKey() List<ImageRef> get covers {
  if (_covers is EqualUnmodifiableListView) return _covers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_covers);
}


/// Create a copy of Series
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesCopyWith<_Series> get copyWith => __$SeriesCopyWithImpl<_Series>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Series&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks)&&const DeepCollectionEquality().equals(other.covers, _covers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,name,description,numBooks,const DeepCollectionEquality().hash(_covers));
}

@override
String toString() {
    return 'Series(id: $id, libraryId: $libraryId, name: $name, description: $description, numBooks: $numBooks, covers: $covers)';
}


}

/// @nodoc
abstract mixin class _$SeriesCopyWith<$Res> implements $SeriesCopyWith<$Res> {
  factory _$SeriesCopyWith(_Series value, $Res Function(_Series) _then) = __$SeriesCopyWithImpl;
@override @useResult
$Res call({
 SeriesId id, LibraryId libraryId, String name, String? description, int numBooks, List<ImageRef> covers
});




}
/// @nodoc
class __$SeriesCopyWithImpl<$Res>
    implements _$SeriesCopyWith<$Res> {
  __$SeriesCopyWithImpl(this._self, this._then);

  final _Series _self;
  final $Res Function(_Series) _then;

/// Create a copy of Series
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? name = null,Object? description = freezed,Object? numBooks = null,Object? covers = null,}) {
  return _then(_Series(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,covers: null == covers ? _self._covers : covers // ignore: cast_nullable_to_non_nullable
as List<ImageRef>,
  ));
}


}


/// @nodoc
mixin _$SeriesDetail {

 Series get series; List<BookSummary> get books;
/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesDetailCopyWith<SeriesDetail> get copyWith => _$SeriesDetailCopyWithImpl<SeriesDetail>(this as SeriesDetail, _$identity);

  /// Serializes this SeriesDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeriesDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesDetail&&(identical(other.series, _this.series) || other.series == _this.series)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeriesDetail;
  return Object.hash(runtimeType,_this.series,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as SeriesDetail;
  return 'SeriesDetail(series: ${_this.series}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $SeriesDetailCopyWith<$Res>  {
  factory $SeriesDetailCopyWith(SeriesDetail value, $Res Function(SeriesDetail) _then) = _$SeriesDetailCopyWithImpl;
@useResult
$Res call({
 Series series, List<BookSummary> books
});


$SeriesCopyWith<$Res> get series;

}
/// @nodoc
class _$SeriesDetailCopyWithImpl<$Res>
    implements $SeriesDetailCopyWith<$Res> {
  _$SeriesDetailCopyWithImpl(this._self, this._then);

  final SeriesDetail _self;
  final $Res Function(SeriesDetail) _then;

/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,Object? books = null,}) {
  return _then(SeriesDetail(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as Series,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,
  ));
}
/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesCopyWith<$Res> get series {
  
  return $SeriesCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// Adds pattern-matching-related methods to [SeriesDetail].
extension SeriesDetailPatterns on SeriesDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesDetail value)  $default,){
final _that = this;
switch (_that) {
case _SeriesDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Series series,  List<BookSummary> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesDetail() when $default != null:
return $default(_that.series,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Series series,  List<BookSummary> books)  $default,) {final _that = this;
switch (_that) {
case _SeriesDetail():
return $default(_that.series,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Series series,  List<BookSummary> books)?  $default,) {final _that = this;
switch (_that) {
case _SeriesDetail() when $default != null:
return $default(_that.series,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeriesDetail implements SeriesDetail {
  const _SeriesDetail({required this.series,  List<BookSummary> books = const []}): _books = books;
  factory _SeriesDetail.fromJson(Map<String, dynamic> json) => _$SeriesDetailFromJson(json);

@override final  Series series;
 final  List<BookSummary> _books;
@override@JsonKey() List<BookSummary> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesDetailCopyWith<_SeriesDetail> get copyWith => __$SeriesDetailCopyWithImpl<_SeriesDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesDetail&&(identical(other.series, series) || other.series == series)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'SeriesDetail(series: $series, books: $books)';
}


}

/// @nodoc
abstract mixin class _$SeriesDetailCopyWith<$Res> implements $SeriesDetailCopyWith<$Res> {
  factory _$SeriesDetailCopyWith(_SeriesDetail value, $Res Function(_SeriesDetail) _then) = __$SeriesDetailCopyWithImpl;
@override @useResult
$Res call({
 Series series, List<BookSummary> books
});


@override $SeriesCopyWith<$Res> get series;

}
/// @nodoc
class __$SeriesDetailCopyWithImpl<$Res>
    implements _$SeriesDetailCopyWith<$Res> {
  __$SeriesDetailCopyWithImpl(this._self, this._then);

  final _SeriesDetail _self;
  final $Res Function(_SeriesDetail) _then;

/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,Object? books = null,}) {
  return _then(_SeriesDetail(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as Series,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<BookSummary>,
  ));
}

/// Create a copy of SeriesDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesCopyWith<$Res> get series {
  
  return $SeriesCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// @nodoc
mixin _$Narrator {

 String get name; int get numBooks;
/// Create a copy of Narrator
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarratorCopyWith<Narrator> get copyWith => _$NarratorCopyWithImpl<Narrator>(this as Narrator, _$identity);

  /// Serializes this Narrator to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Narrator;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Narrator&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Narrator;
  return Object.hash(runtimeType,_this.name,_this.numBooks);
}

@override
String toString() {
  final _this = this as Narrator;
  return 'Narrator(name: ${_this.name}, numBooks: ${_this.numBooks})';
}


}

/// @nodoc
abstract mixin class $NarratorCopyWith<$Res>  {
  factory $NarratorCopyWith(Narrator value, $Res Function(Narrator) _then) = _$NarratorCopyWithImpl;
@useResult
$Res call({
 String name, int numBooks
});




}
/// @nodoc
class _$NarratorCopyWithImpl<$Res>
    implements $NarratorCopyWith<$Res> {
  _$NarratorCopyWithImpl(this._self, this._then);

  final Narrator _self;
  final $Res Function(Narrator) _then;

/// Create a copy of Narrator
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? numBooks = null,}) {
  return _then(Narrator(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Narrator].
extension NarratorPatterns on Narrator {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Narrator value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Narrator() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Narrator value)  $default,){
final _that = this;
switch (_that) {
case _Narrator():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Narrator value)?  $default,){
final _that = this;
switch (_that) {
case _Narrator() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int numBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Narrator() when $default != null:
return $default(_that.name,_that.numBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int numBooks)  $default,) {final _that = this;
switch (_that) {
case _Narrator():
return $default(_that.name,_that.numBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int numBooks)?  $default,) {final _that = this;
switch (_that) {
case _Narrator() when $default != null:
return $default(_that.name,_that.numBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Narrator implements Narrator {
  const _Narrator({required this.name, this.numBooks = 0});
  factory _Narrator.fromJson(Map<String, dynamic> json) => _$NarratorFromJson(json);

@override final  String name;
@override@JsonKey() final  int numBooks;

/// Create a copy of Narrator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NarratorCopyWith<_Narrator> get copyWith => __$NarratorCopyWithImpl<_Narrator>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NarratorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Narrator&&(identical(other.name, name) || other.name == name)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,numBooks);
}

@override
String toString() {
    return 'Narrator(name: $name, numBooks: $numBooks)';
}


}

/// @nodoc
abstract mixin class _$NarratorCopyWith<$Res> implements $NarratorCopyWith<$Res> {
  factory _$NarratorCopyWith(_Narrator value, $Res Function(_Narrator) _then) = __$NarratorCopyWithImpl;
@override @useResult
$Res call({
 String name, int numBooks
});




}
/// @nodoc
class __$NarratorCopyWithImpl<$Res>
    implements _$NarratorCopyWith<$Res> {
  __$NarratorCopyWithImpl(this._self, this._then);

  final _Narrator _self;
  final $Res Function(_Narrator) _then;

/// Create a copy of Narrator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? numBooks = null,}) {
  return _then(_Narrator(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
