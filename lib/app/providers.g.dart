// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Opened at startup (`openVaaniDatabase`) and passed in as an override.

@ProviderFor(vaaniDatabase)
final vaaniDatabaseProvider = VaaniDatabaseProvider._();

/// Opened at startup (`openVaaniDatabase`) and passed in as an override.

final class VaaniDatabaseProvider
    extends $FunctionalProvider<VaaniDatabase, VaaniDatabase, VaaniDatabase>
    with $Provider<VaaniDatabase> {
  /// Opened at startup (`openVaaniDatabase`) and passed in as an override.
  VaaniDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vaaniDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vaaniDatabaseHash();

  @$internal
  @override
  $ProviderElement<VaaniDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VaaniDatabase create(Ref ref) {
    return vaaniDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VaaniDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VaaniDatabase>(value),
    );
  }
}

String _$vaaniDatabaseHash() => r'4361481070f92025d086c6e59b365b614790bd9d';

@ProviderFor(settingsRepository)
final settingsRepositoryProvider = SettingsRepositoryProvider._();

final class SettingsRepositoryProvider
    extends
        $FunctionalProvider<
          SettingsRepository,
          SettingsRepository,
          SettingsRepository
        >
    with $Provider<SettingsRepository> {
  SettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsRepository create(Ref ref) {
    return settingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsRepository>(value),
    );
  }
}

String _$settingsRepositoryHash() =>
    r'e37efc3edff988cea149398852bff178869a1451';

@ProviderFor(backupRepository)
final backupRepositoryProvider = BackupRepositoryProvider._();

final class BackupRepositoryProvider
    extends
        $FunctionalProvider<
          BackupRepository,
          BackupRepository,
          BackupRepository
        >
    with $Provider<BackupRepository> {
  BackupRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backupRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backupRepositoryHash();

  @$internal
  @override
  $ProviderElement<BackupRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BackupRepository create(Ref ref) {
    return backupRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackupRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackupRepository>(value),
    );
  }
}

String _$backupRepositoryHash() => r'ce7937ac6a5b57e6d9f5aee0a2033ff6a2e82b23';

@ProviderFor(backendRegistry)
final backendRegistryProvider = BackendRegistryProvider._();

final class BackendRegistryProvider
    extends
        $FunctionalProvider<BackendRegistry, BackendRegistry, BackendRegistry>
    with $Provider<BackendRegistry> {
  BackendRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendRegistryHash();

  @$internal
  @override
  $ProviderElement<BackendRegistry> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BackendRegistry create(Ref ref) {
    return backendRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackendRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackendRegistry>(value),
    );
  }
}

String _$backendRegistryHash() => r'4705f0c4d926f486e66d287ce265b7a568a9058b';

@ProviderFor(accountRepository)
final accountRepositoryProvider = AccountRepositoryProvider._();

final class AccountRepositoryProvider
    extends
        $FunctionalProvider<
          AccountRepository,
          AccountRepository,
          AccountRepository
        >
    with $Provider<AccountRepository> {
  AccountRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountRepository create(Ref ref) {
    return accountRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountRepository>(value),
    );
  }
}

String _$accountRepositoryHash() => r'2a871b93a1c5a3497bbcd8c8a84255d92a8ae5ce';

/// Who is signed in where, without credentials; null when signed out.

@ProviderFor(activeAccount)
final activeAccountProvider = ActiveAccountProvider._();

/// Who is signed in where, without credentials; null when signed out.

final class ActiveAccountProvider
    extends
        $FunctionalProvider<AsyncValue<Account?>, Account?, Stream<Account?>>
    with $FutureModifier<Account?>, $StreamProvider<Account?> {
  /// Who is signed in where, without credentials; null when signed out.
  ActiveAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeAccountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeAccountHash();

  @$internal
  @override
  $StreamProviderElement<Account?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Account?> create(Ref ref) {
    return activeAccount(ref);
  }
}

String _$activeAccountHash() => r'7d17a1c2ab3712004d46146b0cbbe0d6b248e9c3';

/// Every account on this device, without credentials.

@ProviderFor(allAccounts)
final allAccountsProvider = AllAccountsProvider._();

/// Every account on this device, without credentials.

