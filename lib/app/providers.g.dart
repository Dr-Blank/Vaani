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
