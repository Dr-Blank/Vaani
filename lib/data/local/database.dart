import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'database.g.dart';

/// The app's local store. Encrypted at rest, see `openVaaniDatabase`.
@DriftDatabase(
  tables: [
    Accounts,
    AccountCredentials,
    AppState,
    CachedSnapshots,
    LocalProgress,
    LocalSessions,
    Downloads,
    DownloadedFiles,
  ],
)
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

enum SnapshotKind {
  libraries,
  library,
  filterValues,
  browse,
  item,
  shelves,
  author,
  series,
  stats,

  /// Queries this device searched for; local only, never from a server.
  recentSearches,
}

/// Server data as last fetched, shown before a refresh and while offline.
@DataClassName('SnapshotRow')
class CachedSnapshots extends Table {
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get kind => textEnum<SnapshotKind>()();
  TextColumn get key => text()();
  TextColumn get json => text()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {accountId, kind, key};
}

/// Progress as this device knows it. [pending] rows still have to reach the
/// server.
@DataClassName('ProgressRow')
class LocalProgress extends Table {
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get itemId => text()();

  /// Empty for a book: a primary key column can't be null.
  TextColumn get episodeId => text()();
  TextColumn get progress => text().map(const ProgressConverter())();
  BoolColumn get pending => boolean()();

  @override
  Set<Column> get primaryKey => {accountId, itemId, episodeId};
}

/// Sessions played on this device. [pending] ones still have to be uploaded
/// as offline sessions.
@DataClassName('SessionRow')
class LocalSessions extends Table {
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get id => text()();
  TextColumn get session => text().map(const ListeningSessionConverter())();
  BoolColumn get pending => boolean()();

  @override
  Set<Column> get primaryKey => {accountId, id};
}

enum DownloadState {
  queued,
  running,
  done,
  failed;

  /// Every file is on the device, so the item can play offline.
  bool get isPlayable => this == done;
}

@DataClassName('DownloadRow')
class Downloads extends Table {
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.cascade)();
  TextColumn get itemId => text()();

  /// Empty for a book: a primary key column can't be null.
  TextColumn get episodeId => text()();
  TextColumn get item => text().map(const ItemDetailConverter())();
  TextColumn get state => textEnum<DownloadState>()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {accountId, itemId, episodeId};
}

/// The files of a download, in the order the backend listed them, which is
/// track order.
@DataClassName('DownloadedFileRow')
class DownloadedFiles extends Table {
  TextColumn get accountId => text()();
  TextColumn get itemId => text()();
  TextColumn get episodeId => text()();
  IntColumn get position => integer()();
  TextColumn get relativePath => text()();
  IntColumn get size => integer().nullable()();
  BoolColumn get done => boolean()();

  @override
  Set<Column> get primaryKey => {accountId, itemId, episodeId, position};

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (account_id, item_id, episode_id) '
        'REFERENCES downloads (account_id, item_id, episode_id) '
        'ON DELETE CASCADE',
  ];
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

abstract class _JsonConverter<T> extends TypeConverter<T, String> {
  const _JsonConverter();

  T decode(Map<String, dynamic> json);

  @override
  T fromSql(String fromDb) =>
      decode(jsonDecode(fromDb) as Map<String, dynamic>);

  @override
  String toSql(T value) => jsonEncode(value);
}

class ProgressConverter extends _JsonConverter<Progress> {
  const ProgressConverter();

  @override
  Progress decode(Map<String, dynamic> json) => Progress.fromJson(json);
}

class ListeningSessionConverter extends _JsonConverter<ListeningSession> {
  const ListeningSessionConverter();

  @override
  ListeningSession decode(Map<String, dynamic> json) =>
      ListeningSession.fromJson(json);
}

class ItemDetailConverter extends _JsonConverter<ItemDetail> {
  const ItemDetailConverter();

  @override
  ItemDetail decode(Map<String, dynamic> json) => ItemDetail.fromJson(json);
}