final class AllAccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Account>>,
          List<Account>,
          Stream<List<Account>>
        >
    with $FutureModifier<List<Account>>, $StreamProvider<List<Account>> {
  /// Every account on this device, without credentials.
  AllAccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allAccountsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allAccountsHash();

  @$internal
  @override
  $StreamProviderElement<List<Account>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Account>> create(Ref ref) {
    return allAccounts(ref);
  }
}

String _$allAccountsHash() => r'214434d59c7d02dccd90413f56e98a022f9328a4';

/// The library the active account browses; null until one is chosen.

@ProviderFor(ActiveLibrary)
final activeLibraryProvider = ActiveLibraryProvider._();

/// The library the active account browses; null until one is chosen.
final class ActiveLibraryProvider
    extends $NotifierProvider<ActiveLibrary, LibraryId?> {
  /// The library the active account browses; null until one is chosen.
  ActiveLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeLibraryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeLibraryHash();

  @$internal
  @override
  ActiveLibrary create() => ActiveLibrary();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibraryId? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LibraryId?>(value),
    );
  }
}

String _$activeLibraryHash() => r'1920182c2e413349ae9c72f5c13c986adc1b514d';

/// The library the active account browses; null until one is chosen.

abstract class _$ActiveLibrary extends $Notifier<LibraryId?> {
  LibraryId? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LibraryId?, LibraryId?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LibraryId?, LibraryId?>,
              LibraryId?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// What the UI does to accounts beyond signing in.

@ProviderFor(AccountActions)
final accountActionsProvider = AccountActionsProvider._();

/// What the UI does to accounts beyond signing in.
final class AccountActionsProvider
    extends $NotifierProvider<AccountActions, void> {
  /// What the UI does to accounts beyond signing in.
  AccountActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountActionsHash();

  @$internal
  @override
  AccountActions create() => AccountActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$accountActionsHash() => r'f8ba7235d1e52a9af9bc5e7976b90abaceaaae40';

/// What the UI does to accounts beyond signing in.

abstract class _$AccountActions extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The backend of the active account. Rebuilt only when the account, its
/// kind or its server URL change: renewed tokens are stored without a
/// rebuild, so requests in flight survive a refresh; the same goes for the
/// active library. Throws
/// [NoActiveAccountException] when signed out and [SignInRequiredException]
/// when the account has no credentials.

@ProviderFor(backend)
final backendProvider = BackendProvider._();

/// The backend of the active account. Rebuilt only when the account, its
/// kind or its server URL change: renewed tokens are stored without a
/// rebuild, so requests in flight survive a refresh; the same goes for the
/// active library. Throws
/// [NoActiveAccountException] when signed out and [SignInRequiredException]
/// when the account has no credentials.

final class BackendProvider
    extends
        $FunctionalProvider<
          AsyncValue<MediaBackend>,
          MediaBackend,
          FutureOr<MediaBackend>
        >
    with $FutureModifier<MediaBackend>, $FutureProvider<MediaBackend> {
  /// The backend of the active account. Rebuilt only when the account, its
  /// kind or its server URL change: renewed tokens are stored without a
  /// rebuild, so requests in flight survive a refresh; the same goes for the
  /// active library. Throws
  /// [NoActiveAccountException] when signed out and [SignInRequiredException]
  /// when the account has no credentials.
  BackendProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryBackend,
        name: r'backendProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendHash();

  @$internal
  @override
  $FutureProviderElement<MediaBackend> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MediaBackend> create(Ref ref) {
    return backend(ref);
  }
}

String _$backendHash() => r'7af5255ef727288771b8eea397dc9194b3a43434';

/// Where downloaded files go. Overridden at startup.

@ProviderFor(downloadsDirectory)
final downloadsDirectoryProvider = DownloadsDirectoryProvider._();

/// Where downloaded files go. Overridden at startup.

final class DownloadsDirectoryProvider
    extends $FunctionalProvider<Directory, Directory, Directory>
    with $Provider<Directory> {
  /// Where downloaded files go. Overridden at startup.
  DownloadsDirectoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadsDirectoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadsDirectoryHash();

  @$internal
  @override
  $ProviderElement<Directory> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Directory create(Ref ref) {
    return downloadsDirectory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Directory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Directory>(value),
    );
  }
}

String _$downloadsDirectoryHash() =>
    r'9ba41dc42d6fe12cb1e697d4b279321d1052f152';

@ProviderFor(fileFetcher)
final fileFetcherProvider = FileFetcherProvider._();

final class FileFetcherProvider
    extends $FunctionalProvider<FileFetcher, FileFetcher, FileFetcher>
    with $Provider<FileFetcher> {
  FileFetcherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fileFetcherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fileFetcherHash();

  @$internal
  @override
  $ProviderElement<FileFetcher> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FileFetcher create(Ref ref) {
    return fileFetcher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FileFetcher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FileFetcher>(value),
    );
  }
}

