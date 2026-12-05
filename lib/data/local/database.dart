import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'database.g.dart';

/// The app's local store. Encrypted at rest, see `openVaaniDatabase`.
@DriftDatabase(tables: [Accounts, AccountCredentials, AppState])
class VaaniDatabase extends _$VaaniDatabase {
  VaaniDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );
}

@DataClassName('AccountRow')
class Accounts extends Table {
  TextColumn get id => text()();
  TextColumn get kind => textEnum<BackendKind>()();
  TextColumn get serverUrl => text().map(const UriConverter())();
  TextColumn get userId => text()();
  TextColumn get username => text()();
  TextColumn get activeLibraryId => text().nullable()();
  IntColumn get signInGeneration => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {kind, serverUrl, userId},
  ];
}

/// Apart from [Accounts] so that a token renewal does not wake up watchers of
/// accounts.
@DataClassName('CredentialsRow')
class AccountCredentials extends Table {
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get credentials => text().map(const CredentialsConverter())();

  @override
  Set<Column> get primaryKey => {accountId};
}

/// A single row ([singleRow]) of app-wide state.
@DataClassName('AppStateRow')
class AppState extends Table {
  static const singleRow = 0;

  IntColumn get id => integer()();
  TextColumn get activeAccountId => text().nullable().references(
    Accounts,
    #id,
    onDelete: KeyAction.setNull,
  )();

  @override
  Set<Column> get primaryKey => {id};
}

class UriConverter extends TypeConverter<Uri, String> {
  const UriConverter();

  @override
  Uri fromSql(String fromDb) => Uri.parse(fromDb);

  @override
  String toSql(Uri value) => value.toString();
}

class CredentialsConverter extends TypeConverter<Credentials, String> {
  const CredentialsConverter();

  @override
  Credentials fromSql(String fromDb) =>
      Credentials.fromJson(jsonDecode(fromDb) as Map<String, dynamic>);

  @override
  String toSql(Credentials value) => jsonEncode(value.toJson());
}
