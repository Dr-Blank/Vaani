// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Account {

 AccountId get id; BackendKind get kind; Uri get serverUrl; String get userId; String get username; LibraryId? get activeLibraryId;/// Goes up on every sign-in or import, never on token renewal: a backend
/// opened with older credentials must be reopened.
 int get signInGeneration;
/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCopyWith<Account> get copyWith => _$AccountCopyWithImpl<Account>(this as Account, _$identity);

  /// Serializes this Account to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Account;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Account&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.serverUrl, _this.serverUrl) || other.serverUrl == _this.serverUrl)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.activeLibraryId, _this.activeLibraryId) || other.activeLibraryId == _this.activeLibraryId)&&(identical(other.signInGeneration, _this.signInGeneration) || other.signInGeneration == _this.signInGeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Account;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.serverUrl,_this.userId,_this.username,_this.activeLibraryId,_this.signInGeneration);
}

@override
String toString() {
  final _this = this as Account;
  return 'Account(id: ${_this.id}, kind: ${_this.kind}, serverUrl: ${_this.serverUrl}, userId: ${_this.userId}, username: ${_this.username}, activeLibraryId: ${_this.activeLibraryId}, signInGeneration: ${_this.signInGeneration})';
}


}

/// @nodoc
abstract mixin class $AccountCopyWith<$Res>  {
  factory $AccountCopyWith(Account value, $Res Function(Account) _then) = _$AccountCopyWithImpl;
@useResult
$Res call({
 AccountId id, BackendKind kind, Uri serverUrl, String userId, String username, LibraryId? activeLibraryId, int signInGeneration
});




}
/// @nodoc
class _$AccountCopyWithImpl<$Res>
    implements $AccountCopyWith<$Res> {
  _$AccountCopyWithImpl(this._self, this._then);

  final Account _self;
  final $Res Function(Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? serverUrl = null,Object? userId = null,Object? username = null,Object? activeLibraryId = freezed,Object? signInGeneration = null,}) {
  return _then(Account(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AccountId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as BackendKind,serverUrl: null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as Uri,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,activeLibraryId: freezed == activeLibraryId ? _self.activeLibraryId : activeLibraryId // ignore: cast_nullable_to_non_nullable
as LibraryId?,signInGeneration: null == signInGeneration ? _self.signInGeneration : signInGeneration // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Account].
extension AccountPatterns on Account {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Account value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Account value)  $default,){
final _that = this;
switch (_that) {
case _Account():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Account value)?  $default,){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccountId id,  BackendKind kind,  Uri serverUrl,  String userId,  String username,  LibraryId? activeLibraryId,  int signInGeneration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.kind,_that.serverUrl,_that.userId,_that.username,_that.activeLibraryId,_that.signInGeneration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccountId id,  BackendKind kind,  Uri serverUrl,  String userId,  String username,  LibraryId? activeLibraryId,  int signInGeneration)  $default,) {final _that = this;
switch (_that) {
case _Account():
return $default(_that.id,_that.kind,_that.serverUrl,_that.userId,_that.username,_that.activeLibraryId,_that.signInGeneration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccountId id,  BackendKind kind,  Uri serverUrl,  String userId,  String username,  LibraryId? activeLibraryId,  int signInGeneration)?  $default,) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.kind,_that.serverUrl,_that.userId,_that.username,_that.activeLibraryId,_that.signInGeneration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Account implements Account {
  const _Account({required this.id, required this.kind, required this.serverUrl, required this.userId, required this.username, this.activeLibraryId, this.signInGeneration = 0});
  factory _Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);

@override final  AccountId id;
@override final  BackendKind kind;
@override final  Uri serverUrl;
@override final  String userId;
@override final  String username;
@override final  LibraryId? activeLibraryId;
/// Goes up on every sign-in or import, never on token renewal: a backend
/// opened with older credentials must be reopened.
@override@JsonKey() final  int signInGeneration;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCopyWith<_Account> get copyWith => __$AccountCopyWithImpl<_Account>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Account&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.activeLibraryId, activeLibraryId) || other.activeLibraryId == activeLibraryId)&&(identical(other.signInGeneration, signInGeneration) || other.signInGeneration == signInGeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,serverUrl,userId,username,activeLibraryId,signInGeneration);
}

@override
String toString() {
    return 'Account(id: $id, kind: $kind, serverUrl: $serverUrl, userId: $userId, username: $username, activeLibraryId: $activeLibraryId, signInGeneration: $signInGeneration)';
}


}

