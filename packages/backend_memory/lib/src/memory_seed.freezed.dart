// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'memory_seed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemorySeed {

 ServerInfo get server; User get user; List<Library> get libraries; List<ItemDetail> get items; List<Progress> get progress; List<Bookmark> get bookmarks; List<Collection> get collections; List<Playlist> get playlists;/// Richer author records (description, image); others come from items.
 List<Author> get authors;/// Series descriptions; membership and order come from items.
 List<Series> get series;/// Home shelves by library id. A library without an entry gets
/// continue-listening and recently-added shelves.
 Map<String, List<Shelf>> get shelves;/// Past listening, newest or oldest first.
 List<ListeningSession> get sessions;/// Audio to play, by item id (or episode id for podcasts), one URI per
/// track in track order. Items without an entry get `memory:` URIs.
 Map<String, List<Uri>> get trackUris;
/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemorySeedCopyWith<MemorySeed> get copyWith => _$MemorySeedCopyWithImpl<MemorySeed>(this as MemorySeed, _$identity);

  /// Serializes this MemorySeed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemorySeed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemorySeed&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.user, _this.user) || other.user == _this.user)&&const DeepCollectionEquality().equals(other.libraries, _this.libraries)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.progress, _this.progress)&&const DeepCollectionEquality().equals(other.bookmarks, _this.bookmarks)&&const DeepCollectionEquality().equals(other.collections, _this.collections)&&const DeepCollectionEquality().equals(other.playlists, _this.playlists)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.shelves, _this.shelves)&&const DeepCollectionEquality().equals(other.sessions, _this.sessions)&&const DeepCollectionEquality().equals(other.trackUris, _this.trackUris));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemorySeed;
  return Object.hash(runtimeType,_this.server,_this.user,const DeepCollectionEquality().hash(_this.libraries),const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.progress),const DeepCollectionEquality().hash(_this.bookmarks),const DeepCollectionEquality().hash(_this.collections),const DeepCollectionEquality().hash(_this.playlists),const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.shelves),const DeepCollectionEquality().hash(_this.sessions),const DeepCollectionEquality().hash(_this.trackUris));
}

@override
String toString() {
  final _this = this as MemorySeed;
  return 'MemorySeed(server: ${_this.server}, user: ${_this.user}, libraries: ${_this.libraries}, items: ${_this.items}, progress: ${_this.progress}, bookmarks: ${_this.bookmarks}, collections: ${_this.collections}, playlists: ${_this.playlists}, authors: ${_this.authors}, series: ${_this.series}, shelves: ${_this.shelves}, sessions: ${_this.sessions}, trackUris: ${_this.trackUris})';
}


}

/// @nodoc
abstract mixin class $MemorySeedCopyWith<$Res>  {
  factory $MemorySeedCopyWith(MemorySeed value, $Res Function(MemorySeed) _then) = _$MemorySeedCopyWithImpl;
@useResult
$Res call({
 ServerInfo server, User user, List<Library> libraries, List<ItemDetail> items, List<Progress> progress, List<Bookmark> bookmarks, List<Collection> collections, List<Playlist> playlists, List<Author> authors, List<Series> series, Map<String, List<Shelf>> shelves, List<ListeningSession> sessions, Map<String, List<Uri>> trackUris
});


$ServerInfoCopyWith<$Res> get server;$UserCopyWith<$Res> get user;

}
/// @nodoc
class _$MemorySeedCopyWithImpl<$Res>
    implements $MemorySeedCopyWith<$Res> {
  _$MemorySeedCopyWithImpl(this._self, this._then);

  final MemorySeed _self;
  final $Res Function(MemorySeed) _then;

/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? user = null,Object? libraries = null,Object? items = null,Object? progress = null,Object? bookmarks = null,Object? collections = null,Object? playlists = null,Object? authors = null,Object? series = null,Object? shelves = null,Object? sessions = null,Object? trackUris = null,}) {
  return _then(MemorySeed(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerInfo,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,libraries: null == libraries ? _self.libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<Library>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemDetail>,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as List<Progress>,bookmarks: null == bookmarks ? _self.bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<Bookmark>,collections: null == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as List<Collection>,playlists: null == playlists ? _self.playlists : playlists // ignore: cast_nullable_to_non_nullable
as List<Playlist>,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<Series>,shelves: null == shelves ? _self.shelves : shelves // ignore: cast_nullable_to_non_nullable
as Map<String, List<Shelf>>,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,trackUris: null == trackUris ? _self.trackUris : trackUris // ignore: cast_nullable_to_non_nullable
as Map<String, List<Uri>>,
  ));
}
/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerInfoCopyWith<$Res> get server {
  
  return $ServerInfoCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemorySeed].
