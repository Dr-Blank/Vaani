import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:uuid/uuid.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('AccountRepository');

/// No account is active: the user has to sign in.
class NoActiveAccountException implements Exception {
  const NoActiveAccountException();

  @override
  String toString() => 'NoActiveAccountException';
}

/// [account] has no stored credentials, e.g. it came from a backup without
/// them: the user has to sign in again.
class SignInRequiredException implements Exception {
  const SignInRequiredException(this.account);

  final Account account;

  @override
  String toString() => 'SignInRequiredException(${account.username})';
}

/// Accounts and their credentials: signing in, renewing and backup.
class AccountRepository {
  AccountRepository(this._db, this._registry, {String Function()? newId})
    : _newId = newId ?? const Uuid().v4;

  final VaaniDatabase _db;
  final BackendRegistry _registry;
  final String Function() _newId;

  Stream<List<Account>> watchAll() =>
      _db.select(_db.accounts).map(_account).watch();

  Future<List<Account>> all() => _db.select(_db.accounts).map(_account).get();

  /// Every stored token and key.
  Future<List<String>> secrets() async => [
    for (final row in await _db.select(_db.accountCredentials).get())
      ...row.credentials.secrets,
  ];

  /// Emits again when the active account or any of its fields change, never
  /// when only its credentials do.
  Stream<Account?> watchActive() => _activeQuery().watchSingleOrNull().map(
    (row) => row == null ? null : _account(row.readTable(_db.accounts)),
  );

  Future<Account?> active() async {
    final row = await _activeQuery().getSingleOrNull();
    return row == null ? null : _account(row.readTable(_db.accounts));
  }

  JoinedSelectStatement<HasResultSet, dynamic> _activeQuery() =>
      _db.select(_db.appState).join([
        innerJoin(
          _db.accounts,
          _db.accounts.id.equalsExp(_db.appState.activeAccountId),
        ),
      ]);

  Future<void> setActive(AccountId? id) {
    _logger.info('Active account: ${id?.value}');
    return _db
        .into(_db.appState)
        .insertOnConflictUpdate(
          AppStateCompanion.insert(
            id: const Value(AppState.singleRow),
            activeAccountId: Value(id?.value),
          ),
        );
  }

  Future<void> setActiveLibrary(AccountId id, LibraryId? library) {
    _logger.info('Active library of ${id.value}: ${library?.value}');
    return (_db.update(_db.accounts)..where((a) => a.id.equals(id.value)))
        .write(AccountsCompanion(activeLibraryId: Value(library?.value)));
  }

  Future<Credentials?> credentials(AccountId id) async {
    final row = await (_db.select(
      _db.accountCredentials,
    )..where((c) => c.accountId.equals(id.value))).getSingleOrNull();
    return row?.credentials;
  }

  /// Every stored token and key, again whenever one changes; also each one an
  /// open backend renews, even when it is not stored.
  Stream<List<String>> watchSecrets() {
    final stored = _db
        .select(_db.accountCredentials)
        .watch()
        .map((rows) => [for (final row in rows) ...row.credentials.secrets]);
    final subs = <StreamSubscription<List<String>>>[];
    late final StreamController<List<String>> out;
    out = StreamController(
      onListen: () => subs.addAll([
        stored.listen(out.add, onError: out.addError),
        _renewed.stream.listen(out.add),
      ]),
      onCancel: () => Future.wait([for (final s in subs) s.cancel()]),
    );
    return out.stream;
  }

  final _renewed = StreamController<List<String>>.broadcast();

  Future<void> saveCredentials(AccountId id, Credentials credentials) => _db
      .into(_db.accountCredentials)
      .insertOnConflictUpdate(
        AccountCredentialsCompanion.insert(
          accountId: id.value,
          credentials: credentials,
        ),
      );

  /// Signs in with a password, stores the account and makes it active.
  /// Signing in again as the same user on the same server updates that
  /// account instead of adding another.
  Future<Account> signIn(
    BackendKind kind,
    Uri url, {
    required String username,
    required String password,
  }) async {
    final signedIn = await _registry[kind].signIn(
      url,
      username: username,
      password: password,
    );
    return _keep(kind, url, signedIn.backend, signedIn.credentials);
  }

  /// Starts a browser sign-in on [url] that comes back to [redirectUri];
  /// finish it with [completeBrowserSignIn].
  Future<BrowserSignIn> startBrowserSignIn(
    BackendKind kind,
    Uri url, {
    required Uri redirectUri,
  }) => _registry[kind].startBrowserSignIn(url, redirectUri: redirectUri);

  /// Finishes [signIn] with the [redirect] the browser came back with,
  /// stores the account and makes it active.
  Future<Account> completeBrowserSignIn(
    BackendKind kind,
    Uri url,
    BrowserSignIn signIn,
    Uri redirect,
  ) async {
    final signedIn = await signIn.complete(redirect);
    return _keep(kind, url, signedIn.backend, signedIn.credentials);
  }

  /// Signs in with an API key made on the server, stores the account and
  /// makes it active.
  Future<Account> signInWithApiKey(
    BackendKind kind,
    Uri url,
    String key,
  ) async {
    final credentials = Credentials.apiKey(key);
    final backend = await _registry[kind].open(url, credentials);
    return _keep(kind, url, backend, credentials);
  }