/// @nodoc
abstract mixin class _$AccountCopyWith<$Res> implements $AccountCopyWith<$Res> {
  factory _$AccountCopyWith(_Account value, $Res Function(_Account) _then) = __$AccountCopyWithImpl;
@override @useResult
$Res call({
 AccountId id, BackendKind kind, Uri serverUrl, String userId, String username, LibraryId? activeLibraryId, int signInGeneration
});




}
/// @nodoc
class __$AccountCopyWithImpl<$Res>
    implements _$AccountCopyWith<$Res> {
  __$AccountCopyWithImpl(this._self, this._then);

  final _Account _self;
  final $Res Function(_Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? serverUrl = null,Object? userId = null,Object? username = null,Object? activeLibraryId = freezed,Object? signInGeneration = null,}) {
  return _then(_Account(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as AccountId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as BackendKind,serverUrl: null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as Uri,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,activeLibraryId: freezed == activeLibraryId ? _self.activeLibraryId : activeLibraryId // ignore: cast_nullable_to_non_nullable
as LibraryId?,signInGeneration: null == signInGeneration ? _self.signInGeneration : signInGeneration // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AccountsBackup {

 List<AccountBackup> get accounts; AccountId? get activeAccountId;
/// Create a copy of AccountsBackup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountsBackupCopyWith<AccountsBackup> get copyWith => _$AccountsBackupCopyWithImpl<AccountsBackup>(this as AccountsBackup, _$identity);

  /// Serializes this AccountsBackup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountsBackup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsBackup&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&(identical(other.activeAccountId, _this.activeAccountId) || other.activeAccountId == _this.activeAccountId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountsBackup;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.accounts),_this.activeAccountId);
}

@override
String toString() {
  final _this = this as AccountsBackup;
  return 'AccountsBackup(accounts: ${_this.accounts}, activeAccountId: ${_this.activeAccountId})';
}


}

/// @nodoc
abstract mixin class $AccountsBackupCopyWith<$Res>  {
  factory $AccountsBackupCopyWith(AccountsBackup value, $Res Function(AccountsBackup) _then) = _$AccountsBackupCopyWithImpl;
@useResult
$Res call({
 List<AccountBackup> accounts, AccountId? activeAccountId
});




}
/// @nodoc
class _$AccountsBackupCopyWithImpl<$Res>
    implements $AccountsBackupCopyWith<$Res> {
  _$AccountsBackupCopyWithImpl(this._self, this._then);

  final AccountsBackup _self;
  final $Res Function(AccountsBackup) _then;

/// Create a copy of AccountsBackup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accounts = null,Object? activeAccountId = freezed,}) {
  return _then(AccountsBackup(
accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountBackup>,activeAccountId: freezed == activeAccountId ? _self.activeAccountId : activeAccountId // ignore: cast_nullable_to_non_nullable
as AccountId?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountsBackup].
extension AccountsBackupPatterns on AccountsBackup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountsBackup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountsBackup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountsBackup value)  $default,){
final _that = this;
switch (_that) {
case _AccountsBackup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountsBackup value)?  $default,){
final _that = this;
switch (_that) {
case _AccountsBackup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AccountBackup> accounts,  AccountId? activeAccountId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountsBackup() when $default != null:
return $default(_that.accounts,_that.activeAccountId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AccountBackup> accounts,  AccountId? activeAccountId)  $default,) {final _that = this;
switch (_that) {
case _AccountsBackup():
return $default(_that.accounts,_that.activeAccountId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AccountBackup> accounts,  AccountId? activeAccountId)?  $default,) {final _that = this;
switch (_that) {
case _AccountsBackup() when $default != null:
return $default(_that.accounts,_that.activeAccountId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountsBackup implements AccountsBackup {
  const _AccountsBackup({ List<AccountBackup> accounts = const [], this.activeAccountId}): _accounts = accounts;
  factory _AccountsBackup.fromJson(Map<String, dynamic> json) => _$AccountsBackupFromJson(json);

 final  List<AccountBackup> _accounts;
@override@JsonKey() List<AccountBackup> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

@override final  AccountId? activeAccountId;

/// Create a copy of AccountsBackup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountsBackupCopyWith<_AccountsBackup> get copyWith => __$AccountsBackupCopyWithImpl<_AccountsBackup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountsBackupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountsBackup&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&(identical(other.activeAccountId, activeAccountId) || other.activeAccountId == activeAccountId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_accounts),activeAccountId);
}

@override
String toString() {
    return 'AccountsBackup(accounts: $accounts, activeAccountId: $activeAccountId)';
}


}

/// @nodoc
abstract mixin class _$AccountsBackupCopyWith<$Res> implements $AccountsBackupCopyWith<$Res> {
  factory _$AccountsBackupCopyWith(_AccountsBackup value, $Res Function(_AccountsBackup) _then) = __$AccountsBackupCopyWithImpl;
@override @useResult
$Res call({
 List<AccountBackup> accounts, AccountId? activeAccountId
});




}
/// @nodoc
class __$AccountsBackupCopyWithImpl<$Res>
    implements _$AccountsBackupCopyWith<$Res> {
  __$AccountsBackupCopyWithImpl(this._self, this._then);

  final _AccountsBackup _self;
  final $Res Function(_AccountsBackup) _then;

/// Create a copy of AccountsBackup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? activeAccountId = freezed,}) {
  return _then(_AccountsBackup(
accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountBackup>,activeAccountId: freezed == activeAccountId ? _self.activeAccountId : activeAccountId // ignore: cast_nullable_to_non_nullable
as AccountId?,
  ));
}


}


/// @nodoc
mixin _$AccountBackup {

 Account get account; Credentials? get credentials;
/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountBackupCopyWith<AccountBackup> get copyWith => _$AccountBackupCopyWithImpl<AccountBackup>(this as AccountBackup, _$identity);

  /// Serializes this AccountBackup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountBackup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountBackup&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.credentials, _this.credentials) || other.credentials == _this.credentials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountBackup;
  return Object.hash(runtimeType,_this.account,_this.credentials);
}

@override
String toString() {
  final _this = this as AccountBackup;
  return 'AccountBackup(account: ${_this.account}, credentials: ${_this.credentials})';
}


}

/// @nodoc
abstract mixin class $AccountBackupCopyWith<$Res>  {
  factory $AccountBackupCopyWith(AccountBackup value, $Res Function(AccountBackup) _then) = _$AccountBackupCopyWithImpl;
@useResult
$Res call({
 Account account, Credentials? credentials
});


$AccountCopyWith<$Res> get account;$CredentialsCopyWith<$Res>? get credentials;

}
/// @nodoc
class _$AccountBackupCopyWithImpl<$Res>
    implements $AccountBackupCopyWith<$Res> {
  _$AccountBackupCopyWithImpl(this._self, this._then);

  final AccountBackup _self;
  final $Res Function(AccountBackup) _then;

/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? account = null,Object? credentials = freezed,}) {
  return _then(AccountBackup(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account,credentials: freezed == credentials ? _self.credentials : credentials // ignore: cast_nullable_to_non_nullable
as Credentials?,
  ));
}
/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res> get account {
  
  return $AccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CredentialsCopyWith<$Res>? get credentials {
    if (_self.credentials == null) {
    return null;
  }

  return $CredentialsCopyWith<$Res>(_self.credentials!, (value) {
    return _then(_self.copyWith(credentials: value));
  });
}
}


/// Adds pattern-matching-related methods to [AccountBackup].
extension AccountBackupPatterns on AccountBackup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountBackup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountBackup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountBackup value)  $default,){
final _that = this;
switch (_that) {
case _AccountBackup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountBackup value)?  $default,){
final _that = this;
switch (_that) {
case _AccountBackup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Account account,  Credentials? credentials)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountBackup() when $default != null:
return $default(_that.account,_that.credentials);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Account account,  Credentials? credentials)  $default,) {final _that = this;
switch (_that) {
case _AccountBackup():
return $default(_that.account,_that.credentials);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Account account,  Credentials? credentials)?  $default,) {final _that = this;
switch (_that) {
case _AccountBackup() when $default != null:
return $default(_that.account,_that.credentials);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountBackup implements AccountBackup {
  const _AccountBackup({required this.account, this.credentials});
  factory _AccountBackup.fromJson(Map<String, dynamic> json) => _$AccountBackupFromJson(json);

@override final  Account account;
@override final  Credentials? credentials;

/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountBackupCopyWith<_AccountBackup> get copyWith => __$AccountBackupCopyWithImpl<_AccountBackup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountBackupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountBackup&&(identical(other.account, account) || other.account == account)&&(identical(other.credentials, credentials) || other.credentials == credentials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,account,credentials);
}

@override
String toString() {
    return 'AccountBackup(account: $account, credentials: $credentials)';
}


}

/// @nodoc
abstract mixin class _$AccountBackupCopyWith<$Res> implements $AccountBackupCopyWith<$Res> {
  factory _$AccountBackupCopyWith(_AccountBackup value, $Res Function(_AccountBackup) _then) = __$AccountBackupCopyWithImpl;
@override @useResult
$Res call({
 Account account, Credentials? credentials
});


@override $AccountCopyWith<$Res> get account;@override $CredentialsCopyWith<$Res>? get credentials;

}
/// @nodoc
class __$AccountBackupCopyWithImpl<$Res>
    implements _$AccountBackupCopyWith<$Res> {
  __$AccountBackupCopyWithImpl(this._self, this._then);

  final _AccountBackup _self;
  final $Res Function(_AccountBackup) _then;

/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? account = null,Object? credentials = freezed,}) {
  return _then(_AccountBackup(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account,credentials: freezed == credentials ? _self.credentials : credentials // ignore: cast_nullable_to_non_nullable
as Credentials?,
  ));
}

/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res> get account {
  
  return $AccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of AccountBackup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CredentialsCopyWith<$Res>? get credentials {
    if (_self.credentials == null) {
    return null;
  }

  return $CredentialsCopyWith<$Res>(_self.credentials!, (value) {
    return _then(_self.copyWith(credentials: value));
  });
}
}

// dart format on
