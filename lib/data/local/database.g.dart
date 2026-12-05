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

abstract class _$VaaniDatabase extends GeneratedDatabase {
  _$VaaniDatabase(QueryExecutor e) : super(e);
  $VaaniDatabaseManager get managers => $VaaniDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $AccountCredentialsTable accountCredentials =
      $AccountCredentialsTable(this);
  late final $AppStateTable appState = $AppStateTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accounts,
    accountCredentials,
    appState,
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
              ({accountCredentialsRefs = false, appStateRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (accountCredentialsRefs) db.accountCredentials,
                    if (appStateRefs) db.appState,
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
      PrefetchHooks Function({bool accountCredentialsRefs, bool appStateRefs})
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

class $VaaniDatabaseManager {
  final _$VaaniDatabase _db;
  $VaaniDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$AccountCredentialsTableTableManager get accountCredentials =>
      $$AccountCredentialsTableTableManager(_db, _db.accountCredentials);
  $$AppStateTableTableManager get appState =>
      $$AppStateTableTableManager(_db, _db.appState);
}