  Future<Account> _keep(
    BackendKind kind,
    Uri url,
    MediaBackend backend,
    Credentials credentials,
  ) async {
    try {
      final user = backend.auth.currentUser;
      return await _db.transaction(() async {
        final existing =
            await (_db.select(_db.accounts)..where(
                  (a) =>
                      a.kind.equalsValue(kind) &
                      a.serverUrl.equalsValue(url) &
                      a.userId.equals(user.id),
                ))
                .getSingleOrNull();
        final account = Account(
          id: AccountId(existing?.id ?? _newId()),
          kind: kind,
          serverUrl: url,
          userId: user.id,
          username: user.username,
          activeLibraryId: existing?.activeLibraryId == null
              ? null
              : LibraryId(existing!.activeLibraryId!),
          signInGeneration: (existing?.signInGeneration ?? 0) + 1,
        );
        await _write(account, credentials);
        await setActive(account.id);
        _logger.info(
          'Signed in ${account.id.value} (${kind.name}), '
          '${existing == null ? 'new account' : 'existing account'}',
        );
        return account;
      });
    } finally {
      // The app opens its own backend for the active account.
      await backend.close();
    }
  }

  /// Opens the backend of account [id] with its stored credentials and
  /// stores the credentials it renews, until the account is signed into
  /// again.
  Future<MediaBackend> open(AccountId id) async {
    final row = await _row(id);
    if (row == null) throw const NoActiveAccountException();
    final account = _account(row);
    final stored = await credentials(id);
    if (stored == null) throw SignInRequiredException(account);
    return _registry[account.kind].open(
      account.serverUrl,
      stored,
      onCredentialsChanged: (renewed) {
        // A backend from before the latest sign-in still uses what it
        // renewed, though it is not stored.
        _renewed.add(renewed.secrets);
        unawaited(
          _saveRenewed(id, account.signInGeneration, renewed).catchError(
            (Object e, StackTrace st) =>
                _logger.severe('Could not store renewed credentials', e, st),
          ),
        );
      },
    );
  }

  /// A backend opened before the latest sign-in must not overwrite the
  /// credentials that sign-in stored.
  Future<void> _saveRenewed(
    AccountId id,
    int generation,
    Credentials renewed,
  ) => _db.transaction(() async {
    if ((await _row(id))?.signInGeneration != generation) return;
    await saveCredentials(id, renewed);
  });

  Future<AccountRow?> _row(AccountId id) => (_db.select(
    _db.accounts,
  )..where((a) => a.id.equals(id.value))).getSingleOrNull();

  /// Forgets account [id] and its credentials. Pass its open [backend] to
  /// end the session on the server too; that is skipped when it fails, e.g.
  /// offline.
  Future<void> remove(AccountId id, {MediaBackend? backend}) async {
    if (backend != null) {
      try {
        await backend.auth.logout();
      } on Exception catch (e) {
        _logger.info('Logout failed; forgetting the account anyway', e);
      }
    }
    _logger.info('Signed out ${id.value}');
    await (_db.delete(_db.accounts)..where((a) => a.id.equals(id.value))).go();
  }

  /// Everything needed to restore the accounts elsewhere. With
  /// [includeCredentials] the result holds secrets in clear text.
  Future<AccountsBackup> exportAccounts({
    required bool includeCredentials,
  }) => _db.transaction(() async {
    final accounts = await _db.select(_db.accounts).get();
    final stored = includeCredentials
        ? {
            for (final row in await _db.select(_db.accountCredentials).get())
              row.accountId: row.credentials,
          }
        : const <String, Credentials>{};
    return AccountsBackup(
      accounts: [
        for (final row in accounts)
          AccountBackup(account: _account(row), credentials: stored[row.id]),
      ],
      activeAccountId: (await active())?.id,
    );
  });

  /// Adds the accounts in [backup], replacing any with the same id or the
  /// same user on the same server, and makes its active account active.
  /// An account with the same id is updated in place, so what this device
  /// keeps for it (progress, downloads, settings) stays; one without
  /// credentials in [backup] keeps the sign-in it has here.
  Future<void> importAccounts(AccountsBackup backup) =>
      _db.transaction(() async {
        for (final AccountBackup(:account, :credentials) in backup.accounts) {
          final sameId = _db.accounts.id.equals(account.id.value);
          final replaced =
              sameId |
              (_db.accounts.kind.equalsValue(account.kind) &
                  _db.accounts.serverUrl.equalsValue(account.serverUrl) &
                  _db.accounts.userId.equals(account.userId));
          final previous = await (_db.select(
            _db.accounts,
          )..where((_) => replaced)).get();
          Credentials? kept;
          for (final row in previous) {
            kept ??= await this.credentials(AccountId(row.id));
          }
          await (_db.delete(
            _db.accounts,
          )..where((_) => replaced & sameId.not())).go();
          // Beyond every generation a running backend may have opened with.
          final generation = [
            account.signInGeneration,
            ...previous.map((row) => row.signInGeneration),
          ].reduce(max);
          await _write(
            account.copyWith(signInGeneration: generation + 1),
            credentials ?? kept,
          );
        }
        if (backup.activeAccountId case final id?) await setActive(id);
        _logger.info('Imported ${backup.accounts.length} accounts');
      });

  Future<void> _write(Account account, Credentials? credentials) async {
    await _db
        .into(_db.accounts)
        .insertOnConflictUpdate(
          AccountsCompanion.insert(
            id: account.id.value,
            kind: account.kind,
            serverUrl: account.serverUrl,
            userId: account.userId,
            username: account.username,
            activeLibraryId: Value(account.activeLibraryId?.value),
            signInGeneration: Value(account.signInGeneration),
          ),
        );
    if (credentials != null) await saveCredentials(account.id, credentials);
  }

  static Account _account(AccountRow row) => Account(
    id: AccountId(row.id),
    kind: row.kind,
    serverUrl: row.serverUrl,
    userId: row.userId,
    username: row.username,
    activeLibraryId: row.activeLibraryId == null
        ? null
        : LibraryId(row.activeLibraryId!),
    signInGeneration: row.signInGeneration,
  );
}
