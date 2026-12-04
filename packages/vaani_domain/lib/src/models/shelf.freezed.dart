// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shelf.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
Shelf _$ShelfFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'items':
          return ItemShelf.fromJson(
            json
          );
                case 'series':
          return SeriesShelf.fromJson(
            json
          );
                case 'authors':
          return AuthorShelf.fromJson(
            json
          );
                case 'episodes':
          return EpisodeShelf.fromJson(
            json
          );
                case 'narrators':
          return NarratorShelf.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'Shelf',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$Shelf {

 String get id; String get label; List<Object> get entries;
/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShelfCopyWith<Shelf> get copyWith => _$ShelfCopyWithImpl<Shelf>(this as Shelf, _$identity);

  /// Serializes this Shelf to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Shelf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shelf&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Shelf;
  return Object.hash(runtimeType,_this.id,_this.label,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as Shelf;
  return 'Shelf(id: ${_this.id}, label: ${_this.label}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ShelfCopyWith<$Res>  {
  factory $ShelfCopyWith(Shelf value, $Res Function(Shelf) _then) = _$ShelfCopyWithImpl;
@useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class _$ShelfCopyWithImpl<$Res>
    implements $ShelfCopyWith<$Res> {
  _$ShelfCopyWithImpl(this._self, this._then);

  final Shelf _self;
  final $Res Function(Shelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Shelf].
extension ShelfPatterns on Shelf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ItemShelf value)?  items,TResult Function( SeriesShelf value)?  series,TResult Function( AuthorShelf value)?  authors,TResult Function( EpisodeShelf value)?  episodes,TResult Function( NarratorShelf value)?  narrators,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ItemShelf() when items != null:
return items(_that);case SeriesShelf() when series != null:
return series(_that);case AuthorShelf() when authors != null:
return authors(_that);case EpisodeShelf() when episodes != null:
return episodes(_that);case NarratorShelf() when narrators != null:
return narrators(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ItemShelf value)  items,required TResult Function( SeriesShelf value)  series,required TResult Function( AuthorShelf value)  authors,required TResult Function( EpisodeShelf value)  episodes,required TResult Function( NarratorShelf value)  narrators,}){
final _that = this;
switch (_that) {
case ItemShelf():
return items(_that);case SeriesShelf():
return series(_that);case AuthorShelf():
return authors(_that);case EpisodeShelf():
return episodes(_that);case NarratorShelf():
return narrators(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ItemShelf value)?  items,TResult? Function( SeriesShelf value)?  series,TResult? Function( AuthorShelf value)?  authors,TResult? Function( EpisodeShelf value)?  episodes,TResult? Function( NarratorShelf value)?  narrators,}){
final _that = this;
switch (_that) {
case ItemShelf() when items != null:
return items(_that);case SeriesShelf() when series != null:
return series(_that);case AuthorShelf() when authors != null:
return authors(_that);case EpisodeShelf() when episodes != null:
return episodes(_that);case NarratorShelf() when narrators != null:
return narrators(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String label,  List<ItemSummary> entries)?  items,TResult Function( String id,  String label,  List<SeriesDetail> entries)?  series,TResult Function( String id,  String label,  List<Author> entries)?  authors,TResult Function( String id,  String label,  List<EpisodeEntry> entries)?  episodes,TResult Function( String id,  String label,  List<Narrator> entries)?  narrators,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ItemShelf() when items != null:
return items(_that.id,_that.label,_that.entries);case SeriesShelf() when series != null:
return series(_that.id,_that.label,_that.entries);case AuthorShelf() when authors != null:
return authors(_that.id,_that.label,_that.entries);case EpisodeShelf() when episodes != null:
return episodes(_that.id,_that.label,_that.entries);case NarratorShelf() when narrators != null:
return narrators(_that.id,_that.label,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String label,  List<ItemSummary> entries)  items,required TResult Function( String id,  String label,  List<SeriesDetail> entries)  series,required TResult Function( String id,  String label,  List<Author> entries)  authors,required TResult Function( String id,  String label,  List<EpisodeEntry> entries)  episodes,required TResult Function( String id,  String label,  List<Narrator> entries)  narrators,}) {final _that = this;
switch (_that) {
case ItemShelf():
return items(_that.id,_that.label,_that.entries);case SeriesShelf():
return series(_that.id,_that.label,_that.entries);case AuthorShelf():
return authors(_that.id,_that.label,_that.entries);case EpisodeShelf():
return episodes(_that.id,_that.label,_that.entries);case NarratorShelf():
return narrators(_that.id,_that.label,_that.entries);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String label,  List<ItemSummary> entries)?  items,TResult? Function( String id,  String label,  List<SeriesDetail> entries)?  series,TResult? Function( String id,  String label,  List<Author> entries)?  authors,TResult? Function( String id,  String label,  List<EpisodeEntry> entries)?  episodes,TResult? Function( String id,  String label,  List<Narrator> entries)?  narrators,}) {final _that = this;
switch (_that) {
case ItemShelf() when items != null:
return items(_that.id,_that.label,_that.entries);case SeriesShelf() when series != null:
return series(_that.id,_that.label,_that.entries);case AuthorShelf() when authors != null:
return authors(_that.id,_that.label,_that.entries);case EpisodeShelf() when episodes != null:
return episodes(_that.id,_that.label,_that.entries);case NarratorShelf() when narrators != null:
return narrators(_that.id,_that.label,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ItemShelf implements Shelf {
  const ItemShelf({required this.id, required this.label,  List<ItemSummary> entries = const [],  String? $type}): _entries = entries,$type = $type ?? 'items';
  factory ItemShelf.fromJson(Map<String, dynamic> json) => _$ItemShelfFromJson(json);

@override final  String id;
@override final  String label;
 final  List<ItemSummary> _entries;
@override@JsonKey() List<ItemSummary> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemShelfCopyWith<ItemShelf> get copyWith => _$ItemShelfCopyWithImpl<ItemShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'Shelf.items(id: $id, label: $label, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $ItemShelfCopyWith<$Res> implements $ShelfCopyWith<$Res> {
  factory $ItemShelfCopyWith(ItemShelf value, $Res Function(ItemShelf) _then) = _$ItemShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, List<ItemSummary> entries
});




}
/// @nodoc
class _$ItemShelfCopyWithImpl<$Res>
    implements $ItemShelfCopyWith<$Res> {
  _$ItemShelfCopyWithImpl(this._self, this._then);

  final ItemShelf _self;
  final $Res Function(ItemShelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? entries = null,}) {
  return _then(ItemShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SeriesShelf implements Shelf {
  const SeriesShelf({required this.id, required this.label,  List<SeriesDetail> entries = const [],  String? $type}): _entries = entries,$type = $type ?? 'series';
  factory SeriesShelf.fromJson(Map<String, dynamic> json) => _$SeriesShelfFromJson(json);

@override final  String id;
@override final  String label;
 final  List<SeriesDetail> _entries;
@override@JsonKey() List<SeriesDetail> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesShelfCopyWith<SeriesShelf> get copyWith => _$SeriesShelfCopyWithImpl<SeriesShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'Shelf.series(id: $id, label: $label, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $SeriesShelfCopyWith<$Res> implements $ShelfCopyWith<$Res> {
  factory $SeriesShelfCopyWith(SeriesShelf value, $Res Function(SeriesShelf) _then) = _$SeriesShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, List<SeriesDetail> entries
});




}
/// @nodoc
class _$SeriesShelfCopyWithImpl<$Res>
    implements $SeriesShelfCopyWith<$Res> {
  _$SeriesShelfCopyWithImpl(this._self, this._then);

  final SeriesShelf _self;
  final $Res Function(SeriesShelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? entries = null,}) {
  return _then(SeriesShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<SeriesDetail>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AuthorShelf implements Shelf {
  const AuthorShelf({required this.id, required this.label,  List<Author> entries = const [],  String? $type}): _entries = entries,$type = $type ?? 'authors';
  factory AuthorShelf.fromJson(Map<String, dynamic> json) => _$AuthorShelfFromJson(json);

@override final  String id;
@override final  String label;
 final  List<Author> _entries;
@override@JsonKey() List<Author> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorShelfCopyWith<AuthorShelf> get copyWith => _$AuthorShelfCopyWithImpl<AuthorShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'Shelf.authors(id: $id, label: $label, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $AuthorShelfCopyWith<$Res> implements $ShelfCopyWith<$Res> {
  factory $AuthorShelfCopyWith(AuthorShelf value, $Res Function(AuthorShelf) _then) = _$AuthorShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, List<Author> entries
});




}
/// @nodoc
class _$AuthorShelfCopyWithImpl<$Res>
    implements $AuthorShelfCopyWith<$Res> {
  _$AuthorShelfCopyWithImpl(this._self, this._then);

  final AuthorShelf _self;
  final $Res Function(AuthorShelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? entries = null,}) {
  return _then(AuthorShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<Author>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EpisodeShelf implements Shelf {
  const EpisodeShelf({required this.id, required this.label,  List<EpisodeEntry> entries = const [],  String? $type}): _entries = entries,$type = $type ?? 'episodes';
  factory EpisodeShelf.fromJson(Map<String, dynamic> json) => _$EpisodeShelfFromJson(json);

@override final  String id;
@override final  String label;
 final  List<EpisodeEntry> _entries;
@override@JsonKey() List<EpisodeEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeShelfCopyWith<EpisodeShelf> get copyWith => _$EpisodeShelfCopyWithImpl<EpisodeShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'Shelf.episodes(id: $id, label: $label, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $EpisodeShelfCopyWith<$Res> implements $ShelfCopyWith<$Res> {
  factory $EpisodeShelfCopyWith(EpisodeShelf value, $Res Function(EpisodeShelf) _then) = _$EpisodeShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, List<EpisodeEntry> entries
});




}
/// @nodoc
class _$EpisodeShelfCopyWithImpl<$Res>
    implements $EpisodeShelfCopyWith<$Res> {
  _$EpisodeShelfCopyWithImpl(this._self, this._then);

  final EpisodeShelf _self;
  final $Res Function(EpisodeShelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? entries = null,}) {
  return _then(EpisodeShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<EpisodeEntry>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NarratorShelf implements Shelf {
  const NarratorShelf({required this.id, required this.label,  List<Narrator> entries = const [],  String? $type}): _entries = entries,$type = $type ?? 'narrators';
  factory NarratorShelf.fromJson(Map<String, dynamic> json) => _$NarratorShelfFromJson(json);

@override final  String id;
@override final  String label;
 final  List<Narrator> _entries;
@override@JsonKey() List<Narrator> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarratorShelfCopyWith<NarratorShelf> get copyWith => _$NarratorShelfCopyWithImpl<NarratorShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NarratorShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NarratorShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'Shelf.narrators(id: $id, label: $label, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $NarratorShelfCopyWith<$Res> implements $ShelfCopyWith<$Res> {
  factory $NarratorShelfCopyWith(NarratorShelf value, $Res Function(NarratorShelf) _then) = _$NarratorShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, List<Narrator> entries
});




}
/// @nodoc
class _$NarratorShelfCopyWithImpl<$Res>
    implements $NarratorShelfCopyWith<$Res> {
  _$NarratorShelfCopyWithImpl(this._self, this._then);

  final NarratorShelf _self;
  final $Res Function(NarratorShelf) _then;

/// Create a copy of Shelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? entries = null,}) {
  return _then(NarratorShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<Narrator>,
  ));
}


}