extension MemorySeedPatterns on MemorySeed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemorySeed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemorySeed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemorySeed value)  $default,){
final _that = this;
switch (_that) {
case _MemorySeed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemorySeed value)?  $default,){
final _that = this;
switch (_that) {
case _MemorySeed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ServerInfo server,  User user,  List<Library> libraries,  List<ItemDetail> items,  List<Progress> progress,  List<Bookmark> bookmarks,  List<Collection> collections,  List<Playlist> playlists,  List<Author> authors,  List<Series> series,  Map<String, List<Shelf>> shelves,  List<ListeningSession> sessions,  Map<String, List<Uri>> trackUris)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemorySeed() when $default != null:
return $default(_that.server,_that.user,_that.libraries,_that.items,_that.progress,_that.bookmarks,_that.collections,_that.playlists,_that.authors,_that.series,_that.shelves,_that.sessions,_that.trackUris);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ServerInfo server,  User user,  List<Library> libraries,  List<ItemDetail> items,  List<Progress> progress,  List<Bookmark> bookmarks,  List<Collection> collections,  List<Playlist> playlists,  List<Author> authors,  List<Series> series,  Map<String, List<Shelf>> shelves,  List<ListeningSession> sessions,  Map<String, List<Uri>> trackUris)  $default,) {final _that = this;
switch (_that) {
case _MemorySeed():
return $default(_that.server,_that.user,_that.libraries,_that.items,_that.progress,_that.bookmarks,_that.collections,_that.playlists,_that.authors,_that.series,_that.shelves,_that.sessions,_that.trackUris);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ServerInfo server,  User user,  List<Library> libraries,  List<ItemDetail> items,  List<Progress> progress,  List<Bookmark> bookmarks,  List<Collection> collections,  List<Playlist> playlists,  List<Author> authors,  List<Series> series,  Map<String, List<Shelf>> shelves,  List<ListeningSession> sessions,  Map<String, List<Uri>> trackUris)?  $default,) {final _that = this;
switch (_that) {
case _MemorySeed() when $default != null:
return $default(_that.server,_that.user,_that.libraries,_that.items,_that.progress,_that.bookmarks,_that.collections,_that.playlists,_that.authors,_that.series,_that.shelves,_that.sessions,_that.trackUris);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemorySeed implements MemorySeed {
  const _MemorySeed({required this.server, required this.user,  List<Library> libraries = const [],  List<ItemDetail> items = const [],  List<Progress> progress = const [],  List<Bookmark> bookmarks = const [],  List<Collection> collections = const [],  List<Playlist> playlists = const [],  List<Author> authors = const [],  List<Series> series = const [],  Map<String, List<Shelf>> shelves = const {},  List<ListeningSession> sessions = const [],  Map<String, List<Uri>> trackUris = const {}}): _libraries = libraries,_items = items,_progress = progress,_bookmarks = bookmarks,_collections = collections,_playlists = playlists,_authors = authors,_series = series,_shelves = shelves,_sessions = sessions,_trackUris = trackUris;
  factory _MemorySeed.fromJson(Map<String, dynamic> json) => _$MemorySeedFromJson(json);

@override final  ServerInfo server;
@override final  User user;
 final  List<Library> _libraries;
@override@JsonKey() List<Library> get libraries {
  if (_libraries is EqualUnmodifiableListView) return _libraries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_libraries);
}

 final  List<ItemDetail> _items;
@override@JsonKey() List<ItemDetail> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Progress> _progress;
@override@JsonKey() List<Progress> get progress {
  if (_progress is EqualUnmodifiableListView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progress);
}

 final  List<Bookmark> _bookmarks;
@override@JsonKey() List<Bookmark> get bookmarks {
  if (_bookmarks is EqualUnmodifiableListView) return _bookmarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookmarks);
}

 final  List<Collection> _collections;
@override@JsonKey() List<Collection> get collections {
  if (_collections is EqualUnmodifiableListView) return _collections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collections);
}

 final  List<Playlist> _playlists;
@override@JsonKey() List<Playlist> get playlists {
  if (_playlists is EqualUnmodifiableListView) return _playlists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playlists);
}

/// Richer author records (description, image); others come from items.
 final  List<Author> _authors;
/// Richer author records (description, image); others come from items.
@override@JsonKey() List<Author> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

/// Series descriptions; membership and order come from items.
 final  List<Series> _series;
