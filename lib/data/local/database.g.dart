// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AccountsTable extends Accounts
    with TableInfo<$AccountsTable, AccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BackendKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<BackendKind>($AccountsTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<Uri, String> serverUrl =
      GeneratedColumn<String>(
        'server_url',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Uri>($AccountsTable.$converterserverUrl);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeLibraryIdMeta = const VerificationMeta(
    'activeLibraryId',
  );
  @override
  late final GeneratedColumn<String> activeLibraryId = GeneratedColumn<String>(
    'active_library_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signInGenerationMeta = const VerificationMeta(
    'signInGeneration',
  );
  @override
  late final GeneratedColumn<int> signInGeneration = GeneratedColumn<int>(
    'sign_in_generation',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    serverUrl,
    userId,
    username,
    activeLibraryId,
    signInGeneration,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('active_library_id')) {
      context.handle(
        _activeLibraryIdMeta,
        activeLibraryId.isAcceptableOrUnknown(
          data['active_library_id']!,
          _activeLibraryIdMeta,
        ),
      );
    }
    if (data.containsKey('sign_in_generation')) {
      context.handle(
        _signInGenerationMeta,
        signInGeneration.isAcceptableOrUnknown(
          data['sign_in_generation']!,
          _signInGenerationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {kind, serverUrl, userId},
  ];
  @override
  AccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: $AccountsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      serverUrl: $AccountsTable.$converterserverUrl.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}server_url'],
        )!,
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      activeLibraryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_library_id'],
      ),
      signInGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sign_in_generation'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<BackendKind, String, String> $converterkind =
      const EnumNameConverter<BackendKind>(BackendKind.values);
  static TypeConverter<Uri, String> $converterserverUrl = const UriConverter();
}

class AccountRow extends DataClass implements Insertable<AccountRow> {
  final String id;
  final BackendKind kind;
  final Uri serverUrl;
  final String userId;
  final String username;
  final String? activeLibraryId;
  final int signInGeneration;
  const AccountRow({
    required this.id,
    required this.kind,
    required this.serverUrl,
    required this.userId,
    required this.username,
    this.activeLibraryId,
    required this.signInGeneration,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['kind'] = Variable<String>($AccountsTable.$converterkind.toSql(kind));
    }
    {
      map['server_url'] = Variable<String>(
        $AccountsTable.$converterserverUrl.toSql(serverUrl),
      );
    }
    map['user_id'] = Variable<String>(userId);
    map['username'] = Variable<String>(username);
    if (!nullToAbsent || activeLibraryId != null) {
      map['active_library_id'] = Variable<String>(activeLibraryId);
    }
    map['sign_in_generation'] = Variable<int>(signInGeneration);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      kind: Value(kind),
      serverUrl: Value(serverUrl),
      userId: Value(userId),
      username: Value(username),
      activeLibraryId: activeLibraryId == null && nullToAbsent
          ? const Value.absent()
          : Value(activeLibraryId),
      signInGeneration: Value(signInGeneration),
    );
  }

  factory AccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountRow(
      id: serializer.fromJson<String>(json['id']),
      kind: $AccountsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      serverUrl: serializer.fromJson<Uri>(json['serverUrl']),
      userId: serializer.fromJson<String>(json['userId']),
      username: serializer.fromJson<String>(json['username']),
      activeLibraryId: serializer.fromJson<String?>(json['activeLibraryId']),
      signInGeneration: serializer.fromJson<int>(json['signInGeneration']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(
        $AccountsTable.$converterkind.toJson(kind),
      ),
      'serverUrl': serializer.toJson<Uri>(serverUrl),
      'userId': serializer.toJson<String>(userId),
      'username': serializer.toJson<String>(username),
      'activeLibraryId': serializer.toJson<String?>(activeLibraryId),
      'signInGeneration': serializer.toJson<int>(signInGeneration),
    };
  }

  AccountRow copyWith({
    String? id,
    BackendKind? kind,
    Uri? serverUrl,
    String? userId,
    String? username,
    Value<String?> activeLibraryId = const Value.absent(),
    int? signInGeneration,
  }) => AccountRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    serverUrl: serverUrl ?? this.serverUrl,
    userId: userId ?? this.userId,
    username: username ?? this.username,
    activeLibraryId: activeLibraryId.present
        ? activeLibraryId.value
        : this.activeLibraryId,
    signInGeneration: signInGeneration ?? this.signInGeneration,
  );
  AccountRow copyWithCompanion(AccountsCompanion data) {
    return AccountRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      serverUrl: data.serverUrl.present ? data.serverUrl.value : this.serverUrl,
      userId: data.userId.present ? data.userId.value : this.userId,
      username: data.username.present ? data.username.value : this.username,
      activeLibraryId: data.activeLibraryId.present
          ? data.activeLibraryId.value
          : this.activeLibraryId,
      signInGeneration: data.signInGeneration.present
          ? data.signInGeneration.value
          : this.signInGeneration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('serverUrl: $serverUrl, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('activeLibraryId: $activeLibraryId, ')
          ..write('signInGeneration: $signInGeneration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    serverUrl,
    userId,
    username,
    activeLibraryId,
    signInGeneration,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.serverUrl == this.serverUrl &&
          other.userId == this.userId &&
          other.username == this.username &&
          other.activeLibraryId == this.activeLibraryId &&
          other.signInGeneration == this.signInGeneration);
}

class AccountsCompanion extends UpdateCompanion<AccountRow> {
  final Value<String> id;
  final Value<BackendKind> kind;
  final Value<Uri> serverUrl;
  final Value<String> userId;
  final Value<String> username;
  final Value<String?> activeLibraryId;
  final Value<int> signInGeneration;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.serverUrl = const Value.absent(),
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.activeLibraryId = const Value.absent(),
    this.signInGeneration = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required BackendKind kind,
    required Uri serverUrl,
    required String userId,
    required String username,
    this.activeLibraryId = const Value.absent(),
    this.signInGeneration = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       serverUrl = Value(serverUrl),
       userId = Value(userId),
       username = Value(username);
  static Insertable<AccountRow> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? serverUrl,
    Expression<String>? userId,
    Expression<String>? username,
    Expression<String>? activeLibraryId,
    Expression<int>? signInGeneration,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (serverUrl != null) 'server_url': serverUrl,
      if (userId != null) 'user_id': userId,
      if (username != null) 'username': username,
      if (activeLibraryId != null) 'active_library_id': activeLibraryId,
      if (signInGeneration != null) 'sign_in_generation': signInGeneration,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? id,
    Value<BackendKind>? kind,
    Value<Uri>? serverUrl,
    Value<String>? userId,
    Value<String>? username,
    Value<String?>? activeLibraryId,
    Value<int>? signInGeneration,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      serverUrl: serverUrl ?? this.serverUrl,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      activeLibraryId: activeLibraryId ?? this.activeLibraryId,
      signInGeneration: signInGeneration ?? this.signInGeneration,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $AccountsTable.$converterkind.toSql(kind.value),
      );
    }
    if (serverUrl.present) {
      map['server_url'] = Variable<String>(
        $AccountsTable.$converterserverUrl.toSql(serverUrl.value),
      );
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (activeLibraryId.present) {
      map['active_library_id'] = Variable<String>(activeLibraryId.value);
    }
    if (signInGeneration.present) {
      map['sign_in_generation'] = Variable<int>(signInGeneration.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('serverUrl: $serverUrl, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('activeLibraryId: $activeLibraryId, ')
          ..write('signInGeneration: $signInGeneration, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountCredentialsTable extends AccountCredentials
    with TableInfo<$AccountCredentialsTable, CredentialsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountCredentialsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Credentials, String> credentials =
      GeneratedColumn<String>(
        'credentials',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Credentials>(
        $AccountCredentialsTable.$convertercredentials,
      );
  @override
  List<GeneratedColumn> get $columns => [accountId, credentials];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_credentials';
  @override
  VerificationContext validateIntegrity(
    Insertable<CredentialsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId};
  @override
  CredentialsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CredentialsRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      credentials: $AccountCredentialsTable.$convertercredentials.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}credentials'],
        )!,
      ),
    );
  }

  @override
  $AccountCredentialsTable createAlias(String alias) {
    return $AccountCredentialsTable(attachedDatabase, alias);
  }

  static TypeConverter<Credentials, String> $convertercredentials =
      const CredentialsConverter();
}

class CredentialsRow extends DataClass implements Insertable<CredentialsRow> {
  final String accountId;
  final Credentials credentials;
  const CredentialsRow({required this.accountId, required this.credentials});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    {
      map['credentials'] = Variable<String>(
        $AccountCredentialsTable.$convertercredentials.toSql(credentials),
      );
    }
    return map;
  }

  AccountCredentialsCompanion toCompanion(bool nullToAbsent) {
    return AccountCredentialsCompanion(
      accountId: Value(accountId),
      credentials: Value(credentials),
    );
  }

  factory CredentialsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CredentialsRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      credentials: serializer.fromJson<Credentials>(json['credentials']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'credentials': serializer.toJson<Credentials>(credentials),
    };
  }

  CredentialsRow copyWith({String? accountId, Credentials? credentials}) =>
      CredentialsRow(
        accountId: accountId ?? this.accountId,
        credentials: credentials ?? this.credentials,
      );
  CredentialsRow copyWithCompanion(AccountCredentialsCompanion data) {
    return CredentialsRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      credentials: data.credentials.present
          ? data.credentials.value
          : this.credentials,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CredentialsRow(')
          ..write('accountId: $accountId, ')
          ..write('credentials: $credentials')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, credentials);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CredentialsRow &&
          other.accountId == this.accountId &&
          other.credentials == this.credentials);
}

