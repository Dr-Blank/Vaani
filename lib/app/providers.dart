import 'dart:async';
import 'dart:io';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/data/downloads/file_fetcher.dart';
import 'package:vaani/data/downloads/free_space.dart';
import 'package:vaani/data/local/cover_cache.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani/data/repositories/backup_repository.dart';
import 'package:vaani/data/repositories/cover_repository.dart';
import 'package:vaani/db/cache_manager.dart' show imageCacheManager;
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/data/repositories/home_repository.dart';
import 'package:vaani/data/repositories/item_repository.dart';
import 'package:vaani/data/repositories/library_repository.dart';
import 'package:vaani/data/repositories/people_repository.dart';
import 'package:vaani/data/repositories/recent_searches_repository.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani/data/repositories/stats_repository.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'providers.g.dart';

final _logger = Logger('providers');

/// Opened at startup (`openVaaniDatabase`) and passed in as an override.
@Riverpod(keepAlive: true)
VaaniDatabase vaaniDatabase(Ref ref) =>
    throw UnimplementedError('override vaaniDatabaseProvider at startup');

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    SettingsRepository(ref.watch(vaaniDatabaseProvider));

@Riverpod(keepAlive: true)
BackupRepository backupRepository(Ref ref) => BackupRepository(
  ref.watch(vaaniDatabaseProvider),
  ref.watch(accountRepositoryProvider),
  ref.watch(settingsRepositoryProvider),
);

@Riverpod(keepAlive: true)
BackendRegistry backendRegistry(Ref ref) =>
    BackendRegistry(const [AbsDescriptor()]);

@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) => AccountRepository(
  ref.watch(vaaniDatabaseProvider),
  ref.watch(backendRegistryProvider),
);

/// Who is signed in where, without credentials; null when signed out.
@Riverpod(keepAlive: true)
Stream<Account?> activeAccount(Ref ref) =>
    ref.watch(accountRepositoryProvider).watchActive();

/// Every account on this device, without credentials.
@Riverpod(keepAlive: true)
Stream<List<Account>> allAccounts(Ref ref) =>
    ref.watch(accountRepositoryProvider).watchAll();

/// The library the active account browses; null until one is chosen.
@Riverpod(keepAlive: true)
class ActiveLibrary extends _$ActiveLibrary {
  @override
  LibraryId? build() =>
      ref.watch(activeAccountProvider.select((a) => a.value?.activeLibraryId));

  Future<void> choose(LibraryId? library) async {
    final account = ref.read(activeAccountProvider).value;
    if (account == null) return;
    await ref
        .read(accountRepositoryProvider)
        .setActiveLibrary(account.id, library);
  }
}

/// What the UI does to accounts beyond signing in.
@Riverpod(keepAlive: true)
class AccountActions extends _$AccountActions {
  @override
  void build() {}

  Future<void> switchTo(AccountId id) =>
      ref.read(accountRepositoryProvider).setActive(id);

  /// Ends the session on the server where possible, forgets the account and
  /// deletes its downloads. Offline, the account is still forgotten.
  /// A server that takes longer than [serverTimeout] to answer is not
  /// waited for.
  Future<void> signOut(
    AccountId id, {
    Duration serverTimeout = const Duration(seconds: 10),
  }) async {
    final accounts = ref.read(accountRepositoryProvider);
    final isActive = ref.read(activeAccountProvider).value?.id == id;
    final open = switch (ref.read(backendProvider)) {
      AsyncData(:final value) when isActive => value,
      _ => null,
    };
    // Otherwise a backend is opened only to end the session.
    final opened = open == null
        ? await _tryOpen(accounts, id, serverTimeout)
        : null;
    final backend = open ?? opened;
    // Only the active account downloads; it must stop before its files go.
    final running = isActive
        ? ref.read(downloadRepositoryProvider).value
        : null;
    await DownloadRepository.forgetAccount(
      ref.read(vaaniDatabaseProvider),
      ref.read(fileFetcherProvider),
      ref.read(downloadsDirectoryProvider),
      id,
      running: running,
    );
    try {
      await accounts.remove(id, backend: backend);
    } finally {
      await opened?.close();
    }
    if (isActive) {
      final rest = await accounts.watchAll().first;
      if (rest.firstOrNull case final next?) await accounts.setActive(next.id);
    }
  }

