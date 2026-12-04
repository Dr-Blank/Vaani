// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ItemSummary _$ItemSummaryFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'book':
          return BookSummary.fromJson(
            json
          );
                case 'podcast':
          return PodcastSummary.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'ItemSummary',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$ItemSummary {

 ItemId get id; LibraryId get libraryId; String get title; String? get sortTitle; List<AuthorRef> get authors; ImageRef? get cover; DateTime? get addedAt; DateTime? get updatedAt; List<String> get genres; List<String> get tags; bool get explicit;
/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<ItemSummary> get copyWith => _$ItemSummaryCopyWithImpl<ItemSummary>(this as ItemSummary, _$identity);

  /// Serializes this ItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sortTitle, _this.sortTitle) || other.sortTitle == _this.sortTitle)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.explicit, _this.explicit) || other.explicit == _this.explicit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemSummary;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.title,_this.sortTitle,const DeepCollectionEquality().hash(_this.authors),_this.cover,_this.addedAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),_this.explicit);
}

@override
String toString() {
  final _this = this as ItemSummary;
  return 'ItemSummary(id: ${_this.id}, libraryId: ${_this.libraryId}, title: ${_this.title}, sortTitle: ${_this.sortTitle}, authors: ${_this.authors}, cover: ${_this.cover}, addedAt: ${_this.addedAt}, updatedAt: ${_this.updatedAt}, genres: ${_this.genres}, tags: ${_this.tags}, explicit: ${_this.explicit})';
}


}

