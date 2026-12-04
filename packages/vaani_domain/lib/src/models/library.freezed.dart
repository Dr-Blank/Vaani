// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibrarySettings {

 bool get hideSingleBookSeries;
/// Create a copy of LibrarySettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibrarySettingsCopyWith<LibrarySettings> get copyWith => _$LibrarySettingsCopyWithImpl<LibrarySettings>(this as LibrarySettings, _$identity);

  /// Serializes this LibrarySettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibrarySettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibrarySettings&&(identical(other.hideSingleBookSeries, _this.hideSingleBookSeries) || other.hideSingleBookSeries == _this.hideSingleBookSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibrarySettings;
  return Object.hash(runtimeType,_this.hideSingleBookSeries);
}

@override
String toString() {
  final _this = this as LibrarySettings;
  return 'LibrarySettings(hideSingleBookSeries: ${_this.hideSingleBookSeries})';
}


}

/// @nodoc
abstract mixin class $LibrarySettingsCopyWith<$Res>  {
  factory $LibrarySettingsCopyWith(LibrarySettings value, $Res Function(LibrarySettings) _then) = _$LibrarySettingsCopyWithImpl;
@useResult
$Res call({
 bool hideSingleBookSeries
});




}
/// @nodoc
class _$LibrarySettingsCopyWithImpl<$Res>
    implements $LibrarySettingsCopyWith<$Res> {
  _$LibrarySettingsCopyWithImpl(this._self, this._then);

  final LibrarySettings _self;
  final $Res Function(LibrarySettings) _then;

/// Create a copy of LibrarySettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hideSingleBookSeries = null,}) {
  return _then(LibrarySettings(
hideSingleBookSeries: null == hideSingleBookSeries ? _self.hideSingleBookSeries : hideSingleBookSeries // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LibrarySettings].
extension LibrarySettingsPatterns on LibrarySettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibrarySettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibrarySettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibrarySettings value)  $default,){
final _that = this;
switch (_that) {
case _LibrarySettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibrarySettings value)?  $default,){
final _that = this;
switch (_that) {
case _LibrarySettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hideSingleBookSeries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibrarySettings() when $default != null:
return $default(_that.hideSingleBookSeries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hideSingleBookSeries)  $default,) {final _that = this;
switch (_that) {
case _LibrarySettings():
return $default(_that.hideSingleBookSeries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hideSingleBookSeries)?  $default,) {final _that = this;
switch (_that) {
case _LibrarySettings() when $default != null:
return $default(_that.hideSingleBookSeries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibrarySettings implements LibrarySettings {
  const _LibrarySettings({this.hideSingleBookSeries = false});
  factory _LibrarySettings.fromJson(Map<String, dynamic> json) => _$LibrarySettingsFromJson(json);

@override@JsonKey() final  bool hideSingleBookSeries;

/// Create a copy of LibrarySettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibrarySettingsCopyWith<_LibrarySettings> get copyWith => __$LibrarySettingsCopyWithImpl<_LibrarySettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibrarySettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibrarySettings&&(identical(other.hideSingleBookSeries, hideSingleBookSeries) || other.hideSingleBookSeries == hideSingleBookSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hideSingleBookSeries);
}

@override
String toString() {
    return 'LibrarySettings(hideSingleBookSeries: $hideSingleBookSeries)';
}


}

/// @nodoc
abstract mixin class _$LibrarySettingsCopyWith<$Res> implements $LibrarySettingsCopyWith<$Res> {
  factory _$LibrarySettingsCopyWith(_LibrarySettings value, $Res Function(_LibrarySettings) _then) = __$LibrarySettingsCopyWithImpl;
@override @useResult
$Res call({
 bool hideSingleBookSeries
});




}
/// @nodoc
class __$LibrarySettingsCopyWithImpl<$Res>
    implements _$LibrarySettingsCopyWith<$Res> {
  __$LibrarySettingsCopyWithImpl(this._self, this._then);

  final _LibrarySettings _self;
  final $Res Function(_LibrarySettings) _then;

/// Create a copy of LibrarySettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hideSingleBookSeries = null,}) {
  return _then(_LibrarySettings(
hideSingleBookSeries: null == hideSingleBookSeries ? _self.hideSingleBookSeries : hideSingleBookSeries // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Library {

 LibraryId get id; String get name; MediaKind get mediaKind;/// Backend icon name; the app maps it to a glyph and falls back if unknown.
 String? get icon; int get displayOrder; LibrarySettings get settings;
/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryCopyWith<Library> get copyWith => _$LibraryCopyWithImpl<Library>(this as Library, _$identity);

  /// Serializes this Library to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Library;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Library&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.mediaKind, _this.mediaKind) || other.mediaKind == _this.mediaKind)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Library;
  return Object.hash(runtimeType,_this.id,_this.name,_this.mediaKind,_this.icon,_this.displayOrder,_this.settings);
}

@override
String toString() {
  final _this = this as Library;
  return 'Library(id: ${_this.id}, name: ${_this.name}, mediaKind: ${_this.mediaKind}, icon: ${_this.icon}, displayOrder: ${_this.displayOrder}, settings: ${_this.settings})';
}


}

/// @nodoc
abstract mixin class $LibraryCopyWith<$Res>  {
  factory $LibraryCopyWith(Library value, $Res Function(Library) _then) = _$LibraryCopyWithImpl;
@useResult
$Res call({
 LibraryId id, String name, MediaKind mediaKind, String? icon, int displayOrder, LibrarySettings settings
});


$LibrarySettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$LibraryCopyWithImpl<$Res>
    implements $LibraryCopyWith<$Res> {
  _$LibraryCopyWithImpl(this._self, this._then);

  final Library _self;
  final $Res Function(Library) _then;

/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? mediaKind = null,Object? icon = freezed,Object? displayOrder = null,Object? settings = null,}) {
  return _then(Library(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,mediaKind: null == mediaKind ? _self.mediaKind : mediaKind // ignore: cast_nullable_to_non_nullable
as MediaKind,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LibrarySettings,
  ));
}
/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibrarySettingsCopyWith<$Res> get settings {
  
  return $LibrarySettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [Library].
extension LibraryPatterns on Library {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Library value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Library() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Library value)  $default,){
final _that = this;
switch (_that) {
case _Library():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Library value)?  $default,){
final _that = this;
switch (_that) {
case _Library() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryId id,  String name,  MediaKind mediaKind,  String? icon,  int displayOrder,  LibrarySettings settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Library() when $default != null:
return $default(_that.id,_that.name,_that.mediaKind,_that.icon,_that.displayOrder,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryId id,  String name,  MediaKind mediaKind,  String? icon,  int displayOrder,  LibrarySettings settings)  $default,) {final _that = this;
switch (_that) {
case _Library():
return $default(_that.id,_that.name,_that.mediaKind,_that.icon,_that.displayOrder,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryId id,  String name,  MediaKind mediaKind,  String? icon,  int displayOrder,  LibrarySettings settings)?  $default,) {final _that = this;
switch (_that) {
case _Library() when $default != null:
return $default(_that.id,_that.name,_that.mediaKind,_that.icon,_that.displayOrder,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Library implements Library {
  const _Library({required this.id, required this.name, required this.mediaKind, this.icon, this.displayOrder = 0, this.settings = const LibrarySettings()});
  factory _Library.fromJson(Map<String, dynamic> json) => _$LibraryFromJson(json);

@override final  LibraryId id;
@override final  String name;
@override final  MediaKind mediaKind;
/// Backend icon name; the app maps it to a glyph and falls back if unknown.
@override final  String? icon;
@override@JsonKey() final  int displayOrder;
@override@JsonKey() final  LibrarySettings settings;

/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryCopyWith<_Library> get copyWith => __$LibraryCopyWithImpl<_Library>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Library&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.mediaKind, mediaKind) || other.mediaKind == mediaKind)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,mediaKind,icon,displayOrder,settings);
}

@override
String toString() {
    return 'Library(id: $id, name: $name, mediaKind: $mediaKind, icon: $icon, displayOrder: $displayOrder, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$LibraryCopyWith<$Res> implements $LibraryCopyWith<$Res> {
  factory _$LibraryCopyWith(_Library value, $Res Function(_Library) _then) = __$LibraryCopyWithImpl;
@override @useResult
$Res call({
 LibraryId id, String name, MediaKind mediaKind, String? icon, int displayOrder, LibrarySettings settings
});


@override $LibrarySettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$LibraryCopyWithImpl<$Res>
    implements _$LibraryCopyWith<$Res> {
  __$LibraryCopyWithImpl(this._self, this._then);

  final _Library _self;
  final $Res Function(_Library) _then;

/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? mediaKind = null,Object? icon = freezed,Object? displayOrder = null,Object? settings = null,}) {
  return _then(_Library(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LibraryId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,mediaKind: null == mediaKind ? _self.mediaKind : mediaKind // ignore: cast_nullable_to_non_nullable
as MediaKind,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LibrarySettings,
  ));
}

/// Create a copy of Library
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibrarySettingsCopyWith<$Res> get settings {
  
  return $LibrarySettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// @nodoc
mixin _$LibraryFilterValues {

 List<String> get authors; List<String> get series; List<String> get narrators; List<String> get genres; List<String> get tags; List<String> get languages; List<String> get publishers;
/// Create a copy of LibraryFilterValues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFilterValuesCopyWith<LibraryFilterValues> get copyWith => _$LibraryFilterValuesCopyWithImpl<LibraryFilterValues>(this as LibraryFilterValues, _$identity);

  /// Serializes this LibraryFilterValues to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryFilterValues;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFilterValues&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.publishers, _this.publishers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryFilterValues;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.publishers));
}

@override
String toString() {
  final _this = this as LibraryFilterValues;
  return 'LibraryFilterValues(authors: ${_this.authors}, series: ${_this.series}, narrators: ${_this.narrators}, genres: ${_this.genres}, tags: ${_this.tags}, languages: ${_this.languages}, publishers: ${_this.publishers})';
}


}

/// @nodoc
abstract mixin class $LibraryFilterValuesCopyWith<$Res>  {
  factory $LibraryFilterValuesCopyWith(LibraryFilterValues value, $Res Function(LibraryFilterValues) _then) = _$LibraryFilterValuesCopyWithImpl;
@useResult
$Res call({
 List<String> authors, List<String> series, List<String> narrators, List<String> genres, List<String> tags, List<String> languages, List<String> publishers
});




}
/// @nodoc
class _$LibraryFilterValuesCopyWithImpl<$Res>
    implements $LibraryFilterValuesCopyWith<$Res> {
  _$LibraryFilterValuesCopyWithImpl(this._self, this._then);

  final LibraryFilterValues _self;
  final $Res Function(LibraryFilterValues) _then;

/// Create a copy of LibraryFilterValues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authors = null,Object? series = null,Object? narrators = null,Object? genres = null,Object? tags = null,Object? languages = null,Object? publishers = null,}) {
  return _then(LibraryFilterValues(
authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self.publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryFilterValues].
extension LibraryFilterValuesPatterns on LibraryFilterValues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryFilterValues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryFilterValues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryFilterValues value)  $default,){
final _that = this;
switch (_that) {
case _LibraryFilterValues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryFilterValues value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryFilterValues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> authors,  List<String> series,  List<String> narrators,  List<String> genres,  List<String> tags,  List<String> languages,  List<String> publishers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryFilterValues() when $default != null:
return $default(_that.authors,_that.series,_that.narrators,_that.genres,_that.tags,_that.languages,_that.publishers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> authors,  List<String> series,  List<String> narrators,  List<String> genres,  List<String> tags,  List<String> languages,  List<String> publishers)  $default,) {final _that = this;
switch (_that) {
case _LibraryFilterValues():
return $default(_that.authors,_that.series,_that.narrators,_that.genres,_that.tags,_that.languages,_that.publishers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> authors,  List<String> series,  List<String> narrators,  List<String> genres,  List<String> tags,  List<String> languages,  List<String> publishers)?  $default,) {final _that = this;
switch (_that) {
case _LibraryFilterValues() when $default != null:
return $default(_that.authors,_that.series,_that.narrators,_that.genres,_that.tags,_that.languages,_that.publishers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryFilterValues implements LibraryFilterValues {
  const _LibraryFilterValues({ List<String> authors = const [],  List<String> series = const [],  List<String> narrators = const [],  List<String> genres = const [],  List<String> tags = const [],  List<String> languages = const [],  List<String> publishers = const []}): _authors = authors,_series = series,_narrators = narrators,_genres = genres,_tags = tags,_languages = languages,_publishers = publishers;
  factory _LibraryFilterValues.fromJson(Map<String, dynamic> json) => _$LibraryFilterValuesFromJson(json);

 final  List<String> _authors;
@override@JsonKey() List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _series;
@override@JsonKey() List<String> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<String> _narrators;
@override@JsonKey() List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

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

 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<String> _publishers;
@override@JsonKey() List<String> get publishers {
  if (_publishers is EqualUnmodifiableListView) return _publishers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishers);
}


/// Create a copy of LibraryFilterValues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryFilterValuesCopyWith<_LibraryFilterValues> get copyWith => __$LibraryFilterValuesCopyWithImpl<_LibraryFilterValues>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryFilterValuesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryFilterValues&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.publishers, _publishers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_publishers));
}

@override
String toString() {
    return 'LibraryFilterValues(authors: $authors, series: $series, narrators: $narrators, genres: $genres, tags: $tags, languages: $languages, publishers: $publishers)';
}


}

/// @nodoc
abstract mixin class _$LibraryFilterValuesCopyWith<$Res> implements $LibraryFilterValuesCopyWith<$Res> {
  factory _$LibraryFilterValuesCopyWith(_LibraryFilterValues value, $Res Function(_LibraryFilterValues) _then) = __$LibraryFilterValuesCopyWithImpl;
@override @useResult
$Res call({
 List<String> authors, List<String> series, List<String> narrators, List<String> genres, List<String> tags, List<String> languages, List<String> publishers
});




}
/// @nodoc
class __$LibraryFilterValuesCopyWithImpl<$Res>
    implements _$LibraryFilterValuesCopyWith<$Res> {
  __$LibraryFilterValuesCopyWithImpl(this._self, this._then);

  final _LibraryFilterValues _self;
  final $Res Function(_LibraryFilterValues) _then;

/// Create a copy of LibraryFilterValues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authors = null,Object? series = null,Object? narrators = null,Object? genres = null,Object? tags = null,Object? languages = null,Object? publishers = null,}) {
  return _then(_LibraryFilterValues(
authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self._publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