  Future<MediaBackend?> _tryOpen(
    AccountRepository accounts,
    AccountId id,
    Duration timeout,
  ) async {
    final opening = accounts.open(id);
    try {
      return await opening.timeout(timeout);
    } on Exception catch (e) {
      _logger.info('Signing out without reaching the server', e);
      // A backend that opens after all is closed again.
      unawaited(opening.then((b) => b.close(), onError: (Object _) {}));
      return null;
    }
  }
}

/// The backend of the active account. Rebuilt only when the account, its
/// kind or its server URL change: renewed tokens are stored without a
/// rebuild, so requests in flight survive a refresh; the same goes for the
/// active library. Throws
/// [NoActiveAccountException] when signed out and [SignInRequiredException]
/// when the account has no credentials.
@Riverpod(keepAlive: true, retry: retryBackend)
Future<MediaBackend> backend(Ref ref) async {
  final identity = await ref.watch(
    activeAccountProvider.selectAsync((account) => account?.identity),
  );
  if (identity == null) throw const NoActiveAccountException();
  final backend = await ref.read(accountRepositoryProvider).open(identity.id);
  if (!ref.mounted) {
    unawaited(backend.close());
    return backend;
  }
  ref.onDispose(backend.close);
  return backend;
}

/// Retries opening only while the server may come back; being signed out or
/// refused won't change by trying again.
Duration? retryBackend(int retryCount, Object error) => switch (error) {
  NetworkException() || ServerException() when retryCount < 10 => Duration(
    milliseconds: 200 * (1 << retryCount.clamp(0, 5)),
  ),
  _ => null,
};

/// For providers whose screen offers Try again: the default retry would
/// show loading instead of the error while it backs off.
Duration? noRetry(int retryCount, Object error) => null;

/// Where downloaded files go. Overridden at startup.
@Riverpod(keepAlive: true)
Directory downloadsDirectory(Ref ref) =>
    throw UnimplementedError('override downloadsDirectoryProvider at startup');

@Riverpod(keepAlive: true)
FileFetcher fileFetcher(Ref ref) => BackgroundFileFetcher(
  requiresWiFi: () =>
      ref.read(appSettingsProvider).downloadSettings.requiresWiFi,
);

// Repositories below belong to the active account and are rebuilt only when
// it changes. They don't watch the backend: their cached data stays readable
// while it can't be opened, and a reconnect doesn't rebuild them.

Future<AccountId> _activeAccountId(Ref ref) async {
  final id = await ref.watch(activeAccountProvider.selectAsync((a) => a?.id));
  return id ?? (throw const NoActiveAccountException());
}

/// The backend, as long as [account] is still the active one.
BackendSource _backendOf(Ref ref, AccountId account) => () async {
  if (!ref.mounted) throw const NoActiveAccountException();
  final backend = await ref.read(backendProvider.future);
  if (!ref.mounted || ref.read(activeAccountProvider).value?.id != account) {
    throw const NoActiveAccountException();
  }
  return backend;
};

@Riverpod(keepAlive: true)
Future<LibraryRepository> libraryRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return LibraryRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
    _backendOf(ref, account),
  );
}

@Riverpod(keepAlive: true)
Future<ItemRepository> itemRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return ItemRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
    _backendOf(ref, account),
  );
}

/// For requests the app makes itself, outside a backend, such as covers.
@Riverpod(keepAlive: true)
http.Client httpClient(Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
}

@Riverpod(keepAlive: true)
Future<CoverRepository> coverRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return CoverRepository(
    FileCoverCache(() => imageCacheManager),
    _backendOf(ref, account),
    await ref.watch(itemRepositoryProvider.future),
    ref.watch(httpClientProvider),
  );
}

@Riverpod(keepAlive: true)
Future<HomeRepository> homeRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return HomeRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
    _backendOf(ref, account),
  );
}