String _$fileFetcherHash() => r'ce2f06b80dd017a1ad519ac60d4e64fae990c356';

@ProviderFor(libraryRepository)
final libraryRepositoryProvider = LibraryRepositoryProvider._();

final class LibraryRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<LibraryRepository>,
          LibraryRepository,
          FutureOr<LibraryRepository>
        >
    with
        $FutureModifier<LibraryRepository>,
        $FutureProvider<LibraryRepository> {
  LibraryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<LibraryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LibraryRepository> create(Ref ref) {
    return libraryRepository(ref);
  }
}

String _$libraryRepositoryHash() => r'9727e7b29bacbfd4fa9662cfe5b3a7283c3da626';

@ProviderFor(itemRepository)
final itemRepositoryProvider = ItemRepositoryProvider._();

final class ItemRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ItemRepository>,
          ItemRepository,
          FutureOr<ItemRepository>
        >
    with $FutureModifier<ItemRepository>, $FutureProvider<ItemRepository> {
  ItemRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<ItemRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ItemRepository> create(Ref ref) {
    return itemRepository(ref);
  }
}

String _$itemRepositoryHash() => r'778fd71059f8ef6b177293af4ac2509b73e42387';

/// For requests the app makes itself, outside a backend, such as covers.

@ProviderFor(httpClient)
final httpClientProvider = HttpClientProvider._();

/// For requests the app makes itself, outside a backend, such as covers.

final class HttpClientProvider
    extends $FunctionalProvider<http.Client, http.Client, http.Client>
    with $Provider<http.Client> {
  /// For requests the app makes itself, outside a backend, such as covers.
  HttpClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpClientHash();

  @$internal
  @override
  $ProviderElement<http.Client> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  http.Client create(Ref ref) {
    return httpClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(http.Client value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<http.Client>(value),
    );
  }
}

String _$httpClientHash() => r'7ec49beae0f15115de79f9aa98dbd250130e26d8';

@ProviderFor(coverRepository)
final coverRepositoryProvider = CoverRepositoryProvider._();

final class CoverRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<CoverRepository>,
          CoverRepository,
          FutureOr<CoverRepository>
        >
    with $FutureModifier<CoverRepository>, $FutureProvider<CoverRepository> {
  CoverRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coverRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coverRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<CoverRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CoverRepository> create(Ref ref) {
    return coverRepository(ref);
  }
}

String _$coverRepositoryHash() => r'5126229af1fd5c6b10c66bf6920f9ae3f3ad36d3';

@ProviderFor(homeRepository)
final homeRepositoryProvider = HomeRepositoryProvider._();

final class HomeRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<HomeRepository>,
          HomeRepository,
          FutureOr<HomeRepository>
        >
    with $FutureModifier<HomeRepository>, $FutureProvider<HomeRepository> {
  HomeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<HomeRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HomeRepository> create(Ref ref) {
    return homeRepository(ref);
  }
}

String _$homeRepositoryHash() => r'791643bbe033977602257418ba13244a3086353b';

@ProviderFor(searchRepository)
final searchRepositoryProvider = SearchRepositoryProvider._();

final class SearchRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<SearchRepository>,
          SearchRepository,
          FutureOr<SearchRepository>
        >
    with $FutureModifier<SearchRepository>, $FutureProvider<SearchRepository> {
  SearchRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<SearchRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SearchRepository> create(Ref ref) {
    return searchRepository(ref);
  }
}

String _$searchRepositoryHash() => r'e2caa8719d1ac5b8558e2acc05b225801cbbcaa5';

@ProviderFor(statsRepository)
final statsRepositoryProvider = StatsRepositoryProvider._();

