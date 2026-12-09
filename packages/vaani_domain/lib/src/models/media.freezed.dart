// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageRef {

/// Relative to the server URL, without a leading `/`.
 String get path;/// Query parameter the server reads for width, if it can resize.
 String? get widthParam;/// Query parameter the server reads for output format, if it can convert.
 String? get formatParam; Map<String, String> get headers;
/// Create a copy of ImageRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageRefCopyWith<ImageRef> get copyWith => _$ImageRefCopyWithImpl<ImageRef>(this as ImageRef, _$identity);

  /// Serializes this ImageRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageRef&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.widthParam, _this.widthParam) || other.widthParam == _this.widthParam)&&(identical(other.formatParam, _this.formatParam) || other.formatParam == _this.formatParam)&&const DeepCollectionEquality().equals(other.headers, _this.headers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageRef;
  return Object.hash(runtimeType,_this.path,_this.widthParam,_this.formatParam,const DeepCollectionEquality().hash(_this.headers));
}

@override
String toString() {
  final _this = this as ImageRef;
  return 'ImageRef(path: ${_this.path}, widthParam: ${_this.widthParam}, formatParam: ${_this.formatParam}, headers: ${_this.headers})';
}


}

/// @nodoc
abstract mixin class $ImageRefCopyWith<$Res>  {
  factory $ImageRefCopyWith(ImageRef value, $Res Function(ImageRef) _then) = _$ImageRefCopyWithImpl;
@useResult
$Res call({
 String path, String? widthParam, String? formatParam, Map<String, String> headers
});




}
/// @nodoc
class _$ImageRefCopyWithImpl<$Res>
    implements $ImageRefCopyWith<$Res> {
  _$ImageRefCopyWithImpl(this._self, this._then);

  final ImageRef _self;
  final $Res Function(ImageRef) _then;

/// Create a copy of ImageRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? widthParam = freezed,Object? formatParam = freezed,Object? headers = null,}) {
  return _then(ImageRef(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,widthParam: freezed == widthParam ? _self.widthParam : widthParam // ignore: cast_nullable_to_non_nullable
as String?,formatParam: freezed == formatParam ? _self.formatParam : formatParam // ignore: cast_nullable_to_non_nullable
as String?,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageRef].
extension ImageRefPatterns on ImageRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageRef value)  $default,){
final _that = this;
switch (_that) {
case _ImageRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageRef value)?  $default,){
final _that = this;
switch (_that) {
case _ImageRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String? widthParam,  String? formatParam,  Map<String, String> headers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageRef() when $default != null:
return $default(_that.path,_that.widthParam,_that.formatParam,_that.headers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String? widthParam,  String? formatParam,  Map<String, String> headers)  $default,) {final _that = this;
switch (_that) {
case _ImageRef():
return $default(_that.path,_that.widthParam,_that.formatParam,_that.headers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String? widthParam,  String? formatParam,  Map<String, String> headers)?  $default,) {final _that = this;
switch (_that) {
case _ImageRef() when $default != null:
return $default(_that.path,_that.widthParam,_that.formatParam,_that.headers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageRef extends ImageRef {
  const _ImageRef({required this.path, this.widthParam, this.formatParam,  Map<String, String> headers = const {}}): _headers = headers,super._();
  factory _ImageRef.fromJson(Map<String, dynamic> json) => _$ImageRefFromJson(json);

/// Relative to the server URL, without a leading `/`.
@override final  String path;
/// Query parameter the server reads for width, if it can resize.
@override final  String? widthParam;
/// Query parameter the server reads for output format, if it can convert.
@override final  String? formatParam;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}


/// Create a copy of ImageRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageRefCopyWith<_ImageRef> get copyWith => __$ImageRefCopyWithImpl<_ImageRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageRef&&(identical(other.path, path) || other.path == path)&&(identical(other.widthParam, widthParam) || other.widthParam == widthParam)&&(identical(other.formatParam, formatParam) || other.formatParam == formatParam)&&const DeepCollectionEquality().equals(other.headers, _headers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,widthParam,formatParam,const DeepCollectionEquality().hash(_headers));
}

@override
String toString() {
    return 'ImageRef(path: $path, widthParam: $widthParam, formatParam: $formatParam, headers: $headers)';
}


}

/// @nodoc
abstract mixin class _$ImageRefCopyWith<$Res> implements $ImageRefCopyWith<$Res> {
  factory _$ImageRefCopyWith(_ImageRef value, $Res Function(_ImageRef) _then) = __$ImageRefCopyWithImpl;
@override @useResult
$Res call({
 String path, String? widthParam, String? formatParam, Map<String, String> headers
});




}
/// @nodoc
class __$ImageRefCopyWithImpl<$Res>
    implements _$ImageRefCopyWith<$Res> {
  __$ImageRefCopyWithImpl(this._self, this._then);

  final _ImageRef _self;
  final $Res Function(_ImageRef) _then;

/// Create a copy of ImageRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? widthParam = freezed,Object? formatParam = freezed,Object? headers = null,}) {
  return _then(_ImageRef(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,widthParam: freezed == widthParam ? _self.widthParam : widthParam // ignore: cast_nullable_to_non_nullable
as String?,formatParam: freezed == formatParam ? _self.formatParam : formatParam // ignore: cast_nullable_to_non_nullable
as String?,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}


/// @nodoc
mixin _$AuthorRef {

 AuthorId? get id; String get name;
/// Create a copy of AuthorRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorRefCopyWith<AuthorRef> get copyWith => _$AuthorRefCopyWithImpl<AuthorRef>(this as AuthorRef, _$identity);

  /// Serializes this AuthorRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthorRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthorRef;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as AuthorRef;
  return 'AuthorRef(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AuthorRefCopyWith<$Res>  {
  factory $AuthorRefCopyWith(AuthorRef value, $Res Function(AuthorRef) _then) = _$AuthorRefCopyWithImpl;
@useResult
$Res call({
 AuthorId? id, String name
});




}
/// @nodoc
class _$AuthorRefCopyWithImpl<$Res>
    implements $AuthorRefCopyWith<$Res> {
  _$AuthorRefCopyWithImpl(this._self, this._then);

  final AuthorRef _self;
  final $Res Function(AuthorRef) _then;

/// Create a copy of AuthorRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(AuthorRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AuthorId?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorRef].
extension AuthorRefPatterns on AuthorRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorRef value)  $default,){
final _that = this;
switch (_that) {
case _AuthorRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorRef value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthorId? id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorRef() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthorId? id,  String name)  $default,) {final _that = this;
switch (_that) {
case _AuthorRef():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthorId? id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _AuthorRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorRef implements AuthorRef {
  const _AuthorRef({this.id, required this.name});
  factory _AuthorRef.fromJson(Map<String, dynamic> json) => _$AuthorRefFromJson(json);

@override final  AuthorId? id;
@override final  String name;

/// Create a copy of AuthorRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorRefCopyWith<_AuthorRef> get copyWith => __$AuthorRefCopyWithImpl<_AuthorRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'AuthorRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AuthorRefCopyWith<$Res> implements $AuthorRefCopyWith<$Res> {
  factory _$AuthorRefCopyWith(_AuthorRef value, $Res Function(_AuthorRef) _then) = __$AuthorRefCopyWithImpl;
@override @useResult
$Res call({
 AuthorId? id, String name
});




}
/// @nodoc
class __$AuthorRefCopyWithImpl<$Res>
    implements _$AuthorRefCopyWith<$Res> {
  __$AuthorRefCopyWithImpl(this._self, this._then);

  final _AuthorRef _self;
  final $Res Function(_AuthorRef) _then;

/// Create a copy of AuthorRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(_AuthorRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AuthorId?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SeriesRef {

 SeriesId? get id; String get name;/// Free text on ABS: "1", "2.5", "1-3".
 String? get sequence;
/// Create a copy of SeriesRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesRefCopyWith<SeriesRef> get copyWith => _$SeriesRefCopyWithImpl<SeriesRef>(this as SeriesRef, _$identity);

  /// Serializes this SeriesRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeriesRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeriesRef;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sequence);
}

@override
String toString() {
  final _this = this as SeriesRef;
  return 'SeriesRef(id: ${_this.id}, name: ${_this.name}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $SeriesRefCopyWith<$Res>  {
  factory $SeriesRefCopyWith(SeriesRef value, $Res Function(SeriesRef) _then) = _$SeriesRefCopyWithImpl;
@useResult
$Res call({
 SeriesId? id, String name, String? sequence
});




}
/// @nodoc
class _$SeriesRefCopyWithImpl<$Res>
    implements $SeriesRefCopyWith<$Res> {
  _$SeriesRefCopyWithImpl(this._self, this._then);

  final SeriesRef _self;
  final $Res Function(SeriesRef) _then;

/// Create a copy of SeriesRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? sequence = freezed,}) {
  return _then(SeriesRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesRef].
extension SeriesRefPatterns on SeriesRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesRef value)  $default,){
final _that = this;
switch (_that) {
case _SeriesRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesRef value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SeriesId? id,  String name,  String? sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesRef() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SeriesId? id,  String name,  String? sequence)  $default,) {final _that = this;
switch (_that) {
case _SeriesRef():
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SeriesId? id,  String name,  String? sequence)?  $default,) {final _that = this;
switch (_that) {
case _SeriesRef() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeriesRef implements SeriesRef {
  const _SeriesRef({this.id, required this.name, this.sequence});
  factory _SeriesRef.fromJson(Map<String, dynamic> json) => _$SeriesRefFromJson(json);

@override final  SeriesId? id;
@override final  String name;
/// Free text on ABS: "1", "2.5", "1-3".
@override final  String? sequence;

/// Create a copy of SeriesRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesRefCopyWith<_SeriesRef> get copyWith => __$SeriesRefCopyWithImpl<_SeriesRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sequence);
}

@override
String toString() {
    return 'SeriesRef(id: $id, name: $name, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$SeriesRefCopyWith<$Res> implements $SeriesRefCopyWith<$Res> {
  factory _$SeriesRefCopyWith(_SeriesRef value, $Res Function(_SeriesRef) _then) = __$SeriesRefCopyWithImpl;
@override @useResult
$Res call({
 SeriesId? id, String name, String? sequence
});




}
/// @nodoc
class __$SeriesRefCopyWithImpl<$Res>
    implements _$SeriesRefCopyWith<$Res> {
  __$SeriesRefCopyWithImpl(this._self, this._then);

  final _SeriesRef _self;
  final $Res Function(_SeriesRef) _then;

/// Create a copy of SeriesRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? sequence = freezed,}) {
  return _then(_SeriesRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SeriesId?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Chapter {

 int get index; Duration get start; Duration get end; String get title;
/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterCopyWith<Chapter> get copyWith => _$ChapterCopyWithImpl<Chapter>(this as Chapter, _$identity);

  /// Serializes this Chapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Chapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Chapter&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Chapter;
  return Object.hash(runtimeType,_this.index,_this.start,_this.end,_this.title);
}

@override
String toString() {
  final _this = this as Chapter;
  return 'Chapter(index: ${_this.index}, start: ${_this.start}, end: ${_this.end}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $ChapterCopyWith<$Res>  {
  factory $ChapterCopyWith(Chapter value, $Res Function(Chapter) _then) = _$ChapterCopyWithImpl;
@useResult
$Res call({
 int index, Duration start, Duration end, String title
});




}
/// @nodoc
class _$ChapterCopyWithImpl<$Res>
    implements $ChapterCopyWith<$Res> {
  _$ChapterCopyWithImpl(this._self, this._then);

  final Chapter _self;
  final $Res Function(Chapter) _then;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? start = null,Object? end = null,Object? title = null,}) {
  return _then(Chapter(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as Duration,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as Duration,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Chapter].
extension ChapterPatterns on Chapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Chapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Chapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Chapter value)  $default,){
final _that = this;
switch (_that) {
case _Chapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Chapter value)?  $default,){
final _that = this;
switch (_that) {
case _Chapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  Duration start,  Duration end,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Chapter() when $default != null:
return $default(_that.index,_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  Duration start,  Duration end,  String title)  $default,) {final _that = this;
switch (_that) {
case _Chapter():
return $default(_that.index,_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  Duration start,  Duration end,  String title)?  $default,) {final _that = this;
switch (_that) {
case _Chapter() when $default != null:
return $default(_that.index,_that.start,_that.end,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Chapter implements Chapter {
  const _Chapter({required this.index, required this.start, required this.end, required this.title});
  factory _Chapter.fromJson(Map<String, dynamic> json) => _$ChapterFromJson(json);

@override final  int index;
@override final  Duration start;
@override final  Duration end;
@override final  String title;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterCopyWith<_Chapter> get copyWith => __$ChapterCopyWithImpl<_Chapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Chapter&&(identical(other.index, index) || other.index == index)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,start,end,title);
}

@override
String toString() {
    return 'Chapter(index: $index, start: $start, end: $end, title: $title)';
}


}

/// @nodoc
abstract mixin class _$ChapterCopyWith<$Res> implements $ChapterCopyWith<$Res> {
  factory _$ChapterCopyWith(_Chapter value, $Res Function(_Chapter) _then) = __$ChapterCopyWithImpl;
@override @useResult
$Res call({
 int index, Duration start, Duration end, String title
});




}
/// @nodoc
class __$ChapterCopyWithImpl<$Res>
    implements _$ChapterCopyWith<$Res> {
  __$ChapterCopyWithImpl(this._self, this._then);

  final _Chapter _self;
  final $Res Function(_Chapter) _then;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? start = null,Object? end = null,Object? title = null,}) {
  return _then(_Chapter(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as Duration,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as Duration,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TrackInfo {

 int get index;/// Where the track starts within the whole book.
 Duration get startOffset; Duration get duration; String? get mimeType;/// As the server names it, e.g. `mp3`, `aac`.
 String? get codec; int? get size; String? get fileName;
/// Create a copy of TrackInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackInfoCopyWith<TrackInfo> get copyWith => _$TrackInfoCopyWithImpl<TrackInfo>(this as TrackInfo, _$identity);

  /// Serializes this TrackInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackInfo&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.startOffset, _this.startOffset) || other.startOffset == _this.startOffset)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.codec, _this.codec) || other.codec == _this.codec)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackInfo;
  return Object.hash(runtimeType,_this.index,_this.startOffset,_this.duration,_this.mimeType,_this.codec,_this.size,_this.fileName);
}

@override
String toString() {
  final _this = this as TrackInfo;
  return 'TrackInfo(index: ${_this.index}, startOffset: ${_this.startOffset}, duration: ${_this.duration}, mimeType: ${_this.mimeType}, codec: ${_this.codec}, size: ${_this.size}, fileName: ${_this.fileName})';
}


}

/// @nodoc
abstract mixin class $TrackInfoCopyWith<$Res>  {
  factory $TrackInfoCopyWith(TrackInfo value, $Res Function(TrackInfo) _then) = _$TrackInfoCopyWithImpl;
@useResult
$Res call({
 int index, Duration startOffset, Duration duration, String? mimeType, String? codec, int? size, String? fileName
});




}
/// @nodoc
class _$TrackInfoCopyWithImpl<$Res>
    implements $TrackInfoCopyWith<$Res> {
  _$TrackInfoCopyWithImpl(this._self, this._then);

  final TrackInfo _self;
  final $Res Function(TrackInfo) _then;

/// Create a copy of TrackInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? startOffset = null,Object? duration = null,Object? mimeType = freezed,Object? codec = freezed,Object? size = freezed,Object? fileName = freezed,}) {
  return _then(TrackInfo(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackInfo].
extension TrackInfoPatterns on TrackInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackInfo value)  $default,){
final _that = this;
switch (_that) {
case _TrackInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackInfo value)?  $default,){
final _that = this;
switch (_that) {
case _TrackInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  Duration startOffset,  Duration duration,  String? mimeType,  String? codec,  int? size,  String? fileName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackInfo() when $default != null:
return $default(_that.index,_that.startOffset,_that.duration,_that.mimeType,_that.codec,_that.size,_that.fileName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  Duration startOffset,  Duration duration,  String? mimeType,  String? codec,  int? size,  String? fileName)  $default,) {final _that = this;
switch (_that) {
case _TrackInfo():
return $default(_that.index,_that.startOffset,_that.duration,_that.mimeType,_that.codec,_that.size,_that.fileName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  Duration startOffset,  Duration duration,  String? mimeType,  String? codec,  int? size,  String? fileName)?  $default,) {final _that = this;
switch (_that) {
case _TrackInfo() when $default != null:
return $default(_that.index,_that.startOffset,_that.duration,_that.mimeType,_that.codec,_that.size,_that.fileName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackInfo implements TrackInfo {
  const _TrackInfo({required this.index, required this.startOffset, required this.duration, this.mimeType, this.codec, this.size, this.fileName});
  factory _TrackInfo.fromJson(Map<String, dynamic> json) => _$TrackInfoFromJson(json);

@override final  int index;
/// Where the track starts within the whole book.
@override final  Duration startOffset;
@override final  Duration duration;
@override final  String? mimeType;
/// As the server names it, e.g. `mp3`, `aac`.
@override final  String? codec;
@override final  int? size;
@override final  String? fileName;

/// Create a copy of TrackInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackInfoCopyWith<_TrackInfo> get copyWith => __$TrackInfoCopyWithImpl<_TrackInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackInfo&&(identical(other.index, index) || other.index == index)&&(identical(other.startOffset, startOffset) || other.startOffset == startOffset)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.codec, codec) || other.codec == codec)&&(identical(other.size, size) || other.size == size)&&(identical(other.fileName, fileName) || other.fileName == fileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,startOffset,duration,mimeType,codec,size,fileName);
}

@override
String toString() {
    return 'TrackInfo(index: $index, startOffset: $startOffset, duration: $duration, mimeType: $mimeType, codec: $codec, size: $size, fileName: $fileName)';
}


}

/// @nodoc
abstract mixin class _$TrackInfoCopyWith<$Res> implements $TrackInfoCopyWith<$Res> {
  factory _$TrackInfoCopyWith(_TrackInfo value, $Res Function(_TrackInfo) _then) = __$TrackInfoCopyWithImpl;
@override @useResult
$Res call({
 int index, Duration startOffset, Duration duration, String? mimeType, String? codec, int? size, String? fileName
});




}
/// @nodoc
class __$TrackInfoCopyWithImpl<$Res>
    implements _$TrackInfoCopyWith<$Res> {
  __$TrackInfoCopyWithImpl(this._self, this._then);

  final _TrackInfo _self;
  final $Res Function(_TrackInfo) _then;

/// Create a copy of TrackInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? startOffset = null,Object? duration = null,Object? mimeType = freezed,Object? codec = freezed,Object? size = freezed,Object? fileName = freezed,}) {
  return _then(_TrackInfo(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EbookFile {

 String get format; int? get size; String? get fileName;
/// Create a copy of EbookFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EbookFileCopyWith<EbookFile> get copyWith => _$EbookFileCopyWithImpl<EbookFile>(this as EbookFile, _$identity);

  /// Serializes this EbookFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EbookFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EbookFile&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EbookFile;
  return Object.hash(runtimeType,_this.format,_this.size,_this.fileName);
}

@override
String toString() {
  final _this = this as EbookFile;
  return 'EbookFile(format: ${_this.format}, size: ${_this.size}, fileName: ${_this.fileName})';
}


}

/// @nodoc
abstract mixin class $EbookFileCopyWith<$Res>  {
  factory $EbookFileCopyWith(EbookFile value, $Res Function(EbookFile) _then) = _$EbookFileCopyWithImpl;
@useResult
$Res call({
 String format, int? size, String? fileName
});




}
/// @nodoc
class _$EbookFileCopyWithImpl<$Res>
    implements $EbookFileCopyWith<$Res> {
  _$EbookFileCopyWithImpl(this._self, this._then);

  final EbookFile _self;
  final $Res Function(EbookFile) _then;

/// Create a copy of EbookFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? size = freezed,Object? fileName = freezed,}) {
  return _then(EbookFile(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EbookFile].
extension EbookFilePatterns on EbookFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EbookFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EbookFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EbookFile value)  $default,){
final _that = this;
switch (_that) {
case _EbookFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EbookFile value)?  $default,){
final _that = this;
switch (_that) {
case _EbookFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String format,  int? size,  String? fileName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EbookFile() when $default != null:
return $default(_that.format,_that.size,_that.fileName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String format,  int? size,  String? fileName)  $default,) {final _that = this;
switch (_that) {
case _EbookFile():
return $default(_that.format,_that.size,_that.fileName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String format,  int? size,  String? fileName)?  $default,) {final _that = this;
switch (_that) {
case _EbookFile() when $default != null:
return $default(_that.format,_that.size,_that.fileName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EbookFile implements EbookFile {
  const _EbookFile({required this.format, this.size, this.fileName});
  factory _EbookFile.fromJson(Map<String, dynamic> json) => _$EbookFileFromJson(json);

@override final  String format;
@override final  int? size;
@override final  String? fileName;

/// Create a copy of EbookFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EbookFileCopyWith<_EbookFile> get copyWith => __$EbookFileCopyWithImpl<_EbookFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EbookFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EbookFile&&(identical(other.format, format) || other.format == format)&&(identical(other.size, size) || other.size == size)&&(identical(other.fileName, fileName) || other.fileName == fileName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,format,size,fileName);
}

@override
String toString() {
    return 'EbookFile(format: $format, size: $size, fileName: $fileName)';
}


}

/// @nodoc
abstract mixin class _$EbookFileCopyWith<$Res> implements $EbookFileCopyWith<$Res> {
  factory _$EbookFileCopyWith(_EbookFile value, $Res Function(_EbookFile) _then) = __$EbookFileCopyWithImpl;
@override @useResult
$Res call({
 String format, int? size, String? fileName
});




}
/// @nodoc
class __$EbookFileCopyWithImpl<$Res>
    implements _$EbookFileCopyWith<$Res> {
  __$EbookFileCopyWithImpl(this._self, this._then);

  final _EbookFile _self;
  final $Res Function(_EbookFile) _then;

/// Create a copy of EbookFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? size = freezed,Object? fileName = freezed,}) {
  return _then(_EbookFile(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LibraryFile {

 String get fileName; String get fileType; int? get size;
/// Create a copy of LibraryFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFileCopyWith<LibraryFile> get copyWith => _$LibraryFileCopyWithImpl<LibraryFile>(this as LibraryFile, _$identity);

  /// Serializes this LibraryFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFile&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.fileType, _this.fileType) || other.fileType == _this.fileType)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryFile;
  return Object.hash(runtimeType,_this.fileName,_this.fileType,_this.size);
}

@override
String toString() {
  final _this = this as LibraryFile;
  return 'LibraryFile(fileName: ${_this.fileName}, fileType: ${_this.fileType}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $LibraryFileCopyWith<$Res>  {
  factory $LibraryFileCopyWith(LibraryFile value, $Res Function(LibraryFile) _then) = _$LibraryFileCopyWithImpl;
@useResult
$Res call({
 String fileName, String fileType, int? size
});




}
/// @nodoc
class _$LibraryFileCopyWithImpl<$Res>
    implements $LibraryFileCopyWith<$Res> {
  _$LibraryFileCopyWithImpl(this._self, this._then);

  final LibraryFile _self;
  final $Res Function(LibraryFile) _then;

/// Create a copy of LibraryFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileName = null,Object? fileType = null,Object? size = freezed,}) {
  return _then(LibraryFile(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryFile].
extension LibraryFilePatterns on LibraryFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryFile value)  $default,){
final _that = this;
switch (_that) {
case _LibraryFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryFile value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fileName,  String fileType,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryFile() when $default != null:
return $default(_that.fileName,_that.fileType,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fileName,  String fileType,  int? size)  $default,) {final _that = this;
switch (_that) {
case _LibraryFile():
return $default(_that.fileName,_that.fileType,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fileName,  String fileType,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _LibraryFile() when $default != null:
return $default(_that.fileName,_that.fileType,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryFile implements LibraryFile {
  const _LibraryFile({required this.fileName, required this.fileType, this.size});
  factory _LibraryFile.fromJson(Map<String, dynamic> json) => _$LibraryFileFromJson(json);

@override final  String fileName;
@override final  String fileType;
@override final  int? size;

/// Create a copy of LibraryFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryFileCopyWith<_LibraryFile> get copyWith => __$LibraryFileCopyWithImpl<_LibraryFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryFile&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fileName,fileType,size);
}

@override
String toString() {
    return 'LibraryFile(fileName: $fileName, fileType: $fileType, size: $size)';
}


}

/// @nodoc
abstract mixin class _$LibraryFileCopyWith<$Res> implements $LibraryFileCopyWith<$Res> {
  factory _$LibraryFileCopyWith(_LibraryFile value, $Res Function(_LibraryFile) _then) = __$LibraryFileCopyWithImpl;
@override @useResult
$Res call({
 String fileName, String fileType, int? size
});




}
/// @nodoc
class __$LibraryFileCopyWithImpl<$Res>
    implements _$LibraryFileCopyWith<$Res> {
  __$LibraryFileCopyWithImpl(this._self, this._then);

  final _LibraryFile _self;
  final $Res Function(_LibraryFile) _then;

/// Create a copy of LibraryFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? fileType = null,Object? size = freezed,}) {
  return _then(_LibraryFile(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
