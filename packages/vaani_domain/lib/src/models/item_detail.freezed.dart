// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ItemDetail _$ItemDetailFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'book':
          return BookDetail.fromJson(
            json
          );
                case 'podcast':
          return PodcastDetail.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'ItemDetail',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$ItemDetail {

/// HTML.
 String? get description; String? get language; List<LibraryFile> get files;
/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDetailCopyWith<ItemDetail> get copyWith => _$ItemDetailCopyWithImpl<ItemDetail>(this as ItemDetail, _$identity);

  /// Serializes this ItemDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDetail&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.language, _this.language) || other.language == _this.language)&&const DeepCollectionEquality().equals(other.files, _this.files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemDetail;
  return Object.hash(runtimeType,_this.description,_this.language,const DeepCollectionEquality().hash(_this.files));
}

@override
String toString() {
  final _this = this as ItemDetail;
  return 'ItemDetail(description: ${_this.description}, language: ${_this.language}, files: ${_this.files})';
}


}

/// @nodoc
abstract mixin class $ItemDetailCopyWith<$Res>  {
  factory $ItemDetailCopyWith(ItemDetail value, $Res Function(ItemDetail) _then) = _$ItemDetailCopyWithImpl;
@useResult
$Res call({
 String? description, String? language, List<LibraryFile> files
});




}
/// @nodoc
class _$ItemDetailCopyWithImpl<$Res>
    implements $ItemDetailCopyWith<$Res> {
  _$ItemDetailCopyWithImpl(this._self, this._then);

  final ItemDetail _self;
  final $Res Function(ItemDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = freezed,Object? language = freezed,Object? files = null,}) {
  return _then(_self.copyWith(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<LibraryFile>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemDetail].
extension ItemDetailPatterns on ItemDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BookDetail value)?  book,TResult Function( PodcastDetail value)?  podcast,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BookDetail() when book != null:
return book(_that);case PodcastDetail() when podcast != null:
return podcast(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BookDetail value)  book,required TResult Function( PodcastDetail value)  podcast,}){
final _that = this;
switch (_that) {
case BookDetail():
return book(_that);case PodcastDetail():
return podcast(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BookDetail value)?  book,TResult? Function( PodcastDetail value)?  podcast,}){
final _that = this;
switch (_that) {
case BookDetail() when book != null:
return book(_that);case PodcastDetail() when podcast != null:
return podcast(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( BookSummary book,  String? description,  String? publisher,  String? publishedYear,  DateTime? publishedDate,  String? language,  String? isbn,  String? asin,  bool abridged,  List<Chapter> chapters,  List<TrackInfo> tracks,  EbookFile? ebook,  List<LibraryFile> files)?  book,TResult Function( PodcastSummary podcast,  String? description,  String? language,  Uri? feedUrl,  PodcastType? podcastType,  bool autoDownload,  List<Episode> episodes,  List<LibraryFile> files)?  podcast,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BookDetail() when book != null:
return book(_that.book,_that.description,_that.publisher,_that.publishedYear,_that.publishedDate,_that.language,_that.isbn,_that.asin,_that.abridged,_that.chapters,_that.tracks,_that.ebook,_that.files);case PodcastDetail() when podcast != null:
return podcast(_that.podcast,_that.description,_that.language,_that.feedUrl,_that.podcastType,_that.autoDownload,_that.episodes,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( BookSummary book,  String? description,  String? publisher,  String? publishedYear,  DateTime? publishedDate,  String? language,  String? isbn,  String? asin,  bool abridged,  List<Chapter> chapters,  List<TrackInfo> tracks,  EbookFile? ebook,  List<LibraryFile> files)  book,required TResult Function( PodcastSummary podcast,  String? description,  String? language,  Uri? feedUrl,  PodcastType? podcastType,  bool autoDownload,  List<Episode> episodes,  List<LibraryFile> files)  podcast,}) {final _that = this;
switch (_that) {
case BookDetail():
return book(_that.book,_that.description,_that.publisher,_that.publishedYear,_that.publishedDate,_that.language,_that.isbn,_that.asin,_that.abridged,_that.chapters,_that.tracks,_that.ebook,_that.files);case PodcastDetail():
return podcast(_that.podcast,_that.description,_that.language,_that.feedUrl,_that.podcastType,_that.autoDownload,_that.episodes,_that.files);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( BookSummary book,  String? description,  String? publisher,  String? publishedYear,  DateTime? publishedDate,  String? language,  String? isbn,  String? asin,  bool abridged,  List<Chapter> chapters,  List<TrackInfo> tracks,  EbookFile? ebook,  List<LibraryFile> files)?  book,TResult? Function( PodcastSummary podcast,  String? description,  String? language,  Uri? feedUrl,  PodcastType? podcastType,  bool autoDownload,  List<Episode> episodes,  List<LibraryFile> files)?  podcast,}) {final _that = this;
switch (_that) {
case BookDetail() when book != null:
return book(_that.book,_that.description,_that.publisher,_that.publishedYear,_that.publishedDate,_that.language,_that.isbn,_that.asin,_that.abridged,_that.chapters,_that.tracks,_that.ebook,_that.files);case PodcastDetail() when podcast != null:
return podcast(_that.podcast,_that.description,_that.language,_that.feedUrl,_that.podcastType,_that.autoDownload,_that.episodes,_that.files);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class BookDetail extends ItemDetail {
  const BookDetail({required this.book, this.description, this.publisher, this.publishedYear, this.publishedDate, this.language, this.isbn, this.asin, this.abridged = false,  List<Chapter> chapters = const [],  List<TrackInfo> tracks = const [], this.ebook,  List<LibraryFile> files = const [],  String? $type}): _chapters = chapters,_tracks = tracks,_files = files,$type = $type ?? 'book',super._();
  factory BookDetail.fromJson(Map<String, dynamic> json) => _$BookDetailFromJson(json);

 final  BookSummary book;
/// HTML.
@override final  String? description;
 final  String? publisher;
 final  String? publishedYear;
 final  DateTime? publishedDate;
@override final  String? language;
 final  String? isbn;
 final  String? asin;
@JsonKey() final  bool abridged;
/// May be empty; the player then treats each track as a chapter.
 final  List<Chapter> _chapters;
/// May be empty; the player then treats each track as a chapter.
@JsonKey() List<Chapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

 final  List<TrackInfo> _tracks;
@JsonKey() List<TrackInfo> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  EbookFile? ebook;
 final  List<LibraryFile> _files;
@override@JsonKey() List<LibraryFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookDetailCopyWith<BookDetail> get copyWith => _$BookDetailCopyWithImpl<BookDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookDetail&&const DeepCollectionEquality().equals(other.book, book)&&(identical(other.description, description) || other.description == description)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.publishedYear, publishedYear) || other.publishedYear == publishedYear)&&(identical(other.publishedDate, publishedDate) || other.publishedDate == publishedDate)&&(identical(other.language, language) || other.language == language)&&(identical(other.isbn, isbn) || other.isbn == isbn)&&(identical(other.asin, asin) || other.asin == asin)&&(identical(other.abridged, abridged) || other.abridged == abridged)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&(identical(other.ebook, ebook) || other.ebook == ebook)&&const DeepCollectionEquality().equals(other.files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(book),description,publisher,publishedYear,publishedDate,language,isbn,asin,abridged,const DeepCollectionEquality().hash(_chapters),const DeepCollectionEquality().hash(_tracks),ebook,const DeepCollectionEquality().hash(_files));
}

@override
String toString() {
    return 'ItemDetail.book(book: $book, description: $description, publisher: $publisher, publishedYear: $publishedYear, publishedDate: $publishedDate, language: $language, isbn: $isbn, asin: $asin, abridged: $abridged, chapters: $chapters, tracks: $tracks, ebook: $ebook, files: $files)';
}


}

/// @nodoc
abstract mixin class $BookDetailCopyWith<$Res> implements $ItemDetailCopyWith<$Res> {
  factory $BookDetailCopyWith(BookDetail value, $Res Function(BookDetail) _then) = _$BookDetailCopyWithImpl;
@override @useResult
$Res call({
 BookSummary book, String? description, String? publisher, String? publishedYear, DateTime? publishedDate, String? language, String? isbn, String? asin, bool abridged, List<Chapter> chapters, List<TrackInfo> tracks, EbookFile? ebook, List<LibraryFile> files
});


$EbookFileCopyWith<$Res>? get ebook;

}
/// @nodoc
class _$BookDetailCopyWithImpl<$Res>
    implements $BookDetailCopyWith<$Res> {
  _$BookDetailCopyWithImpl(this._self, this._then);

  final BookDetail _self;
  final $Res Function(BookDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = freezed,Object? description = freezed,Object? publisher = freezed,Object? publishedYear = freezed,Object? publishedDate = freezed,Object? language = freezed,Object? isbn = freezed,Object? asin = freezed,Object? abridged = null,Object? chapters = null,Object? tracks = null,Object? ebook = freezed,Object? files = null,}) {
  return _then(BookDetail(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as BookSummary,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as String?,asin: freezed == asin ? _self.asin : asin // ignore: cast_nullable_to_non_nullable
as String?,abridged: null == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<Chapter>,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<TrackInfo>,ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as EbookFile?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<LibraryFile>,
  ));
}

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EbookFileCopyWith<$Res>? get ebook {
    if (_self.ebook == null) {
    return null;
  }

  return $EbookFileCopyWith<$Res>(_self.ebook!, (value) {
    return _then(_self.copyWith(ebook: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class PodcastDetail extends ItemDetail {
  const PodcastDetail({required this.podcast, this.description, this.language, this.feedUrl, this.podcastType, this.autoDownload = false,  List<Episode> episodes = const [],  List<LibraryFile> files = const [],  String? $type}): _episodes = episodes,_files = files,$type = $type ?? 'podcast',super._();
  factory PodcastDetail.fromJson(Map<String, dynamic> json) => _$PodcastDetailFromJson(json);

 final  PodcastSummary podcast;
/// HTML.
@override final  String? description;
@override final  String? language;
 final  Uri? feedUrl;
 final  PodcastType? podcastType;
@JsonKey() final  bool autoDownload;
 final  List<Episode> _episodes;
@JsonKey() List<Episode> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}

 final  List<LibraryFile> _files;
@override@JsonKey() List<LibraryFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastDetailCopyWith<PodcastDetail> get copyWith => _$PodcastDetailCopyWithImpl<PodcastDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastDetail&&const DeepCollectionEquality().equals(other.podcast, podcast)&&(identical(other.description, description) || other.description == description)&&(identical(other.language, language) || other.language == language)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.podcastType, podcastType) || other.podcastType == podcastType)&&(identical(other.autoDownload, autoDownload) || other.autoDownload == autoDownload)&&const DeepCollectionEquality().equals(other.episodes, _episodes)&&const DeepCollectionEquality().equals(other.files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(podcast),description,language,feedUrl,podcastType,autoDownload,const DeepCollectionEquality().hash(_episodes),const DeepCollectionEquality().hash(_files));
}

@override
String toString() {
    return 'ItemDetail.podcast(podcast: $podcast, description: $description, language: $language, feedUrl: $feedUrl, podcastType: $podcastType, autoDownload: $autoDownload, episodes: $episodes, files: $files)';
}


}

/// @nodoc
abstract mixin class $PodcastDetailCopyWith<$Res> implements $ItemDetailCopyWith<$Res> {
  factory $PodcastDetailCopyWith(PodcastDetail value, $Res Function(PodcastDetail) _then) = _$PodcastDetailCopyWithImpl;
@override @useResult
$Res call({
 PodcastSummary podcast, String? description, String? language, Uri? feedUrl, PodcastType? podcastType, bool autoDownload, List<Episode> episodes, List<LibraryFile> files
});




}
/// @nodoc
class _$PodcastDetailCopyWithImpl<$Res>
    implements $PodcastDetailCopyWith<$Res> {
  _$PodcastDetailCopyWithImpl(this._self, this._then);

  final PodcastDetail _self;
  final $Res Function(PodcastDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? podcast = freezed,Object? description = freezed,Object? language = freezed,Object? feedUrl = freezed,Object? podcastType = freezed,Object? autoDownload = null,Object? episodes = null,Object? files = null,}) {
  return _then(PodcastDetail(
podcast: freezed == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as PodcastSummary,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as Uri?,podcastType: freezed == podcastType ? _self.podcastType : podcastType // ignore: cast_nullable_to_non_nullable
as PodcastType?,autoDownload: null == autoDownload ? _self.autoDownload : autoDownload // ignore: cast_nullable_to_non_nullable
as bool,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<Episode>,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<LibraryFile>,
  ));
}


}

// dart format on