/// @nodoc
abstract mixin class $ItemSummaryCopyWith<$Res>  {
  factory $ItemSummaryCopyWith(ItemSummary value, $Res Function(ItemSummary) _then) = _$ItemSummaryCopyWithImpl;
@useResult
$Res call({
 ItemId id, LibraryId libraryId, String title, String? sortTitle, List<AuthorRef> authors, ImageRef? cover, DateTime? addedAt, DateTime? updatedAt, List<String> genres, List<String> tags, bool explicit
});


$ImageRefCopyWith<$Res>? get cover;

}
/// @nodoc
class _$ItemSummaryCopyWithImpl<$Res>
    implements $ItemSummaryCopyWith<$Res> {
  _$ItemSummaryCopyWithImpl(this._self, this._then);

  final ItemSummary _self;
  final $Res Function(ItemSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? title = null,Object? sortTitle = freezed,Object? authors = null,Object? cover = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? genres = null,Object? tags = null,Object? explicit = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ItemId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sortTitle: freezed == sortTitle ? _self.sortTitle : sortTitle // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AuthorRef>,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageRef?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,explicit: null == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageRefCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $ImageRefCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemSummary].
extension ItemSummaryPatterns on ItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BookSummary value)?  book,TResult Function( PodcastSummary value)?  podcast,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BookSummary() when book != null:
return book(_that);case PodcastSummary() when podcast != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BookSummary value)  book,required TResult Function( PodcastSummary value)  podcast,}){
final _that = this;
switch (_that) {
case BookSummary():
return book(_that);case PodcastSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BookSummary value)?  book,TResult? Function( PodcastSummary value)?  podcast,}){
final _that = this;
switch (_that) {
case BookSummary() when book != null:
return book(_that);case PodcastSummary() when podcast != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ItemId id,  LibraryId libraryId,  String title,  String? subtitle,  String? sortTitle,  List<AuthorRef> authors,  List<String> narrators,  List<SeriesRef> series,  ImageRef? cover,  Duration? duration,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  bool hasEbook,  CollapsedSeries? collapsedSeries,  Progress? progress)?  book,TResult Function( ItemId id,  LibraryId libraryId,  String title,  String? sortTitle,  List<AuthorRef> authors,  ImageRef? cover,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  int numEpisodes)?  podcast,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BookSummary() when book != null:
return book(_that.id,_that.libraryId,_that.title,_that.subtitle,_that.sortTitle,_that.authors,_that.narrators,_that.series,_that.cover,_that.duration,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.hasEbook,_that.collapsedSeries,_that.progress);case PodcastSummary() when podcast != null:
return podcast(_that.id,_that.libraryId,_that.title,_that.sortTitle,_that.authors,_that.cover,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.numEpisodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ItemId id,  LibraryId libraryId,  String title,  String? subtitle,  String? sortTitle,  List<AuthorRef> authors,  List<String> narrators,  List<SeriesRef> series,  ImageRef? cover,  Duration? duration,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  bool hasEbook,  CollapsedSeries? collapsedSeries,  Progress? progress)  book,required TResult Function( ItemId id,  LibraryId libraryId,  String title,  String? sortTitle,  List<AuthorRef> authors,  ImageRef? cover,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  int numEpisodes)  podcast,}) {final _that = this;
switch (_that) {
case BookSummary():
return book(_that.id,_that.libraryId,_that.title,_that.subtitle,_that.sortTitle,_that.authors,_that.narrators,_that.series,_that.cover,_that.duration,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.hasEbook,_that.collapsedSeries,_that.progress);case PodcastSummary():
return podcast(_that.id,_that.libraryId,_that.title,_that.sortTitle,_that.authors,_that.cover,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.numEpisodes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ItemId id,  LibraryId libraryId,  String title,  String? subtitle,  String? sortTitle,  List<AuthorRef> authors,  List<String> narrators,  List<SeriesRef> series,  ImageRef? cover,  Duration? duration,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  bool hasEbook,  CollapsedSeries? collapsedSeries,  Progress? progress)?  book,TResult? Function( ItemId id,  LibraryId libraryId,  String title,  String? sortTitle,  List<AuthorRef> authors,  ImageRef? cover,  DateTime? addedAt,  DateTime? updatedAt,  List<String> genres,  List<String> tags,  bool explicit,  int numEpisodes)?  podcast,}) {final _that = this;
switch (_that) {
case BookSummary() when book != null:
return book(_that.id,_that.libraryId,_that.title,_that.subtitle,_that.sortTitle,_that.authors,_that.narrators,_that.series,_that.cover,_that.duration,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.hasEbook,_that.collapsedSeries,_that.progress);case PodcastSummary() when podcast != null:
return podcast(_that.id,_that.libraryId,_that.title,_that.sortTitle,_that.authors,_that.cover,_that.addedAt,_that.updatedAt,_that.genres,_that.tags,_that.explicit,_that.numEpisodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class BookSummary implements ItemSummary {
  const BookSummary({required this.id, required this.libraryId, required this.title, this.subtitle, this.sortTitle,  List<AuthorRef> authors = const [],  List<String> narrators = const [],  List<SeriesRef> series = const [], this.cover, this.duration, this.addedAt, this.updatedAt,  List<String> genres = const [],  List<String> tags = const [], this.explicit = false, this.hasEbook = false, this.collapsedSeries, this.progress,  String? $type}): _authors = authors,_narrators = narrators,_series = series,_genres = genres,_tags = tags,$type = $type ?? 'book';
  factory BookSummary.fromJson(Map<String, dynamic> json) => _$BookSummaryFromJson(json);

@override final  ItemId id;
@override final  LibraryId libraryId;
@override final  String title;
 final  String? subtitle;
@override final  String? sortTitle;
 final  List<AuthorRef> _authors;
@override@JsonKey() List<AuthorRef> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _narrators;
@JsonKey() List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<SeriesRef> _series;
@JsonKey() List<SeriesRef> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override final  ImageRef? cover;
 final  Duration? duration;
@override final  DateTime? addedAt;
@override final  DateTime? updatedAt;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool explicit;
@JsonKey() final  bool hasEbook;
/// Set when the server collapsed a series into this entry while browsing.
 final  CollapsedSeries? collapsedSeries;
 final  Progress? progress;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookSummaryCopyWith<BookSummary> get copyWith => _$BookSummaryCopyWithImpl<BookSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.sortTitle, sortTitle) || other.sortTitle == sortTitle)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.explicit, explicit) || other.explicit == explicit)&&(identical(other.hasEbook, hasEbook) || other.hasEbook == hasEbook)&&(identical(other.collapsedSeries, collapsedSeries) || other.collapsedSeries == collapsedSeries)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,title,subtitle,sortTitle,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_series),cover,duration,addedAt,updatedAt,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),explicit,hasEbook,collapsedSeries,progress);
}