/// @nodoc
mixin _$EpisodeEntry {

 PodcastSummary get podcast; Episode get episode;
/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeEntryCopyWith<EpisodeEntry> get copyWith => _$EpisodeEntryCopyWithImpl<EpisodeEntry>(this as EpisodeEntry, _$identity);

  /// Serializes this EpisodeEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeEntry&&const DeepCollectionEquality().equals(other.podcast, _this.podcast)&&(identical(other.episode, _this.episode) || other.episode == _this.episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeEntry;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.podcast),_this.episode);
}

@override
String toString() {
  final _this = this as EpisodeEntry;
  return 'EpisodeEntry(podcast: ${_this.podcast}, episode: ${_this.episode})';
}


}

/// @nodoc
abstract mixin class $EpisodeEntryCopyWith<$Res>  {
  factory $EpisodeEntryCopyWith(EpisodeEntry value, $Res Function(EpisodeEntry) _then) = _$EpisodeEntryCopyWithImpl;
@useResult
$Res call({
 PodcastSummary podcast, Episode episode
});


$EpisodeCopyWith<$Res> get episode;

}
/// @nodoc
class _$EpisodeEntryCopyWithImpl<$Res>
    implements $EpisodeEntryCopyWith<$Res> {
  _$EpisodeEntryCopyWithImpl(this._self, this._then);

  final EpisodeEntry _self;
  final $Res Function(EpisodeEntry) _then;

/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? podcast = freezed,Object? episode = null,}) {
  return _then(EpisodeEntry(
podcast: freezed == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as PodcastSummary,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as Episode,
  ));
}
/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EpisodeCopyWith<$Res> get episode {
  
  return $EpisodeCopyWith<$Res>(_self.episode, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// Adds pattern-matching-related methods to [EpisodeEntry].
extension EpisodeEntryPatterns on EpisodeEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeEntry value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeEntry value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PodcastSummary podcast,  Episode episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeEntry() when $default != null:
return $default(_that.podcast,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PodcastSummary podcast,  Episode episode)  $default,) {final _that = this;
switch (_that) {
case _EpisodeEntry():
return $default(_that.podcast,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PodcastSummary podcast,  Episode episode)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeEntry() when $default != null:
return $default(_that.podcast,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeEntry implements EpisodeEntry {
  const _EpisodeEntry({required this.podcast, required this.episode});
  factory _EpisodeEntry.fromJson(Map<String, dynamic> json) => _$EpisodeEntryFromJson(json);

@override final  PodcastSummary podcast;
@override final  Episode episode;

/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeEntryCopyWith<_EpisodeEntry> get copyWith => __$EpisodeEntryCopyWithImpl<_EpisodeEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeEntry&&const DeepCollectionEquality().equals(other.podcast, podcast)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(podcast),episode);
}

@override
String toString() {
    return 'EpisodeEntry(podcast: $podcast, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$EpisodeEntryCopyWith<$Res> implements $EpisodeEntryCopyWith<$Res> {
  factory _$EpisodeEntryCopyWith(_EpisodeEntry value, $Res Function(_EpisodeEntry) _then) = __$EpisodeEntryCopyWithImpl;
@override @useResult
$Res call({
 PodcastSummary podcast, Episode episode
});


@override $EpisodeCopyWith<$Res> get episode;

}
/// @nodoc
class __$EpisodeEntryCopyWithImpl<$Res>
    implements _$EpisodeEntryCopyWith<$Res> {
  __$EpisodeEntryCopyWithImpl(this._self, this._then);

  final _EpisodeEntry _self;
  final $Res Function(_EpisodeEntry) _then;

/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? podcast = freezed,Object? episode = null,}) {
  return _then(_EpisodeEntry(
podcast: freezed == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as PodcastSummary,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as Episode,
  ));
}

/// Create a copy of EpisodeEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EpisodeCopyWith<$Res> get episode {
  
  return $EpisodeCopyWith<$Res>(_self.episode, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}

// dart format on