/// Series descriptions; membership and order come from items.
@override@JsonKey() List<Series> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

/// Home shelves by library id. A library without an entry gets
/// continue-listening and recently-added shelves.
 final  Map<String, List<Shelf>> _shelves;
/// Home shelves by library id. A library without an entry gets
/// continue-listening and recently-added shelves.
@override@JsonKey() Map<String, List<Shelf>> get shelves {
  if (_shelves is EqualUnmodifiableMapView) return _shelves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_shelves);
}

/// Past listening, newest or oldest first.
 final  List<ListeningSession> _sessions;
/// Past listening, newest or oldest first.
@override@JsonKey() List<ListeningSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

/// Audio to play, by item id (or episode id for podcasts), one URI per
/// track in track order. Items without an entry get `memory:` URIs.
 final  Map<String, List<Uri>> _trackUris;
/// Audio to play, by item id (or episode id for podcasts), one URI per
/// track in track order. Items without an entry get `memory:` URIs.
@override@JsonKey() Map<String, List<Uri>> get trackUris {
  if (_trackUris is EqualUnmodifiableMapView) return _trackUris;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_trackUris);
}


/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemorySeedCopyWith<_MemorySeed> get copyWith => __$MemorySeedCopyWithImpl<_MemorySeed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemorySeedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemorySeed&&(identical(other.server, server) || other.server == server)&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other.libraries, _libraries)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.progress, _progress)&&const DeepCollectionEquality().equals(other.bookmarks, _bookmarks)&&const DeepCollectionEquality().equals(other.collections, _collections)&&const DeepCollectionEquality().equals(other.playlists, _playlists)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.shelves, _shelves)&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&const DeepCollectionEquality().equals(other.trackUris, _trackUris));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,server,user,const DeepCollectionEquality().hash(_libraries),const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_progress),const DeepCollectionEquality().hash(_bookmarks),const DeepCollectionEquality().hash(_collections),const DeepCollectionEquality().hash(_playlists),const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_shelves),const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_trackUris));
}

@override
String toString() {
    return 'MemorySeed(server: $server, user: $user, libraries: $libraries, items: $items, progress: $progress, bookmarks: $bookmarks, collections: $collections, playlists: $playlists, authors: $authors, series: $series, shelves: $shelves, sessions: $sessions, trackUris: $trackUris)';
}


}

/// @nodoc
abstract mixin class _$MemorySeedCopyWith<$Res> implements $MemorySeedCopyWith<$Res> {
  factory _$MemorySeedCopyWith(_MemorySeed value, $Res Function(_MemorySeed) _then) = __$MemorySeedCopyWithImpl;
@override @useResult
$Res call({
 ServerInfo server, User user, List<Library> libraries, List<ItemDetail> items, List<Progress> progress, List<Bookmark> bookmarks, List<Collection> collections, List<Playlist> playlists, List<Author> authors, List<Series> series, Map<String, List<Shelf>> shelves, List<ListeningSession> sessions, Map<String, List<Uri>> trackUris
});


@override $ServerInfoCopyWith<$Res> get server;@override $UserCopyWith<$Res> get user;

}
/// @nodoc
class __$MemorySeedCopyWithImpl<$Res>
    implements _$MemorySeedCopyWith<$Res> {
  __$MemorySeedCopyWithImpl(this._self, this._then);

  final _MemorySeed _self;
  final $Res Function(_MemorySeed) _then;

/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? user = null,Object? libraries = null,Object? items = null,Object? progress = null,Object? bookmarks = null,Object? collections = null,Object? playlists = null,Object? authors = null,Object? series = null,Object? shelves = null,Object? sessions = null,Object? trackUris = null,}) {
  return _then(_MemorySeed(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerInfo,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,libraries: null == libraries ? _self._libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<Library>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemDetail>,progress: null == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as List<Progress>,bookmarks: null == bookmarks ? _self._bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<Bookmark>,collections: null == collections ? _self._collections : collections // ignore: cast_nullable_to_non_nullable
as List<Collection>,playlists: null == playlists ? _self._playlists : playlists // ignore: cast_nullable_to_non_nullable
as List<Playlist>,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<Author>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<Series>,shelves: null == shelves ? _self._shelves : shelves // ignore: cast_nullable_to_non_nullable
as Map<String, List<Shelf>>,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<ListeningSession>,trackUris: null == trackUris ? _self._trackUris : trackUris // ignore: cast_nullable_to_non_nullable
as Map<String, List<Uri>>,
  ));
}

/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerInfoCopyWith<$Res> get server {
  
  return $ServerInfoCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of MemorySeed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