@override
String toString() {
    return 'ItemSummary.book(id: $id, libraryId: $libraryId, title: $title, subtitle: $subtitle, sortTitle: $sortTitle, authors: $authors, narrators: $narrators, series: $series, cover: $cover, duration: $duration, addedAt: $addedAt, updatedAt: $updatedAt, genres: $genres, tags: $tags, explicit: $explicit, hasEbook: $hasEbook, collapsedSeries: $collapsedSeries, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $BookSummaryCopyWith<$Res> implements $ItemSummaryCopyWith<$Res> {
  factory $BookSummaryCopyWith(BookSummary value, $Res Function(BookSummary) _then) = _$BookSummaryCopyWithImpl;
@override @useResult
$Res call({
 ItemId id, LibraryId libraryId, String title, String? subtitle, String? sortTitle, List<AuthorRef> authors, List<String> narrators, List<SeriesRef> series, ImageRef? cover, Duration? duration, DateTime? addedAt, DateTime? updatedAt, List<String> genres, List<String> tags, bool explicit, bool hasEbook, CollapsedSeries? collapsedSeries, Progress? progress
});


@override $ImageRefCopyWith<$Res>? get cover;$CollapsedSeriesCopyWith<$Res>? get collapsedSeries;$ProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$BookSummaryCopyWithImpl<$Res>
    implements $BookSummaryCopyWith<$Res> {
  _$BookSummaryCopyWithImpl(this._self, this._then);

  final BookSummary _self;
  final $Res Function(BookSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? title = null,Object? subtitle = freezed,Object? sortTitle = freezed,Object? authors = null,Object? narrators = null,Object? series = null,Object? cover = freezed,Object? duration = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? genres = null,Object? tags = null,Object? explicit = null,Object? hasEbook = null,Object? collapsedSeries = freezed,Object? progress = freezed,}) {
  return _then(BookSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ItemId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,sortTitle: freezed == sortTitle ? _self.sortTitle : sortTitle // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AuthorRef>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesRef>,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageRef?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,explicit: null == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool,hasEbook: null == hasEbook ? _self.hasEbook : hasEbook // ignore: cast_nullable_to_non_nullable
as bool,collapsedSeries: freezed == collapsedSeries ? _self.collapsedSeries : collapsedSeries // ignore: cast_nullable_to_non_nullable
as CollapsedSeries?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress?,
  ));
}

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageRefCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $ImageRefCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CollapsedSeriesCopyWith<$Res>? get collapsedSeries {
    if (_self.collapsedSeries == null) {
    return null;
  }

  return $CollapsedSeriesCopyWith<$Res>(_self.collapsedSeries!, (value) {
    return _then(_self.copyWith(collapsedSeries: value));
  });
}/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class PodcastSummary implements ItemSummary {
  const PodcastSummary({required this.id, required this.libraryId, required this.title, this.sortTitle,  List<AuthorRef> authors = const [], this.cover, this.addedAt, this.updatedAt,  List<String> genres = const [],  List<String> tags = const [], this.explicit = false, this.numEpisodes = 0,  String? $type}): _authors = authors,_genres = genres,_tags = tags,$type = $type ?? 'podcast';
  factory PodcastSummary.fromJson(Map<String, dynamic> json) => _$PodcastSummaryFromJson(json);

@override final  ItemId id;
@override final  LibraryId libraryId;
@override final  String title;
@override final  String? sortTitle;
 final  List<AuthorRef> _authors;
@override@JsonKey() List<AuthorRef> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override final  ImageRef? cover;
@override final  DateTime? addedAt;
@override final  DateTime? updatedAt;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool explicit;
@JsonKey() final  int numEpisodes;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastSummaryCopyWith<PodcastSummary> get copyWith => _$PodcastSummaryCopyWithImpl<PodcastSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.sortTitle, sortTitle) || other.sortTitle == sortTitle)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.explicit, explicit) || other.explicit == explicit)&&(identical(other.numEpisodes, numEpisodes) || other.numEpisodes == numEpisodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,title,sortTitle,const DeepCollectionEquality().hash(_authors),cover,addedAt,updatedAt,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),explicit,numEpisodes);
}