class AccountCredentialsCompanion extends UpdateCompanion<CredentialsRow> {
  final Value<String> accountId;
  final Value<Credentials> credentials;
  final Value<int> rowid;
  const AccountCredentialsCompanion({
    this.accountId = const Value.absent(),
    this.credentials = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountCredentialsCompanion.insert({
    required String accountId,
    required Credentials credentials,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       credentials = Value(credentials);
  static Insertable<CredentialsRow> custom({
    Expression<String>? accountId,
    Expression<String>? credentials,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (credentials != null) 'credentials': credentials,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountCredentialsCompanion copyWith({
    Value<String>? accountId,
    Value<Credentials>? credentials,
    Value<int>? rowid,
  }) {
    return AccountCredentialsCompanion(
      accountId: accountId ?? this.accountId,
      credentials: credentials ?? this.credentials,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (credentials.present) {
      map['credentials'] = Variable<String>(
        $AccountCredentialsTable.$convertercredentials.toSql(credentials.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountCredentialsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('credentials: $credentials, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppStateTable extends AppState
    with TableInfo<$AppStateTable, AppStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeAccountIdMeta = const VerificationMeta(
    'activeAccountId',
  );
  @override
  late final GeneratedColumn<String> activeAccountId = GeneratedColumn<String>(
    'active_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, activeAccountId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('active_account_id')) {
      context.handle(
        _activeAccountIdMeta,
        activeAccountId.isAcceptableOrUnknown(
          data['active_account_id']!,
          _activeAccountIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppStateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      activeAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_account_id'],
      ),
    );
  }

  @override
  $AppStateTable createAlias(String alias) {
    return $AppStateTable(attachedDatabase, alias);
  }
}

class AppStateRow extends DataClass implements Insertable<AppStateRow> {
  final int id;
  final String? activeAccountId;
  const AppStateRow({required this.id, this.activeAccountId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || activeAccountId != null) {
      map['active_account_id'] = Variable<String>(activeAccountId);
    }
    return map;
  }

  AppStateCompanion toCompanion(bool nullToAbsent) {
    return AppStateCompanion(
      id: Value(id),
      activeAccountId: activeAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(activeAccountId),
    );
  }

  factory AppStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppStateRow(
      id: serializer.fromJson<int>(json['id']),
      activeAccountId: serializer.fromJson<String?>(json['activeAccountId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'activeAccountId': serializer.toJson<String?>(activeAccountId),
    };
  }

  AppStateRow copyWith({
    int? id,
    Value<String?> activeAccountId = const Value.absent(),
  }) => AppStateRow(
    id: id ?? this.id,
    activeAccountId: activeAccountId.present
        ? activeAccountId.value
        : this.activeAccountId,
  );
  AppStateRow copyWithCompanion(AppStateCompanion data) {
    return AppStateRow(
      id: data.id.present ? data.id.value : this.id,
      activeAccountId: data.activeAccountId.present
          ? data.activeAccountId.value
          : this.activeAccountId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppStateRow(')
          ..write('id: $id, ')
          ..write('activeAccountId: $activeAccountId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, activeAccountId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppStateRow &&
          other.id == this.id &&
          other.activeAccountId == this.activeAccountId);
}

class AppStateCompanion extends UpdateCompanion<AppStateRow> {
  final Value<int> id;
  final Value<String?> activeAccountId;
  const AppStateCompanion({
    this.id = const Value.absent(),
    this.activeAccountId = const Value.absent(),
  });
  AppStateCompanion.insert({
    this.id = const Value.absent(),
    this.activeAccountId = const Value.absent(),
  });
  static Insertable<AppStateRow> custom({
    Expression<int>? id,
    Expression<String>? activeAccountId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activeAccountId != null) 'active_account_id': activeAccountId,
    });
  }

  AppStateCompanion copyWith({
    Value<int>? id,
    Value<String?>? activeAccountId,
  }) {
    return AppStateCompanion(
      id: id ?? this.id,
      activeAccountId: activeAccountId ?? this.activeAccountId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (activeAccountId.present) {
      map['active_account_id'] = Variable<String>(activeAccountId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppStateCompanion(')
          ..write('id: $id, ')
          ..write('activeAccountId: $activeAccountId')
          ..write(')'))
        .toString();
  }
}

class $CachedSnapshotsTable extends CachedSnapshots
    with TableInfo<$CachedSnapshotsTable, SnapshotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<SnapshotKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SnapshotKind>($CachedSnapshotsTable.$converterkind);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [accountId, kind, key, json, fetchedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<SnapshotRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId, kind, key};
  @override
  SnapshotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SnapshotRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      kind: $CachedSnapshotsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $CachedSnapshotsTable createAlias(String alias) {
    return $CachedSnapshotsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SnapshotKind, String, String> $converterkind =
      const EnumNameConverter<SnapshotKind>(SnapshotKind.values);
}

class SnapshotRow extends DataClass implements Insertable<SnapshotRow> {
  final String accountId;
  final SnapshotKind kind;
  final String key;
  final String json;
  final DateTime fetchedAt;
  const SnapshotRow({
    required this.accountId,
    required this.kind,
    required this.key,
    required this.json,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    {
      map['kind'] = Variable<String>(
        $CachedSnapshotsTable.$converterkind.toSql(kind),
      );
    }
    map['key'] = Variable<String>(key);
    map['json'] = Variable<String>(json);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  CachedSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return CachedSnapshotsCompanion(
      accountId: Value(accountId),
      kind: Value(kind),
      key: Value(key),
      json: Value(json),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory SnapshotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SnapshotRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      kind: $CachedSnapshotsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      key: serializer.fromJson<String>(json['key']),
      json: serializer.fromJson<String>(json['json']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'kind': serializer.toJson<String>(
        $CachedSnapshotsTable.$converterkind.toJson(kind),
      ),
      'key': serializer.toJson<String>(key),
      'json': serializer.toJson<String>(json),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  SnapshotRow copyWith({
    String? accountId,
    SnapshotKind? kind,
    String? key,
    String? json,
    DateTime? fetchedAt,
  }) => SnapshotRow(
    accountId: accountId ?? this.accountId,
    kind: kind ?? this.kind,
    key: key ?? this.key,
    json: json ?? this.json,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  SnapshotRow copyWithCompanion(CachedSnapshotsCompanion data) {
    return SnapshotRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      kind: data.kind.present ? data.kind.value : this.kind,
      key: data.key.present ? data.key.value : this.key,
      json: data.json.present ? data.json.value : this.json,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SnapshotRow(')
          ..write('accountId: $accountId, ')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('json: $json, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, kind, key, json, fetchedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SnapshotRow &&
          other.accountId == this.accountId &&
          other.kind == this.kind &&
          other.key == this.key &&
          other.json == this.json &&
          other.fetchedAt == this.fetchedAt);
}

class CachedSnapshotsCompanion extends UpdateCompanion<SnapshotRow> {
  final Value<String> accountId;
  final Value<SnapshotKind> kind;
  final Value<String> key;
  final Value<String> json;
  final Value<DateTime> fetchedAt;
  final Value<int> rowid;
  const CachedSnapshotsCompanion({
    this.accountId = const Value.absent(),
    this.kind = const Value.absent(),
    this.key = const Value.absent(),
    this.json = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSnapshotsCompanion.insert({
    required String accountId,
    required SnapshotKind kind,
    required String key,
    required String json,
    required DateTime fetchedAt,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       kind = Value(kind),
       key = Value(key),
       json = Value(json),
       fetchedAt = Value(fetchedAt);
  static Insertable<SnapshotRow> custom({
    Expression<String>? accountId,
    Expression<String>? kind,
    Expression<String>? key,
    Expression<String>? json,
    Expression<DateTime>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (kind != null) 'kind': kind,
      if (key != null) 'key': key,
      if (json != null) 'json': json,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSnapshotsCompanion copyWith({
    Value<String>? accountId,
    Value<SnapshotKind>? kind,
    Value<String>? key,
    Value<String>? json,
    Value<DateTime>? fetchedAt,
    Value<int>? rowid,
  }) {
    return CachedSnapshotsCompanion(
      accountId: accountId ?? this.accountId,
      kind: kind ?? this.kind,
      key: key ?? this.key,
      json: json ?? this.json,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $CachedSnapshotsTable.$converterkind.toSql(kind.value),
      );
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSnapshotsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('json: $json, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalProgressTable extends LocalProgress
    with TableInfo<$LocalProgressTable, ProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Progress, String> progress =
      GeneratedColumn<String>(
        'progress',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Progress>($LocalProgressTable.$converterprogress);
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    itemId,
    episodeId,
    progress,
    pending,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    } else if (isInserting) {
      context.missing(_pendingMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId, itemId, episodeId};
  @override
  ProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      progress: $LocalProgressTable.$converterprogress.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}progress'],
        )!,
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $LocalProgressTable createAlias(String alias) {
    return $LocalProgressTable(attachedDatabase, alias);
  }

  static TypeConverter<Progress, String> $converterprogress =
      const ProgressConverter();
}

class ProgressRow extends DataClass implements Insertable<ProgressRow> {
  final String accountId;
  final String itemId;

  /// Empty for a book: a primary key column can't be null.
  final String episodeId;
  final Progress progress;
  final bool pending;
  const ProgressRow({
    required this.accountId,
    required this.itemId,
    required this.episodeId,
    required this.progress,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['item_id'] = Variable<String>(itemId);
    map['episode_id'] = Variable<String>(episodeId);
    {
      map['progress'] = Variable<String>(
        $LocalProgressTable.$converterprogress.toSql(progress),
      );
    }
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  LocalProgressCompanion toCompanion(bool nullToAbsent) {
    return LocalProgressCompanion(
      accountId: Value(accountId),
      itemId: Value(itemId),
      episodeId: Value(episodeId),
      progress: Value(progress),
      pending: Value(pending),
    );
  }

  factory ProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      progress: serializer.fromJson<Progress>(json['progress']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'itemId': serializer.toJson<String>(itemId),
      'episodeId': serializer.toJson<String>(episodeId),
      'progress': serializer.toJson<Progress>(progress),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  ProgressRow copyWith({
    String? accountId,
    String? itemId,
    String? episodeId,
    Progress? progress,
    bool? pending,
  }) => ProgressRow(
    accountId: accountId ?? this.accountId,
    itemId: itemId ?? this.itemId,
    episodeId: episodeId ?? this.episodeId,
    progress: progress ?? this.progress,
    pending: pending ?? this.pending,
  );
  ProgressRow copyWithCompanion(LocalProgressCompanion data) {
    return ProgressRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      progress: data.progress.present ? data.progress.value : this.progress,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressRow(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('progress: $progress, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, itemId, episodeId, progress, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressRow &&
          other.accountId == this.accountId &&
          other.itemId == this.itemId &&
          other.episodeId == this.episodeId &&
          other.progress == this.progress &&
          other.pending == this.pending);
}

class LocalProgressCompanion extends UpdateCompanion<ProgressRow> {
  final Value<String> accountId;
  final Value<String> itemId;
  final Value<String> episodeId;
  final Value<Progress> progress;
  final Value<bool> pending;
  final Value<int> rowid;
  const LocalProgressCompanion({
    this.accountId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.progress = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalProgressCompanion.insert({
    required String accountId,
    required String itemId,
    required String episodeId,
    required Progress progress,
    required bool pending,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       itemId = Value(itemId),
       episodeId = Value(episodeId),
       progress = Value(progress),
       pending = Value(pending);
  static Insertable<ProgressRow> custom({
    Expression<String>? accountId,
    Expression<String>? itemId,
    Expression<String>? episodeId,
    Expression<String>? progress,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (itemId != null) 'item_id': itemId,
      if (episodeId != null) 'episode_id': episodeId,
      if (progress != null) 'progress': progress,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalProgressCompanion copyWith({
    Value<String>? accountId,
    Value<String>? itemId,
    Value<String>? episodeId,
    Value<Progress>? progress,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return LocalProgressCompanion(
      accountId: accountId ?? this.accountId,
      itemId: itemId ?? this.itemId,
      episodeId: episodeId ?? this.episodeId,
      progress: progress ?? this.progress,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (progress.present) {
      map['progress'] = Variable<String>(
        $LocalProgressTable.$converterprogress.toSql(progress.value),
      );
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProgressCompanion(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('progress: $progress, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSessionsTable extends LocalSessions
    with TableInfo<$LocalSessionsTable, SessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ListeningSession, String>
  session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ListeningSession>($LocalSessionsTable.$convertersession);
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [accountId, id, session, pending];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    } else if (isInserting) {
      context.missing(_pendingMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId, id};
  @override
  SessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: $LocalSessionsTable.$convertersession.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}session'],
        )!,
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $LocalSessionsTable createAlias(String alias) {
    return $LocalSessionsTable(attachedDatabase, alias);
  }

  static TypeConverter<ListeningSession, String> $convertersession =
      const ListeningSessionConverter();
}

class SessionRow extends DataClass implements Insertable<SessionRow> {
  final String accountId;
  final String id;
  final ListeningSession session;
  final bool pending;
  const SessionRow({
    required this.accountId,
    required this.id,
    required this.session,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['id'] = Variable<String>(id);
    {
      map['session'] = Variable<String>(
        $LocalSessionsTable.$convertersession.toSql(session),
      );
    }
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  LocalSessionsCompanion toCompanion(bool nullToAbsent) {
    return LocalSessionsCompanion(
      accountId: Value(accountId),
      id: Value(id),
      session: Value(session),
      pending: Value(pending),
    );
  }

  factory SessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<ListeningSession>(json['session']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<ListeningSession>(session),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  SessionRow copyWith({
    String? accountId,
    String? id,
    ListeningSession? session,
    bool? pending,
  }) => SessionRow(
    accountId: accountId ?? this.accountId,
    id: id ?? this.id,
    session: session ?? this.session,
    pending: pending ?? this.pending,
  );
  SessionRow copyWithCompanion(LocalSessionsCompanion data) {
    return SessionRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionRow(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, id, session, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionRow &&
          other.accountId == this.accountId &&
          other.id == this.id &&
          other.session == this.session &&
          other.pending == this.pending);
}

class LocalSessionsCompanion extends UpdateCompanion<SessionRow> {
  final Value<String> accountId;
  final Value<String> id;
  final Value<ListeningSession> session;
  final Value<bool> pending;
  final Value<int> rowid;
  const LocalSessionsCompanion({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSessionsCompanion.insert({
    required String accountId,
    required String id,
    required ListeningSession session,
    required bool pending,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       id = Value(id),
       session = Value(session),
       pending = Value(pending);
  static Insertable<SessionRow> custom({
    Expression<String>? accountId,
    Expression<String>? id,
    Expression<String>? session,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSessionsCompanion copyWith({
    Value<String>? accountId,
    Value<String>? id,
    Value<ListeningSession>? session,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return LocalSessionsCompanion(
      accountId: accountId ?? this.accountId,
      id: id ?? this.id,
      session: session ?? this.session,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (session.present) {
      map['session'] = Variable<String>(
        $LocalSessionsTable.$convertersession.toSql(session.value),
      );
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSessionsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DownloadsTable extends Downloads
    with TableInfo<$DownloadsTable, DownloadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ItemDetail, String> item =
      GeneratedColumn<String>(
        'item',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ItemDetail>($DownloadsTable.$converteritem);
  @override
  late final GeneratedColumnWithTypeConverter<DownloadState, String> state =
      GeneratedColumn<String>(
        'state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DownloadState>($DownloadsTable.$converterstate);
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    itemId,
    episodeId,
    item,
    state,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'downloads';
  @override
  VerificationContext validateIntegrity(
    Insertable<DownloadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId, itemId, episodeId};
  @override
  DownloadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DownloadRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      item: $DownloadsTable.$converteritem.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}item'],
        )!,
      ),
      state: $DownloadsTable.$converterstate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}state'],
        )!,
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $DownloadsTable createAlias(String alias) {
    return $DownloadsTable(attachedDatabase, alias);
  }

  static TypeConverter<ItemDetail, String> $converteritem =
      const ItemDetailConverter();
  static JsonTypeConverter2<DownloadState, String, String> $converterstate =
      const EnumNameConverter<DownloadState>(DownloadState.values);
}

class DownloadRow extends DataClass implements Insertable<DownloadRow> {
  final String accountId;
  final String itemId;

  /// Empty for a book: a primary key column can't be null.
  final String episodeId;
  final ItemDetail item;
  final DownloadState state;
  final DateTime addedAt;
  const DownloadRow({
    required this.accountId,
    required this.itemId,
    required this.episodeId,
    required this.item,
    required this.state,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['item_id'] = Variable<String>(itemId);
    map['episode_id'] = Variable<String>(episodeId);
    {
      map['item'] = Variable<String>(
        $DownloadsTable.$converteritem.toSql(item),
      );
    }
    {
      map['state'] = Variable<String>(
        $DownloadsTable.$converterstate.toSql(state),
      );
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  DownloadsCompanion toCompanion(bool nullToAbsent) {
    return DownloadsCompanion(
      accountId: Value(accountId),
      itemId: Value(itemId),
      episodeId: Value(episodeId),
      item: Value(item),
      state: Value(state),
      addedAt: Value(addedAt),
    );
  }

  factory DownloadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DownloadRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      item: serializer.fromJson<ItemDetail>(json['item']),
      state: $DownloadsTable.$converterstate.fromJson(
        serializer.fromJson<String>(json['state']),
      ),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'itemId': serializer.toJson<String>(itemId),
      'episodeId': serializer.toJson<String>(episodeId),
      'item': serializer.toJson<ItemDetail>(item),
      'state': serializer.toJson<String>(
        $DownloadsTable.$converterstate.toJson(state),
      ),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  DownloadRow copyWith({
    String? accountId,
    String? itemId,
    String? episodeId,
    ItemDetail? item,
    DownloadState? state,
    DateTime? addedAt,
  }) => DownloadRow(
    accountId: accountId ?? this.accountId,
    itemId: itemId ?? this.itemId,
    episodeId: episodeId ?? this.episodeId,
    item: item ?? this.item,
    state: state ?? this.state,
    addedAt: addedAt ?? this.addedAt,
  );
  DownloadRow copyWithCompanion(DownloadsCompanion data) {
    return DownloadRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      item: data.item.present ? data.item.value : this.item,
      state: data.state.present ? data.state.value : this.state,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DownloadRow(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('item: $item, ')
          ..write('state: $state, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, itemId, episodeId, item, state, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DownloadRow &&
          other.accountId == this.accountId &&
          other.itemId == this.itemId &&
          other.episodeId == this.episodeId &&
          other.item == this.item &&
          other.state == this.state &&
          other.addedAt == this.addedAt);
}

class DownloadsCompanion extends UpdateCompanion<DownloadRow> {
  final Value<String> accountId;
  final Value<String> itemId;
  final Value<String> episodeId;
  final Value<ItemDetail> item;
  final Value<DownloadState> state;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const DownloadsCompanion({
    this.accountId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.item = const Value.absent(),
    this.state = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DownloadsCompanion.insert({
    required String accountId,
    required String itemId,
    required String episodeId,
    required ItemDetail item,
    required DownloadState state,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       itemId = Value(itemId),
       episodeId = Value(episodeId),
       item = Value(item),
       state = Value(state),
       addedAt = Value(addedAt);
  static Insertable<DownloadRow> custom({
    Expression<String>? accountId,
    Expression<String>? itemId,
    Expression<String>? episodeId,
    Expression<String>? item,
    Expression<String>? state,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (itemId != null) 'item_id': itemId,
      if (episodeId != null) 'episode_id': episodeId,
      if (item != null) 'item': item,
      if (state != null) 'state': state,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DownloadsCompanion copyWith({
    Value<String>? accountId,
    Value<String>? itemId,
    Value<String>? episodeId,
    Value<ItemDetail>? item,
    Value<DownloadState>? state,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return DownloadsCompanion(
      accountId: accountId ?? this.accountId,
      itemId: itemId ?? this.itemId,
      episodeId: episodeId ?? this.episodeId,
      item: item ?? this.item,
      state: state ?? this.state,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (item.present) {
      map['item'] = Variable<String>(
        $DownloadsTable.$converteritem.toSql(item.value),
      );
    }
    if (state.present) {
      map['state'] = Variable<String>(
        $DownloadsTable.$converterstate.toSql(state.value),
      );
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('item: $item, ')
          ..write('state: $state, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DownloadedFilesTable extends DownloadedFiles
    with TableInfo<$DownloadedFilesTable, DownloadedFileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadedFilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    itemId,
    episodeId,
    position,
    relativePath,
    size,
    done,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'downloaded_files';
  @override
  VerificationContext validateIntegrity(
    Insertable<DownloadedFileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    } else if (isInserting) {
      context.missing(_doneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    accountId,
    itemId,
    episodeId,
    position,
  };
  @override
  DownloadedFileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DownloadedFileRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size'],
      ),
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
    );
  }

  @override
  $DownloadedFilesTable createAlias(String alias) {
    return $DownloadedFilesTable(attachedDatabase, alias);
  }
}

class DownloadedFileRow extends DataClass
    implements Insertable<DownloadedFileRow> {
  final String accountId;
  final String itemId;
  final String episodeId;
  final int position;
  final String relativePath;
  final int? size;
  final bool done;
  const DownloadedFileRow({
    required this.accountId,
    required this.itemId,
    required this.episodeId,
    required this.position,
    required this.relativePath,
    this.size,
    required this.done,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['item_id'] = Variable<String>(itemId);
    map['episode_id'] = Variable<String>(episodeId);
    map['position'] = Variable<int>(position);
    map['relative_path'] = Variable<String>(relativePath);
    if (!nullToAbsent || size != null) {
      map['size'] = Variable<int>(size);
    }
    map['done'] = Variable<bool>(done);
    return map;
  }

  DownloadedFilesCompanion toCompanion(bool nullToAbsent) {
    return DownloadedFilesCompanion(
      accountId: Value(accountId),
      itemId: Value(itemId),
      episodeId: Value(episodeId),
      position: Value(position),
      relativePath: Value(relativePath),
      size: size == null && nullToAbsent ? const Value.absent() : Value(size),
      done: Value(done),
    );
  }

  factory DownloadedFileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DownloadedFileRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      position: serializer.fromJson<int>(json['position']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      size: serializer.fromJson<int?>(json['size']),
      done: serializer.fromJson<bool>(json['done']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'itemId': serializer.toJson<String>(itemId),
      'episodeId': serializer.toJson<String>(episodeId),
      'position': serializer.toJson<int>(position),
      'relativePath': serializer.toJson<String>(relativePath),
      'size': serializer.toJson<int?>(size),
      'done': serializer.toJson<bool>(done),
    };
  }

  DownloadedFileRow copyWith({
    String? accountId,
    String? itemId,
    String? episodeId,
    int? position,
    String? relativePath,
    Value<int?> size = const Value.absent(),
    bool? done,
  }) => DownloadedFileRow(
    accountId: accountId ?? this.accountId,
    itemId: itemId ?? this.itemId,
    episodeId: episodeId ?? this.episodeId,
    position: position ?? this.position,
    relativePath: relativePath ?? this.relativePath,
    size: size.present ? size.value : this.size,
    done: done ?? this.done,
  );
  DownloadedFileRow copyWithCompanion(DownloadedFilesCompanion data) {
    return DownloadedFileRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      position: data.position.present ? data.position.value : this.position,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      size: data.size.present ? data.size.value : this.size,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DownloadedFileRow(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('position: $position, ')
          ..write('relativePath: $relativePath, ')
          ..write('size: $size, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    itemId,
    episodeId,
    position,
    relativePath,
    size,
    done,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DownloadedFileRow &&
          other.accountId == this.accountId &&
          other.itemId == this.itemId &&
          other.episodeId == this.episodeId &&
          other.position == this.position &&
          other.relativePath == this.relativePath &&
          other.size == this.size &&
          other.done == this.done);
}

class DownloadedFilesCompanion extends UpdateCompanion<DownloadedFileRow> {
  final Value<String> accountId;
  final Value<String> itemId;
  final Value<String> episodeId;
  final Value<int> position;
  final Value<String> relativePath;
  final Value<int?> size;
  final Value<bool> done;
  final Value<int> rowid;
  const DownloadedFilesCompanion({
    this.accountId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.position = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.size = const Value.absent(),
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DownloadedFilesCompanion.insert({
    required String accountId,
    required String itemId,
    required String episodeId,
    required int position,
    required String relativePath,
    this.size = const Value.absent(),
    required bool done,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       itemId = Value(itemId),
       episodeId = Value(episodeId),
       position = Value(position),
       relativePath = Value(relativePath),
       done = Value(done);
  static Insertable<DownloadedFileRow> custom({
    Expression<String>? accountId,
    Expression<String>? itemId,
    Expression<String>? episodeId,
    Expression<int>? position,
    Expression<String>? relativePath,
    Expression<int>? size,
    Expression<bool>? done,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (itemId != null) 'item_id': itemId,
      if (episodeId != null) 'episode_id': episodeId,
      if (position != null) 'position': position,
      if (relativePath != null) 'relative_path': relativePath,
      if (size != null) 'size': size,
      if (done != null) 'done': done,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DownloadedFilesCompanion copyWith({
    Value<String>? accountId,
    Value<String>? itemId,
    Value<String>? episodeId,
    Value<int>? position,
    Value<String>? relativePath,
    Value<int?>? size,
    Value<bool>? done,
    Value<int>? rowid,
  }) {
    return DownloadedFilesCompanion(
      accountId: accountId ?? this.accountId,
      itemId: itemId ?? this.itemId,
      episodeId: episodeId ?? this.episodeId,
      position: position ?? this.position,
      relativePath: relativePath ?? this.relativePath,
      size: size ?? this.size,
      done: done ?? this.done,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadedFilesCompanion(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('episodeId: $episodeId, ')
          ..write('position: $position, ')
          ..write('relativePath: $relativePath, ')
          ..write('size: $size, ')
          ..write('done: $done, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StoredSettingsTable extends StoredSettings
    with TableInfo<$StoredSettingsTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StoredSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, json];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stored_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
    );
  }

  @override
  $StoredSettingsTable createAlias(String alias) {
    return $StoredSettingsTable(attachedDatabase, alias);
  }
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final int id;
  final String json;
  const SettingsRow({required this.id, required this.json});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['json'] = Variable<String>(json);
    return map;
  }

  StoredSettingsCompanion toCompanion(bool nullToAbsent) {
    return StoredSettingsCompanion(id: Value(id), json: Value(json));
  }

  factory SettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'json': serializer.toJson<String>(json),
    };
  }

  SettingsRow copyWith({int? id, String? json}) =>
      SettingsRow(id: id ?? this.id, json: json ?? this.json);
  SettingsRow copyWithCompanion(StoredSettingsCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, json);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow && other.id == this.id && other.json == this.json);
}

class StoredSettingsCompanion extends UpdateCompanion<SettingsRow> {
  final Value<int> id;
  final Value<String> json;
  const StoredSettingsCompanion({
    this.id = const Value.absent(),
    this.json = const Value.absent(),
  });
  StoredSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String json,
  }) : json = Value(json);
  static Insertable<SettingsRow> custom({
    Expression<int>? id,
    Expression<String>? json,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (json != null) 'json': json,
    });
  }

  StoredSettingsCompanion copyWith({Value<int>? id, Value<String>? json}) {
    return StoredSettingsCompanion(id: id ?? this.id, json: json ?? this.json);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StoredSettingsCompanion(')
          ..write('id: $id, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }
}

class $ItemSettingsTable extends ItemSettings
    with TableInfo<$ItemSettingsTable, ItemSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [accountId, itemId, json];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId, itemId};
  @override
  ItemSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemSettingsRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
    );
  }

  @override
  $ItemSettingsTable createAlias(String alias) {
    return $ItemSettingsTable(attachedDatabase, alias);
  }
}

class ItemSettingsRow extends DataClass implements Insertable<ItemSettingsRow> {
  final String accountId;
  final String itemId;
  final String json;
  const ItemSettingsRow({
    required this.accountId,
    required this.itemId,
    required this.json,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['item_id'] = Variable<String>(itemId);
    map['json'] = Variable<String>(json);
    return map;
  }

  ItemSettingsCompanion toCompanion(bool nullToAbsent) {
    return ItemSettingsCompanion(
      accountId: Value(accountId),
      itemId: Value(itemId),
      json: Value(json),
    );
  }

  factory ItemSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemSettingsRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'itemId': serializer.toJson<String>(itemId),
      'json': serializer.toJson<String>(json),
    };
  }

  ItemSettingsRow copyWith({String? accountId, String? itemId, String? json}) =>
      ItemSettingsRow(
        accountId: accountId ?? this.accountId,
        itemId: itemId ?? this.itemId,
        json: json ?? this.json,
      );
  ItemSettingsRow copyWithCompanion(ItemSettingsCompanion data) {
    return ItemSettingsRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemSettingsRow(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, itemId, json);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemSettingsRow &&
          other.accountId == this.accountId &&
          other.itemId == this.itemId &&
          other.json == this.json);
}

class ItemSettingsCompanion extends UpdateCompanion<ItemSettingsRow> {
  final Value<String> accountId;
  final Value<String> itemId;
  final Value<String> json;
  final Value<int> rowid;
  const ItemSettingsCompanion({
    this.accountId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.json = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemSettingsCompanion.insert({
    required String accountId,
    required String itemId,
    required String json,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       itemId = Value(itemId),
       json = Value(json);
  static Insertable<ItemSettingsRow> custom({
    Expression<String>? accountId,
    Expression<String>? itemId,
    Expression<String>? json,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (itemId != null) 'item_id': itemId,
      if (json != null) 'json': json,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemSettingsCompanion copyWith({
    Value<String>? accountId,
    Value<String>? itemId,
    Value<String>? json,
    Value<int>? rowid,
  }) {
    return ItemSettingsCompanion(
      accountId: accountId ?? this.accountId,
      itemId: itemId ?? this.itemId,
      json: json ?? this.json,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemSettingsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('itemId: $itemId, ')
          ..write('json: $json, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$VaaniDatabase extends GeneratedDatabase {
  _$VaaniDatabase(QueryExecutor e) : super(e);
  $VaaniDatabaseManager get managers => $VaaniDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $AccountCredentialsTable accountCredentials =
      $AccountCredentialsTable(this);
  late final $AppStateTable appState = $AppStateTable(this);
  late final $CachedSnapshotsTable cachedSnapshots = $CachedSnapshotsTable(
    this,
  );
  late final $LocalProgressTable localProgress = $LocalProgressTable(this);
  late final $LocalSessionsTable localSessions = $LocalSessionsTable(this);
  late final $DownloadsTable downloads = $DownloadsTable(this);
  late final $DownloadedFilesTable downloadedFiles = $DownloadedFilesTable(
    this,
  );
  late final $StoredSettingsTable storedSettings = $StoredSettingsTable(this);
  late final $ItemSettingsTable itemSettings = $ItemSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accounts,
    accountCredentials,
    appState,
    cachedSnapshots,
    localProgress,
    localSessions,
    downloads,
    downloadedFiles,
    storedSettings,
    itemSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('account_credentials', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('app_state', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cached_snapshots', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('local_progress', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('local_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('downloads', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('item_settings', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required BackendKind kind,
  required Uri serverUrl,
  required String userId,
  required String username,
  Value<String?> activeLibraryId,
  Value<int> signInGeneration,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<BackendKind> kind,
  Value<Uri> serverUrl,
  Value<String> userId,
  Value<String> username,
  Value<String?> activeLibraryId,
  Value<int> signInGeneration,
  Value<int> rowid,
});

final class $$AccountsTableReferences
    extends BaseReferences<_$VaaniDatabase, $AccountsTable, AccountRow> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AccountCredentialsTable, List<CredentialsRow>>
  _accountCredentialsRefsTable(_$VaaniDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.accountCredentials,
        aliasName: 'accounts__id__account_credentials__account_id',
      );

  $$AccountCredentialsTableProcessedTableManager get accountCredentialsRefs {
    final manager = $$AccountCredentialsTableTableManager(
      $_db,
      $_db.accountCredentials,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _accountCredentialsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AppStateTable, List<AppStateRow>>
  _appStateRefsTable(_$VaaniDatabase db) => MultiTypedResultKey.fromTable(
    db.appState,
    aliasName: 'accounts__id__app_state__active_account_id',
  );

  $$AppStateTableProcessedTableManager get appStateRefs {
    final manager = $$AppStateTableTableManager($_db, $_db.appState).filter(
      (f) => f.activeAccountId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_appStateRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CachedSnapshotsTable, List<SnapshotRow>>
  _cachedSnapshotsRefsTable(_$VaaniDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.cachedSnapshots,
        aliasName: 'accounts__id__cached_snapshots__account_id',
      );

  $$CachedSnapshotsTableProcessedTableManager get cachedSnapshotsRefs {
    final manager = $$CachedSnapshotsTableTableManager(
      $_db,
      $_db.cachedSnapshots,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _cachedSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LocalProgressTable, List<ProgressRow>>
  _localProgressRefsTable(_$VaaniDatabase db) => MultiTypedResultKey.fromTable(
    db.localProgress,
    aliasName: 'accounts__id__local_progress__account_id',
  );

  $$LocalProgressTableProcessedTableManager get localProgressRefs {
    final manager = $$LocalProgressTableTableManager(
      $_db,
      $_db.localProgress,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_localProgressRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LocalSessionsTable, List<SessionRow>>
  _localSessionsRefsTable(_$VaaniDatabase db) => MultiTypedResultKey.fromTable(
    db.localSessions,
    aliasName: 'accounts__id__local_sessions__account_id',
  );

  $$LocalSessionsTableProcessedTableManager get localSessionsRefs {
    final manager = $$LocalSessionsTableTableManager(
      $_db,
      $_db.localSessions,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_localSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DownloadsTable, List<DownloadRow>>
  _downloadsRefsTable(_$VaaniDatabase db) => MultiTypedResultKey.fromTable(
    db.downloads,
    aliasName: 'accounts__id__downloads__account_id',
  );

  $$DownloadsTableProcessedTableManager get downloadsRefs {
    final manager = $$DownloadsTableTableManager(
      $_db,
      $_db.downloads,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_downloadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ItemSettingsTable, List<ItemSettingsRow>>
  _itemSettingsRefsTable(_$VaaniDatabase db) => MultiTypedResultKey.fromTable(
    db.itemSettings,
    aliasName: 'accounts__id__item_settings__account_id',
  );

  $$ItemSettingsTableProcessedTableManager get itemSettingsRefs {
    final manager = $$ItemSettingsTableTableManager(
      $_db,
      $_db.itemSettings,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_itemSettingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$VaaniDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BackendKind, BackendKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Uri, Uri, String> get serverUrl =>
      $composableBuilder(
        column: $table.serverUrl,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activeLibraryId => $composableBuilder(
    column: $table.activeLibraryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get signInGeneration => $composableBuilder(
    column: $table.signInGeneration,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> accountCredentialsRefs(
    Expression<bool> Function($$AccountCredentialsTableFilterComposer f) f,
  ) {
    final $$AccountCredentialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountCredentials,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountCredentialsTableFilterComposer(
            $db: $db,
            $table: $db.accountCredentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> appStateRefs(
    Expression<bool> Function($$AppStateTableFilterComposer f) f,
  ) {
    final $$AppStateTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appState,
      getReferencedColumn: (t) => t.activeAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppStateTableFilterComposer(
            $db: $db,
            $table: $db.appState,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cachedSnapshotsRefs(
    Expression<bool> Function($$CachedSnapshotsTableFilterComposer f) f,
  ) {
    final $$CachedSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cachedSnapshots,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.cachedSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localProgressRefs(
    Expression<bool> Function($$LocalProgressTableFilterComposer f) f,
  ) {
    final $$LocalProgressTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localProgress,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalProgressTableFilterComposer(
            $db: $db,
            $table: $db.localProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localSessionsRefs(
    Expression<bool> Function($$LocalSessionsTableFilterComposer f) f,
  ) {
    final $$LocalSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localSessions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalSessionsTableFilterComposer(
            $db: $db,
            $table: $db.localSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> downloadsRefs(
    Expression<bool> Function($$DownloadsTableFilterComposer f) f,
  ) {
    final $$DownloadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.downloads,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DownloadsTableFilterComposer(
            $db: $db,
            $table: $db.downloads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> itemSettingsRefs(
    Expression<bool> Function($$ItemSettingsTableFilterComposer f) f,
  ) {
    final $$ItemSettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemSettings,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemSettingsTableFilterComposer(
            $db: $db,
            $table: $db.itemSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverUrl => $composableBuilder(
    column: $table.serverUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activeLibraryId => $composableBuilder(
    column: $table.activeLibraryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get signInGeneration => $composableBuilder(
    column: $table.signInGeneration,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<BackendKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Uri, String> get serverUrl =>
      $composableBuilder(column: $table.serverUrl, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get activeLibraryId => $composableBuilder(
    column: $table.activeLibraryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get signInGeneration => $composableBuilder(
    column: $table.signInGeneration,
    builder: (column) => column,
  );

  Expression<T> accountCredentialsRefs<T extends Object>(
    Expression<T> Function($$AccountCredentialsTableAnnotationComposer a) f,
  ) {
    final $$AccountCredentialsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.accountCredentials,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AccountCredentialsTableAnnotationComposer(
                $db: $db,
                $table: $db.accountCredentials,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> appStateRefs<T extends Object>(
    Expression<T> Function($$AppStateTableAnnotationComposer a) f,
  ) {
    final $$AppStateTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appState,
      getReferencedColumn: (t) => t.activeAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppStateTableAnnotationComposer(
            $db: $db,
            $table: $db.appState,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cachedSnapshotsRefs<T extends Object>(
    Expression<T> Function($$CachedSnapshotsTableAnnotationComposer a) f,
  ) {
    final $$CachedSnapshotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cachedSnapshots,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CachedSnapshotsTableAnnotationComposer(
            $db: $db,
            $table: $db.cachedSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> localProgressRefs<T extends Object>(
    Expression<T> Function($$LocalProgressTableAnnotationComposer a) f,
  ) {
    final $$LocalProgressTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localProgress,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalProgressTableAnnotationComposer(
            $db: $db,
            $table: $db.localProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> localSessionsRefs<T extends Object>(
    Expression<T> Function($$LocalSessionsTableAnnotationComposer a) f,
  ) {
    final $$LocalSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localSessions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.localSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> downloadsRefs<T extends Object>(
    Expression<T> Function($$DownloadsTableAnnotationComposer a) f,
  ) {
    final $$DownloadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.downloads,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DownloadsTableAnnotationComposer(
            $db: $db,
            $table: $db.downloads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> itemSettingsRefs<T extends Object>(
    Expression<T> Function($$ItemSettingsTableAnnotationComposer a) f,
  ) {
    final $$ItemSettingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemSettings,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemSettingsTableAnnotationComposer(
            $db: $db,
            $table: $db.itemSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $AccountsTable,
          AccountRow,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (AccountRow, $$AccountsTableReferences),
          AccountRow,
          PrefetchHooks Function({
            bool accountCredentialsRefs,
            bool appStateRefs,
            bool cachedSnapshotsRefs,
            bool localProgressRefs,
            bool localSessionsRefs,
            bool downloadsRefs,
            bool itemSettingsRefs,
          })
        > {
  $$AccountsTableTableManager(_$VaaniDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<BackendKind> kind = const Value.absent(),
                Value<Uri> serverUrl = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String?> activeLibraryId = const Value.absent(),
                Value<int> signInGeneration = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                kind: kind,
                serverUrl: serverUrl,
                userId: userId,
                username: username,
                activeLibraryId: activeLibraryId,
                signInGeneration: signInGeneration,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required BackendKind kind,
                required Uri serverUrl,
                required String userId,
                required String username,
                Value<String?> activeLibraryId = const Value.absent(),
                Value<int> signInGeneration = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                kind: kind,
                serverUrl: serverUrl,
                userId: userId,
                username: username,
                activeLibraryId: activeLibraryId,
                signInGeneration: signInGeneration,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, AccountRow>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                accountCredentialsRefs = false,
                appStateRefs = false,
                cachedSnapshotsRefs = false,
                localProgressRefs = false,
                localSessionsRefs = false,
                downloadsRefs = false,
                itemSettingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (accountCredentialsRefs) db.accountCredentials,
                    if (appStateRefs) db.appState,
                    if (cachedSnapshotsRefs) db.cachedSnapshots,
                    if (localProgressRefs) db.localProgress,
                    if (localSessionsRefs) db.localSessions,
                    if (downloadsRefs) db.downloads,
                    if (itemSettingsRefs) db.itemSettings,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (accountCredentialsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          CredentialsRow,
                          $AccountCredentialsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._accountCredentialsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountCredentialsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (appStateRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          AppStateRow,
                          $AppStateTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._appStateRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).appStateRefs,
                          currentColumn: 'id',
                          referencedColumn: 'active_account_id',
                          typedResults: items,
                        ),
                      if (cachedSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          SnapshotRow,
                          $CachedSnapshotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._cachedSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).cachedSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (localProgressRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          ProgressRow,
                          $LocalProgressTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._localProgressRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).localProgressRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (localSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          SessionRow,
                          $LocalSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._localSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).localSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (downloadsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          DownloadRow,
                          $DownloadsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._downloadsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).downloadsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (itemSettingsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          ItemSettingsRow,
                          $ItemSettingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._itemSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).itemSettingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $AccountsTable,
      AccountRow,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (AccountRow, $$AccountsTableReferences),
      AccountRow,
      PrefetchHooks Function({
        bool accountCredentialsRefs,
        bool appStateRefs,
        bool cachedSnapshotsRefs,
        bool localProgressRefs,
        bool localSessionsRefs,
        bool downloadsRefs,
        bool itemSettingsRefs,
      })
    >;
typedef $$AccountCredentialsTableCreateCompanionBuilder =
    AccountCredentialsCompanion Function({
      required String accountId,
      required Credentials credentials,
      Value<int> rowid,
    });
typedef $$AccountCredentialsTableUpdateCompanionBuilder =
    AccountCredentialsCompanion Function({
      Value<String> accountId,
      Value<Credentials> credentials,
      Value<int> rowid,
    });

final class $$AccountCredentialsTableReferences
    extends
        BaseReferences<
          _$VaaniDatabase,
          $AccountCredentialsTable,
          CredentialsRow
        > {
  $$AccountCredentialsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('account_credentials__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AccountCredentialsTableFilterComposer
    extends Composer<_$VaaniDatabase, $AccountCredentialsTable> {
  $$AccountCredentialsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<Credentials, Credentials, String>
  get credentials => $composableBuilder(
    column: $table.credentials,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountCredentialsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $AccountCredentialsTable> {
  $$AccountCredentialsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get credentials => $composableBuilder(
    column: $table.credentials,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountCredentialsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $AccountCredentialsTable> {
  $$AccountCredentialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<Credentials, String> get credentials =>
      $composableBuilder(
        column: $table.credentials,
        builder: (column) => column,
      );

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountCredentialsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $AccountCredentialsTable,
          CredentialsRow,
          $$AccountCredentialsTableFilterComposer,
          $$AccountCredentialsTableOrderingComposer,
          $$AccountCredentialsTableAnnotationComposer,
          $$AccountCredentialsTableCreateCompanionBuilder,
          $$AccountCredentialsTableUpdateCompanionBuilder,
          (CredentialsRow, $$AccountCredentialsTableReferences),
          CredentialsRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$AccountCredentialsTableTableManager(
    _$VaaniDatabase db,
    $AccountCredentialsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountCredentialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountCredentialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountCredentialsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<Credentials> credentials = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountCredentialsCompanion(
                accountId: accountId,
                credentials: credentials,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required Credentials credentials,
                Value<int> rowid = const Value.absent(),
              }) => AccountCredentialsCompanion.insert(
                accountId: accountId,
                credentials: credentials,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountCredentialsTable, CredentialsRow>(table),
                  $$AccountCredentialsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$AccountCredentialsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$AccountCredentialsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AccountCredentialsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $AccountCredentialsTable,
      CredentialsRow,
      $$AccountCredentialsTableFilterComposer,
      $$AccountCredentialsTableOrderingComposer,
      $$AccountCredentialsTableAnnotationComposer,
      $$AccountCredentialsTableCreateCompanionBuilder,
      $$AccountCredentialsTableUpdateCompanionBuilder,
      (CredentialsRow, $$AccountCredentialsTableReferences),
      CredentialsRow,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$AppStateTableCreateCompanionBuilder = AppStateCompanion Function({
  Value<int> id,
  Value<String?> activeAccountId,
});
typedef $$AppStateTableUpdateCompanionBuilder = AppStateCompanion Function({
  Value<int> id,
  Value<String?> activeAccountId,
});

final class $$AppStateTableReferences
    extends BaseReferences<_$VaaniDatabase, $AppStateTable, AppStateRow> {
  $$AppStateTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _activeAccountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('app_state__active_account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get activeAccountId {
    final $_column = $_itemColumn<String>('active_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activeAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppStateTableFilterComposer
    extends Composer<_$VaaniDatabase, $AppStateTable> {
  $$AppStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get activeAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppStateTableOrderingComposer
    extends Composer<_$VaaniDatabase, $AppStateTable> {
  $$AppStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get activeAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppStateTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $AppStateTable> {
  $$AppStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$AccountsTableAnnotationComposer get activeAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activeAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppStateTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $AppStateTable,
          AppStateRow,
          $$AppStateTableFilterComposer,
          $$AppStateTableOrderingComposer,
          $$AppStateTableAnnotationComposer,
          $$AppStateTableCreateCompanionBuilder,
          $$AppStateTableUpdateCompanionBuilder,
          (AppStateRow, $$AppStateTableReferences),
          AppStateRow,
          PrefetchHooks Function({bool activeAccountId})
        > {
  $$AppStateTableTableManager(_$VaaniDatabase db, $AppStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> activeAccountId = const Value.absent(),
          }) => AppStateCompanion(id: id, activeAccountId: activeAccountId),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> activeAccountId = const Value.absent(),
              }) => AppStateCompanion.insert(
                id: id,
                activeAccountId: activeAccountId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppStateTable, AppStateRow>(table),
                  $$AppStateTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({activeAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (activeAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.activeAccountId,
                        referencedTable: $$AppStateTableReferences
                            ._activeAccountIdTable(db),
                        referencedColumn: $$AppStateTableReferences
                            ._activeAccountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppStateTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $AppStateTable,
      AppStateRow,
      $$AppStateTableFilterComposer,
      $$AppStateTableOrderingComposer,
      $$AppStateTableAnnotationComposer,
      $$AppStateTableCreateCompanionBuilder,
      $$AppStateTableUpdateCompanionBuilder,
      (AppStateRow, $$AppStateTableReferences),
      AppStateRow,
      PrefetchHooks Function({bool activeAccountId})
    >;
typedef $$CachedSnapshotsTableCreateCompanionBuilder =
    CachedSnapshotsCompanion Function({
      required String accountId,
      required SnapshotKind kind,
      required String key,
      required String json,
      required DateTime fetchedAt,
      Value<int> rowid,
    });
typedef $$CachedSnapshotsTableUpdateCompanionBuilder =
    CachedSnapshotsCompanion Function({
      Value<String> accountId,
      Value<SnapshotKind> kind,
      Value<String> key,
      Value<String> json,
      Value<DateTime> fetchedAt,
      Value<int> rowid,
    });

final class $$CachedSnapshotsTableReferences
    extends
        BaseReferences<_$VaaniDatabase, $CachedSnapshotsTable, SnapshotRow> {
  $$CachedSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('cached_snapshots__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CachedSnapshotsTableFilterComposer
    extends Composer<_$VaaniDatabase, $CachedSnapshotsTable> {
  $$CachedSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<SnapshotKind, SnapshotKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CachedSnapshotsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $CachedSnapshotsTable> {
  $$CachedSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CachedSnapshotsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $CachedSnapshotsTable> {
  $$CachedSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<SnapshotKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CachedSnapshotsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $CachedSnapshotsTable,
          SnapshotRow,
          $$CachedSnapshotsTableFilterComposer,
          $$CachedSnapshotsTableOrderingComposer,
          $$CachedSnapshotsTableAnnotationComposer,
          $$CachedSnapshotsTableCreateCompanionBuilder,
          $$CachedSnapshotsTableUpdateCompanionBuilder,
          (SnapshotRow, $$CachedSnapshotsTableReferences),
          SnapshotRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$CachedSnapshotsTableTableManager(
    _$VaaniDatabase db,
    $CachedSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<SnapshotKind> kind = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedSnapshotsCompanion(
                accountId: accountId,
                kind: kind,
                key: key,
                json: json,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required SnapshotKind kind,
                required String key,
                required String json,
                required DateTime fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedSnapshotsCompanion.insert(
                accountId: accountId,
                kind: kind,
                key: key,
                json: json,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedSnapshotsTable, SnapshotRow>(table),
                  $$CachedSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$CachedSnapshotsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$CachedSnapshotsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CachedSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $CachedSnapshotsTable,
      SnapshotRow,
      $$CachedSnapshotsTableFilterComposer,
      $$CachedSnapshotsTableOrderingComposer,
      $$CachedSnapshotsTableAnnotationComposer,
      $$CachedSnapshotsTableCreateCompanionBuilder,
      $$CachedSnapshotsTableUpdateCompanionBuilder,
      (SnapshotRow, $$CachedSnapshotsTableReferences),
      SnapshotRow,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$LocalProgressTableCreateCompanionBuilder =
    LocalProgressCompanion Function({
      required String accountId,
      required String itemId,
      required String episodeId,
      required Progress progress,
      required bool pending,
      Value<int> rowid,
    });
typedef $$LocalProgressTableUpdateCompanionBuilder =
    LocalProgressCompanion Function({
      Value<String> accountId,
      Value<String> itemId,
      Value<String> episodeId,
      Value<Progress> progress,
      Value<bool> pending,
      Value<int> rowid,
    });

final class $$LocalProgressTableReferences
    extends BaseReferences<_$VaaniDatabase, $LocalProgressTable, ProgressRow> {
  $$LocalProgressTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('local_progress__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalProgressTableFilterComposer
    extends Composer<_$VaaniDatabase, $LocalProgressTable> {
  $$LocalProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Progress, Progress, String> get progress =>
      $composableBuilder(
        column: $table.progress,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalProgressTableOrderingComposer
    extends Composer<_$VaaniDatabase, $LocalProgressTable> {
  $$LocalProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalProgressTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $LocalProgressTable> {
  $$LocalProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Progress, String> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalProgressTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $LocalProgressTable,
          ProgressRow,
          $$LocalProgressTableFilterComposer,
          $$LocalProgressTableOrderingComposer,
          $$LocalProgressTableAnnotationComposer,
          $$LocalProgressTableCreateCompanionBuilder,
          $$LocalProgressTableUpdateCompanionBuilder,
          (ProgressRow, $$LocalProgressTableReferences),
          ProgressRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$LocalProgressTableTableManager(
    _$VaaniDatabase db,
    $LocalProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<Progress> progress = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalProgressCompanion(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                progress: progress,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String itemId,
                required String episodeId,
                required Progress progress,
                required bool pending,
                Value<int> rowid = const Value.absent(),
              }) => LocalProgressCompanion.insert(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                progress: progress,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalProgressTable, ProgressRow>(table),
                  $$LocalProgressTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$LocalProgressTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$LocalProgressTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LocalProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $LocalProgressTable,
      ProgressRow,
      $$LocalProgressTableFilterComposer,
      $$LocalProgressTableOrderingComposer,
      $$LocalProgressTableAnnotationComposer,
      $$LocalProgressTableCreateCompanionBuilder,
      $$LocalProgressTableUpdateCompanionBuilder,
      (ProgressRow, $$LocalProgressTableReferences),
      ProgressRow,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$LocalSessionsTableCreateCompanionBuilder =
    LocalSessionsCompanion Function({
      required String accountId,
      required String id,
      required ListeningSession session,
      required bool pending,
      Value<int> rowid,
    });
typedef $$LocalSessionsTableUpdateCompanionBuilder =
    LocalSessionsCompanion Function({
      Value<String> accountId,
      Value<String> id,
      Value<ListeningSession> session,
      Value<bool> pending,
      Value<int> rowid,
    });

final class $$LocalSessionsTableReferences
    extends BaseReferences<_$VaaniDatabase, $LocalSessionsTable, SessionRow> {
  $$LocalSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('local_sessions__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalSessionsTableFilterComposer
    extends Composer<_$VaaniDatabase, $LocalSessionsTable> {
  $$LocalSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ListeningSession, ListeningSession, String>
  get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalSessionsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $LocalSessionsTable> {
  $$LocalSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalSessionsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $LocalSessionsTable> {
  $$LocalSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ListeningSession, String> get session =>
      $composableBuilder(column: $table.session, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalSessionsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $LocalSessionsTable,
          SessionRow,
          $$LocalSessionsTableFilterComposer,
          $$LocalSessionsTableOrderingComposer,
          $$LocalSessionsTableAnnotationComposer,
          $$LocalSessionsTableCreateCompanionBuilder,
          $$LocalSessionsTableUpdateCompanionBuilder,
          (SessionRow, $$LocalSessionsTableReferences),
          SessionRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$LocalSessionsTableTableManager(
    _$VaaniDatabase db,
    $LocalSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<ListeningSession> session = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalSessionsCompanion(
                accountId: accountId,
                id: id,
                session: session,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String id,
                required ListeningSession session,
                required bool pending,
                Value<int> rowid = const Value.absent(),
              }) => LocalSessionsCompanion.insert(
                accountId: accountId,
                id: id,
                session: session,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSessionsTable, SessionRow>(table),
                  $$LocalSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$LocalSessionsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$LocalSessionsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LocalSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $LocalSessionsTable,
      SessionRow,
      $$LocalSessionsTableFilterComposer,
      $$LocalSessionsTableOrderingComposer,
      $$LocalSessionsTableAnnotationComposer,
      $$LocalSessionsTableCreateCompanionBuilder,
      $$LocalSessionsTableUpdateCompanionBuilder,
      (SessionRow, $$LocalSessionsTableReferences),
      SessionRow,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$DownloadsTableCreateCompanionBuilder = DownloadsCompanion Function({
  required String accountId,
  required String itemId,
  required String episodeId,
  required ItemDetail item,
  required DownloadState state,
  required DateTime addedAt,
  Value<int> rowid,
});
typedef $$DownloadsTableUpdateCompanionBuilder = DownloadsCompanion Function({
  Value<String> accountId,
  Value<String> itemId,
  Value<String> episodeId,
  Value<ItemDetail> item,
  Value<DownloadState> state,
  Value<DateTime> addedAt,
  Value<int> rowid,
});

final class $$DownloadsTableReferences
    extends BaseReferences<_$VaaniDatabase, $DownloadsTable, DownloadRow> {
  $$DownloadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('downloads__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DownloadsTableFilterComposer
    extends Composer<_$VaaniDatabase, $DownloadsTable> {
  $$DownloadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ItemDetail, ItemDetail, String> get item =>
      $composableBuilder(
        column: $table.item,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DownloadState, DownloadState, String>
  get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $DownloadsTable> {
  $$DownloadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $DownloadsTable> {
  $$DownloadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ItemDetail, String> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DownloadState, String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $DownloadsTable,
          DownloadRow,
          $$DownloadsTableFilterComposer,
          $$DownloadsTableOrderingComposer,
          $$DownloadsTableAnnotationComposer,
          $$DownloadsTableCreateCompanionBuilder,
          $$DownloadsTableUpdateCompanionBuilder,
          (DownloadRow, $$DownloadsTableReferences),
          DownloadRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$DownloadsTableTableManager(_$VaaniDatabase db, $DownloadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<ItemDetail> item = const Value.absent(),
                Value<DownloadState> state = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DownloadsCompanion(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                item: item,
                state: state,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String itemId,
                required String episodeId,
                required ItemDetail item,
                required DownloadState state,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => DownloadsCompanion.insert(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                item: item,
                state: state,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DownloadsTable, DownloadRow>(table),
                  $$DownloadsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$DownloadsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$DownloadsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DownloadsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $DownloadsTable,
      DownloadRow,
      $$DownloadsTableFilterComposer,
      $$DownloadsTableOrderingComposer,
      $$DownloadsTableAnnotationComposer,
      $$DownloadsTableCreateCompanionBuilder,
      $$DownloadsTableUpdateCompanionBuilder,
      (DownloadRow, $$DownloadsTableReferences),
      DownloadRow,
      PrefetchHooks Function({bool accountId})
    >;
typedef $$DownloadedFilesTableCreateCompanionBuilder =
    DownloadedFilesCompanion Function({
      required String accountId,
      required String itemId,
      required String episodeId,
      required int position,
      required String relativePath,
      Value<int?> size,
      required bool done,
      Value<int> rowid,
    });
typedef $$DownloadedFilesTableUpdateCompanionBuilder =
    DownloadedFilesCompanion Function({
      Value<String> accountId,
      Value<String> itemId,
      Value<String> episodeId,
      Value<int> position,
      Value<String> relativePath,
      Value<int?> size,
      Value<bool> done,
      Value<int> rowid,
    });

class $$DownloadedFilesTableFilterComposer
    extends Composer<_$VaaniDatabase, $DownloadedFilesTable> {
  $$DownloadedFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DownloadedFilesTableOrderingComposer
    extends Composer<_$VaaniDatabase, $DownloadedFilesTable> {
  $$DownloadedFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DownloadedFilesTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $DownloadedFilesTable> {
  $$DownloadedFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);
}

class $$DownloadedFilesTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $DownloadedFilesTable,
          DownloadedFileRow,
          $$DownloadedFilesTableFilterComposer,
          $$DownloadedFilesTableOrderingComposer,
          $$DownloadedFilesTableAnnotationComposer,
          $$DownloadedFilesTableCreateCompanionBuilder,
          $$DownloadedFilesTableUpdateCompanionBuilder,
          (
            DownloadedFileRow,
            BaseReferences<
              _$VaaniDatabase,
              $DownloadedFilesTable,
              DownloadedFileRow
            >,
          ),
          DownloadedFileRow,
          PrefetchHooks Function()
        > {
  $$DownloadedFilesTableTableManager(
    _$VaaniDatabase db,
    $DownloadedFilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadedFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadedFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadedFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<int?> size = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DownloadedFilesCompanion(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                position: position,
                relativePath: relativePath,
                size: size,
                done: done,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String itemId,
                required String episodeId,
                required int position,
                required String relativePath,
                Value<int?> size = const Value.absent(),
                required bool done,
                Value<int> rowid = const Value.absent(),
              }) => DownloadedFilesCompanion.insert(
                accountId: accountId,
                itemId: itemId,
                episodeId: episodeId,
                position: position,
                relativePath: relativePath,
                size: size,
                done: done,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DownloadedFilesTable, DownloadedFileRow>(table),
                  BaseReferences<
                    _$VaaniDatabase,
                    $DownloadedFilesTable,
                    DownloadedFileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DownloadedFilesTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $DownloadedFilesTable,
      DownloadedFileRow,
      $$DownloadedFilesTableFilterComposer,
      $$DownloadedFilesTableOrderingComposer,
      $$DownloadedFilesTableAnnotationComposer,
      $$DownloadedFilesTableCreateCompanionBuilder,
      $$DownloadedFilesTableUpdateCompanionBuilder,
      (
        DownloadedFileRow,
        BaseReferences<
          _$VaaniDatabase,
          $DownloadedFilesTable,
          DownloadedFileRow
        >,
      ),
      DownloadedFileRow,
      PrefetchHooks Function()
    >;
typedef $$StoredSettingsTableCreateCompanionBuilder =
    StoredSettingsCompanion Function({Value<int> id, required String json});
typedef $$StoredSettingsTableUpdateCompanionBuilder =
    StoredSettingsCompanion Function({Value<int> id, Value<String> json});

class $$StoredSettingsTableFilterComposer
    extends Composer<_$VaaniDatabase, $StoredSettingsTable> {
  $$StoredSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StoredSettingsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $StoredSettingsTable> {
  $$StoredSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StoredSettingsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $StoredSettingsTable> {
  $$StoredSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);
}

class $$StoredSettingsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $StoredSettingsTable,
          SettingsRow,
          $$StoredSettingsTableFilterComposer,
          $$StoredSettingsTableOrderingComposer,
          $$StoredSettingsTableAnnotationComposer,
          $$StoredSettingsTableCreateCompanionBuilder,
          $$StoredSettingsTableUpdateCompanionBuilder,
          (
            SettingsRow,
            BaseReferences<_$VaaniDatabase, $StoredSettingsTable, SettingsRow>,
          ),
          SettingsRow,
          PrefetchHooks Function()
        > {
  $$StoredSettingsTableTableManager(
    _$VaaniDatabase db,
    $StoredSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StoredSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StoredSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StoredSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> json = const Value.absent(),
          }) => StoredSettingsCompanion(id: id, json: json),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String json,
          }) => StoredSettingsCompanion.insert(id: id, json: json),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StoredSettingsTable, SettingsRow>(table),
                  BaseReferences<
                    _$VaaniDatabase,
                    $StoredSettingsTable,
                    SettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StoredSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $StoredSettingsTable,
      SettingsRow,
      $$StoredSettingsTableFilterComposer,
      $$StoredSettingsTableOrderingComposer,
      $$StoredSettingsTableAnnotationComposer,
      $$StoredSettingsTableCreateCompanionBuilder,
      $$StoredSettingsTableUpdateCompanionBuilder,
      (
        SettingsRow,
        BaseReferences<_$VaaniDatabase, $StoredSettingsTable, SettingsRow>,
      ),
      SettingsRow,
      PrefetchHooks Function()
    >;
typedef $$ItemSettingsTableCreateCompanionBuilder =
    ItemSettingsCompanion Function({
      required String accountId,
      required String itemId,
      required String json,
      Value<int> rowid,
    });
typedef $$ItemSettingsTableUpdateCompanionBuilder =
    ItemSettingsCompanion Function({
      Value<String> accountId,
      Value<String> itemId,
      Value<String> json,
      Value<int> rowid,
    });

final class $$ItemSettingsTableReferences
    extends
        BaseReferences<_$VaaniDatabase, $ItemSettingsTable, ItemSettingsRow> {
  $$ItemSettingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$VaaniDatabase db) =>
      db.accounts.createAlias('item_settings__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemSettingsTableFilterComposer
    extends Composer<_$VaaniDatabase, $ItemSettingsTable> {
  $$ItemSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemSettingsTableOrderingComposer
    extends Composer<_$VaaniDatabase, $ItemSettingsTable> {
  $$ItemSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemSettingsTableAnnotationComposer
    extends Composer<_$VaaniDatabase, $ItemSettingsTable> {
  $$ItemSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemSettingsTableTableManager
    extends
        RootTableManager<
          _$VaaniDatabase,
          $ItemSettingsTable,
          ItemSettingsRow,
          $$ItemSettingsTableFilterComposer,
          $$ItemSettingsTableOrderingComposer,
          $$ItemSettingsTableAnnotationComposer,
          $$ItemSettingsTableCreateCompanionBuilder,
          $$ItemSettingsTableUpdateCompanionBuilder,
          (ItemSettingsRow, $$ItemSettingsTableReferences),
          ItemSettingsRow,
          PrefetchHooks Function({bool accountId})
        > {
  $$ItemSettingsTableTableManager(_$VaaniDatabase db, $ItemSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemSettingsCompanion(
                accountId: accountId,
                itemId: itemId,
                json: json,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String itemId,
                required String json,
                Value<int> rowid = const Value.absent(),
              }) => ItemSettingsCompanion.insert(
                accountId: accountId,
                itemId: itemId,
                json: json,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItemSettingsTable, ItemSettingsRow>(table),
                  $$ItemSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (accountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.accountId,
                        referencedTable: $$ItemSettingsTableReferences
                            ._accountIdTable(db),
                        referencedColumn: $$ItemSettingsTableReferences
                            ._accountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItemSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$VaaniDatabase,
      $ItemSettingsTable,
      ItemSettingsRow,
      $$ItemSettingsTableFilterComposer,
      $$ItemSettingsTableOrderingComposer,
      $$ItemSettingsTableAnnotationComposer,
      $$ItemSettingsTableCreateCompanionBuilder,
      $$ItemSettingsTableUpdateCompanionBuilder,
      (ItemSettingsRow, $$ItemSettingsTableReferences),
      ItemSettingsRow,
      PrefetchHooks Function({bool accountId})
    >;

class $VaaniDatabaseManager {
  final _$VaaniDatabase _db;
  $VaaniDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$AccountCredentialsTableTableManager get accountCredentials =>
      $$AccountCredentialsTableTableManager(_db, _db.accountCredentials);
  $$AppStateTableTableManager get appState =>
      $$AppStateTableTableManager(_db, _db.appState);
  $$CachedSnapshotsTableTableManager get cachedSnapshots =>
      $$CachedSnapshotsTableTableManager(_db, _db.cachedSnapshots);
  $$LocalProgressTableTableManager get localProgress =>
      $$LocalProgressTableTableManager(_db, _db.localProgress);
  $$LocalSessionsTableTableManager get localSessions =>
      $$LocalSessionsTableTableManager(_db, _db.localSessions);
  $$DownloadsTableTableManager get downloads =>
      $$DownloadsTableTableManager(_db, _db.downloads);
  $$DownloadedFilesTableTableManager get downloadedFiles =>
      $$DownloadedFilesTableTableManager(_db, _db.downloadedFiles);
  $$StoredSettingsTableTableManager get storedSettings =>
      $$StoredSettingsTableTableManager(_db, _db.storedSettings);
  $$ItemSettingsTableTableManager get itemSettings =>
      $$ItemSettingsTableTableManager(_db, _db.itemSettings);
}