@Riverpod(keepAlive: true)
Future<SearchRepository> searchRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return SearchRepository(_backendOf(ref, account));
}

@Riverpod(keepAlive: true)
Future<StatsRepository> statsRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return StatsRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
    _backendOf(ref, account),
  );
}

@Riverpod(keepAlive: true)
Future<RecentSearchesRepository> recentSearchesRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return RecentSearchesRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
  );
}

@Riverpod(keepAlive: true)
Future<PeopleRepository> peopleRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return PeopleRepository(
    SnapshotStore(ref.watch(vaaniDatabaseProvider), account),
    _backendOf(ref, account),
  );
}

@Riverpod(keepAlive: true)
Future<ProgressRepository> progressRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return ProgressRepository(
    ref.watch(vaaniDatabaseProvider),
    account,
    _backendOf(ref, account),
  );
}

@Riverpod(keepAlive: true)
Future<DownloadRepository> downloadRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  final downloads = DownloadRepository(
    ref.watch(vaaniDatabaseProvider),
    account,
    _backendOf(ref, account),
    ref.watch(fileFetcherProvider),
    ref.watch(downloadsDirectoryProvider),
    resumePausedOnStart: () =>
        ref.read(appSettingsProvider).downloadSettings.resumePausedOnStart,
    retryFailedOnStart: () =>
        ref.read(appSettingsProvider).downloadSettings.retryFailedAutomatically,
    freeBytes: freeBytes,
  );
  ref.onDispose(downloads.dispose);
  return downloads;
}

@Riverpod(keepAlive: true)
Future<PlaybackRepository> playbackRepository(Ref ref) async {
  final account = await _activeAccountId(ref);
  return PlaybackRepository(
    ref.watch(vaaniDatabaseProvider),
    account,
    _backendOf(ref, account),
    await ref.watch(progressRepositoryProvider.future),
    await ref.watch(downloadRepositoryProvider.future),
    isOffline: () => ref.mounted && ref.read(backendProvider).hasError,
  );
}

/// While a backend is open: sends what was kept for later, resumes
/// downloads and applies what the server pushes. Listen to it from the app
/// root.
@Riverpod(keepAlive: true)
void backgroundSync(Ref ref) {
  StreamSubscription<BackendEvent>? events;
  ref.onDispose(() => events?.cancel());
  ref.listen(backendProvider, (_, next) async {
    await events?.cancel();
    events = null;
    if (next case AsyncData(value: final backend)) {
      try {
        final progress = await ref.read(progressRepositoryProvider.future);
        final playback = await ref.read(playbackRepositoryProvider.future);
        final downloads = await ref.read(downloadRepositoryProvider.future);
        final items = await ref.read(itemRepositoryProvider.future);
        final covers = await ref.read(coverRepositoryProvider.future);
        final libraries = await ref.read(libraryRepositoryProvider.future);
        if (!ref.mounted || ref.read(backendProvider).value != backend) return;
        _logger.info('Background sync started');
        playback.uploadInBackground();
        progress.syncInBackground();
        unawaited(downloads.resume());
        events = backend.events?.events.listen(
          (event) =>
              switch (event) {
                ProgressChanged(progress: final p) => progress.applyRemote(p),
                ItemChanged(:final itemId) => Future.wait([
                  items.changed(itemId),
                  covers.changed(itemId).then((_) {
                    if (ref.mounted) ref.invalidate(coverImageProvider(itemId));
                  }),
                ]),
                ItemRemoved(:final itemId) => items.removed(itemId),
                LibrariesChanged() => libraries.refreshAll(),
                UserChanged() => Future<void>.value(),
              }.catchError((Object e, StackTrace st) {
                _logger.info('Could not apply ${event.runtimeType}', e, st);
              }),
          onError: (Object e, StackTrace st) =>
              _logger.info('Server events failed', e, st),
        );
      } on Object catch (e, st) {
        _logger.warning('Background sync could not start', e, st);
      }
    }
  }, fireImmediately: true);
}