@override
String toString() {
    return 'ItemSummary.podcast(id: $id, libraryId: $libraryId, title: $title, sortTitle: $sortTitle, authors: $authors, cover: $cover, addedAt: $addedAt, updatedAt: $updatedAt, genres: $genres, tags: $tags, explicit: $explicit, numEpisodes: $numEpisodes)';
}


}

/// @nodoc
abstract mixin class $PodcastSummaryCopyWith<$Res> implements $ItemSummaryCopyWith<$Res> {
  factory $PodcastSummaryCopyWith(PodcastSummary value, $Res Function(PodcastSummary) _then) = _$PodcastSummaryCopyWithImpl;
@override @useResult
$Res call({
 ItemId id, LibraryId libraryId, String title, String? sortTitle, List<AuthorRef> authors, ImageRef? cover, DateTime? addedAt, DateTime? updatedAt, List<String> genres, List<String> tags, bool explicit, int numEpisodes
});


@override $ImageRefCopyWith<$Res>? get cover;

}
/// @nodoc
class _$PodcastSummaryCopyWithImpl<$Res>
    implements $PodcastSummaryCopyWith<$Res> {
  _$PodcastSummaryCopyWithImpl(this._self, this._then);

  final PodcastSummary _self;
  final $Res Function(PodcastSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? title = null,Object? sortTitle = freezed,Object? authors = null,Object? cover = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? genres = null,Object? tags = null,Object? explicit = null,Object? numEpisodes = null,}) {
  return _then(PodcastSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ItemId,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as LibraryId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sortTitle: freezed == sortTitle ? _self.sortTitle : sortTitle // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AuthorRef>,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageRef?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,explicit: null == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool,numEpisodes: null == numEpisodes ? _self.numEpisodes : numEpisodes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageRefCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $ImageRefCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$CollapsedSeries {

 SeriesId get id; String get name; int get numBooks;
/// Create a copy of CollapsedSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollapsedSeriesCopyWith<CollapsedSeries> get copyWith => _$CollapsedSeriesCopyWithImpl<CollapsedSeries>(this as CollapsedSeries, _$identity);

  /// Serializes this CollapsedSeries to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CollapsedSeries;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollapsedSeries&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CollapsedSeries;
  return Object.hash(runtimeType,_this.id,_this.name,_this.numBooks);
}

@override
String toString() {
  final _this = this as CollapsedSeries;
  return 'CollapsedSeries(id: ${_this.id}, name: ${_this.name}, numBooks: ${_this.numBooks})';
}


}