final class StatsRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<StatsRepository>,
          StatsRepository,
          FutureOr<StatsRepository>
        >
    with $FutureModifier<StatsRepository>, $FutureProvider<StatsRepository> {
  StatsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statsRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<StatsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<StatsRepository> create(Ref ref) {
    return statsRepository(ref);
  }
}

String _$statsRepositoryHash() => r'b4f3f41133da4b0c76893c9782f97c161bdca395';

@ProviderFor(recentSearchesRepository)
final recentSearchesRepositoryProvider = RecentSearchesRepositoryProvider._();

final class RecentSearchesRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<RecentSearchesRepository>,
          RecentSearchesRepository,
          FutureOr<RecentSearchesRepository>
        >
    with
        $FutureModifier<RecentSearchesRepository>,
        $FutureProvider<RecentSearchesRepository> {
  RecentSearchesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentSearchesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentSearchesRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<RecentSearchesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RecentSearchesRepository> create(Ref ref) {
    return recentSearchesRepository(ref);
  }
}

String _$recentSearchesRepositoryHash() =>
    r'd2e72834dc0fe01717ff34ea1926a037244ff34c';

@ProviderFor(peopleRepository)
final peopleRepositoryProvider = PeopleRepositoryProvider._();

final class PeopleRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<PeopleRepository>,
          PeopleRepository,
          FutureOr<PeopleRepository>
        >
    with $FutureModifier<PeopleRepository>, $FutureProvider<PeopleRepository> {
  PeopleRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'peopleRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$peopleRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<PeopleRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PeopleRepository> create(Ref ref) {
    return peopleRepository(ref);
  }
}

String _$peopleRepositoryHash() => r'39be09e7b7388476d4afc3f39d6bb4079026b110';

@ProviderFor(progressRepository)
final progressRepositoryProvider = ProgressRepositoryProvider._();

final class ProgressRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProgressRepository>,
          ProgressRepository,
          FutureOr<ProgressRepository>
        >
    with
        $FutureModifier<ProgressRepository>,
        $FutureProvider<ProgressRepository> {
  ProgressRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<ProgressRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProgressRepository> create(Ref ref) {
    return progressRepository(ref);
  }
}

String _$progressRepositoryHash() =>
    r'02da8e0a7d4018b572808ef0de7445dc57634ca1';

@ProviderFor(downloadRepository)
final downloadRepositoryProvider = DownloadRepositoryProvider._();

final class DownloadRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<DownloadRepository>,
          DownloadRepository,
          FutureOr<DownloadRepository>
        >
    with
        $FutureModifier<DownloadRepository>,
        $FutureProvider<DownloadRepository> {
  DownloadRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<DownloadRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DownloadRepository> create(Ref ref) {
    return downloadRepository(ref);
  }
}

String _$downloadRepositoryHash() =>
    r'9549db72a2cf4d2585aa85d98e30bd6eb8637e04';

@ProviderFor(playbackRepository)
final playbackRepositoryProvider = PlaybackRepositoryProvider._();

final class PlaybackRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlaybackRepository>,
          PlaybackRepository,
          FutureOr<PlaybackRepository>
        >
    with
        $FutureModifier<PlaybackRepository>,
        $FutureProvider<PlaybackRepository> {
  PlaybackRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playbackRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playbackRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<PlaybackRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PlaybackRepository> create(Ref ref) {
    return playbackRepository(ref);
  }
}

String _$playbackRepositoryHash() =>
    r'640684bc9c2dbeeb64b3dfcad579fe682c252c57';

/// While a backend is open: sends what was kept for later, resumes
/// downloads and applies what the server pushes. Listen to it from the app
/// root.

@ProviderFor(backgroundSync)
final backgroundSyncProvider = BackgroundSyncProvider._();

/// While a backend is open: sends what was kept for later, resumes
/// downloads and applies what the server pushes. Listen to it from the app
/// root.

final class BackgroundSyncProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// While a backend is open: sends what was kept for later, resumes
  /// downloads and applies what the server pushes. Listen to it from the app
  /// root.
  BackgroundSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backgroundSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backgroundSyncHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return backgroundSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$backgroundSyncHash() => r'bd16f11fbccd19cf0066b48238b105a5fe5b7da9';