/// @nodoc
abstract mixin class $CollapsedSeriesCopyWith<$Res>  {
  factory $CollapsedSeriesCopyWith(CollapsedSeries value, $Res Function(CollapsedSeries) _then) = _$CollapsedSeriesCopyWithImpl;
@useResult
$Res call({
 SeriesId id, String name, int numBooks
});




}
/// @nodoc
class _$CollapsedSeriesCopyWithImpl<$Res>
    implements $CollapsedSeriesCopyWith<$Res> {
  _$CollapsedSeriesCopyWithImpl(this._self, this._then);

  final CollapsedSeries _self;
  final $Res Function(CollapsedSeries) _then;

/// Create a copy of CollapsedSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? numBooks = null,}) {
  return _then(CollapsedSeries(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CollapsedSeries].
extension CollapsedSeriesPatterns on CollapsedSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollapsedSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollapsedSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollapsedSeries value)  $default,){
final _that = this;
switch (_that) {
case _CollapsedSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollapsedSeries value)?  $default,){
final _that = this;
switch (_that) {
case _CollapsedSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SeriesId id,  String name,  int numBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollapsedSeries() when $default != null:
return $default(_that.id,_that.name,_that.numBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SeriesId id,  String name,  int numBooks)  $default,) {final _that = this;
switch (_that) {
case _CollapsedSeries():
return $default(_that.id,_that.name,_that.numBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SeriesId id,  String name,  int numBooks)?  $default,) {final _that = this;
switch (_that) {
case _CollapsedSeries() when $default != null:
return $default(_that.id,_that.name,_that.numBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollapsedSeries implements CollapsedSeries {
  const _CollapsedSeries({required this.id, required this.name, required this.numBooks});
  factory _CollapsedSeries.fromJson(Map<String, dynamic> json) => _$CollapsedSeriesFromJson(json);

@override final  SeriesId id;
@override final  String name;
@override final  int numBooks;

/// Create a copy of CollapsedSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollapsedSeriesCopyWith<_CollapsedSeries> get copyWith => __$CollapsedSeriesCopyWithImpl<_CollapsedSeries>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollapsedSeriesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollapsedSeries&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,numBooks);
}

@override
String toString() {
    return 'CollapsedSeries(id: $id, name: $name, numBooks: $numBooks)';
}


}

/// @nodoc
abstract mixin class _$CollapsedSeriesCopyWith<$Res> implements $CollapsedSeriesCopyWith<$Res> {
  factory _$CollapsedSeriesCopyWith(_CollapsedSeries value, $Res Function(_CollapsedSeries) _then) = __$CollapsedSeriesCopyWithImpl;
@override @useResult
$Res call({
 SeriesId id, String name, int numBooks
});




}
/// @nodoc
class __$CollapsedSeriesCopyWithImpl<$Res>
    implements _$CollapsedSeriesCopyWith<$Res> {
  __$CollapsedSeriesCopyWithImpl(this._self, this._then);

  final _CollapsedSeries _self;
  final $Res Function(_CollapsedSeries) _then;

/// Create a copy of CollapsedSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? numBooks = null,}) {
  return _then(_CollapsedSeries(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Episode {

 EpisodeId get id; ItemId get itemId; String get title; String? get subtitle; String? get season; String? get episode; EpisodeType? get type; DateTime? get publishedAt; Duration? get duration;/// HTML.
 String? get description; List<Chapter> get chapters; TrackInfo? get track;
/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeCopyWith<Episode> get copyWith => _$EpisodeCopyWithImpl<Episode>(this as Episode, _$identity);

  /// Serializes this Episode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Episode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Episode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.track, _this.track) || other.track == _this.track));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Episode;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.title,_this.subtitle,_this.season,_this.episode,_this.type,_this.publishedAt,_this.duration,_this.description,const DeepCollectionEquality().hash(_this.chapters),_this.track);
}

@override
String toString() {
  final _this = this as Episode;
  return 'Episode(id: ${_this.id}, itemId: ${_this.itemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, season: ${_this.season}, episode: ${_this.episode}, type: ${_this.type}, publishedAt: ${_this.publishedAt}, duration: ${_this.duration}, description: ${_this.description}, chapters: ${_this.chapters}, track: ${_this.track})';
}


}

/// @nodoc
abstract mixin class $EpisodeCopyWith<$Res>  {
  factory $EpisodeCopyWith(Episode value, $Res Function(Episode) _then) = _$EpisodeCopyWithImpl;
@useResult
$Res call({
 EpisodeId id, ItemId itemId, String title, String? subtitle, String? season, String? episode, EpisodeType? type, DateTime? publishedAt, Duration? duration, String? description, List<Chapter> chapters, TrackInfo? track
});


$TrackInfoCopyWith<$Res>? get track;

}
/// @nodoc
class _$EpisodeCopyWithImpl<$Res>
    implements $EpisodeCopyWith<$Res> {
  _$EpisodeCopyWithImpl(this._self, this._then);

  final Episode _self;
  final $Res Function(Episode) _then;

/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? title = null,Object? subtitle = freezed,Object? season = freezed,Object? episode = freezed,Object? type = freezed,Object? publishedAt = freezed,Object? duration = freezed,Object? description = freezed,Object? chapters = null,Object? track = freezed,}) {
  return _then(Episode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as EpisodeId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EpisodeType?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<Chapter>,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as TrackInfo?,
  ));
}
/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackInfoCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $TrackInfoCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// Adds pattern-matching-related methods to [Episode].
extension EpisodePatterns on Episode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Episode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Episode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Episode value)  $default,){
final _that = this;
switch (_that) {
case _Episode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Episode value)?  $default,){
final _that = this;
switch (_that) {
case _Episode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EpisodeId id,  ItemId itemId,  String title,  String? subtitle,  String? season,  String? episode,  EpisodeType? type,  DateTime? publishedAt,  Duration? duration,  String? description,  List<Chapter> chapters,  TrackInfo? track)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Episode() when $default != null:
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.season,_that.episode,_that.type,_that.publishedAt,_that.duration,_that.description,_that.chapters,_that.track);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EpisodeId id,  ItemId itemId,  String title,  String? subtitle,  String? season,  String? episode,  EpisodeType? type,  DateTime? publishedAt,  Duration? duration,  String? description,  List<Chapter> chapters,  TrackInfo? track)  $default,) {final _that = this;
switch (_that) {
case _Episode():
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.season,_that.episode,_that.type,_that.publishedAt,_that.duration,_that.description,_that.chapters,_that.track);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EpisodeId id,  ItemId itemId,  String title,  String? subtitle,  String? season,  String? episode,  EpisodeType? type,  DateTime? publishedAt,  Duration? duration,  String? description,  List<Chapter> chapters,  TrackInfo? track)?  $default,) {final _that = this;
switch (_that) {
case _Episode() when $default != null:
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.season,_that.episode,_that.type,_that.publishedAt,_that.duration,_that.description,_that.chapters,_that.track);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Episode implements Episode {
  const _Episode({required this.id, required this.itemId, required this.title, this.subtitle, this.season, this.episode, this.type, this.publishedAt, this.duration, this.description,  List<Chapter> chapters = const [], this.track}): _chapters = chapters;
  factory _Episode.fromJson(Map<String, dynamic> json) => _$EpisodeFromJson(json);

@override final  EpisodeId id;
@override final  ItemId itemId;
@override final  String title;
@override final  String? subtitle;
@override final  String? season;
@override final  String? episode;
@override final  EpisodeType? type;
@override final  DateTime? publishedAt;
@override final  Duration? duration;
/// HTML.
@override final  String? description;
 final  List<Chapter> _chapters;
@override@JsonKey() List<Chapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override final  TrackInfo? track;

/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeCopyWith<_Episode> get copyWith => __$EpisodeCopyWithImpl<_Episode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Episode&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.type, type) || other.type == type)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.track, track) || other.track == track));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,title,subtitle,season,episode,type,publishedAt,duration,description,const DeepCollectionEquality().hash(_chapters),track);
}

@override
String toString() {
    return 'Episode(id: $id, itemId: $itemId, title: $title, subtitle: $subtitle, season: $season, episode: $episode, type: $type, publishedAt: $publishedAt, duration: $duration, description: $description, chapters: $chapters, track: $track)';
}


}

/// @nodoc
abstract mixin class _$EpisodeCopyWith<$Res> implements $EpisodeCopyWith<$Res> {
  factory _$EpisodeCopyWith(_Episode value, $Res Function(_Episode) _then) = __$EpisodeCopyWithImpl;
@override @useResult
$Res call({
 EpisodeId id, ItemId itemId, String title, String? subtitle, String? season, String? episode, EpisodeType? type, DateTime? publishedAt, Duration? duration, String? description, List<Chapter> chapters, TrackInfo? track
});


@override $TrackInfoCopyWith<$Res>? get track;

}
/// @nodoc
class __$EpisodeCopyWithImpl<$Res>
    implements _$EpisodeCopyWith<$Res> {
  __$EpisodeCopyWithImpl(this._self, this._then);

  final _Episode _self;
  final $Res Function(_Episode) _then;

/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? title = null,Object? subtitle = freezed,Object? season = freezed,Object? episode = freezed,Object? type = freezed,Object? publishedAt = freezed,Object? duration = freezed,Object? description = freezed,Object? chapters = null,Object? track = freezed,}) {
  return _then(_Episode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as EpisodeId,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as ItemId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EpisodeType?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<Chapter>,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as TrackInfo?,
  ));
}

/// Create a copy of Episode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackInfoCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $TrackInfoCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}

// dart format on
