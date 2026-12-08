// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in shelfsdk client of the active account; throws when signed
/// out.

@ProviderFor(authenticatedApi)
final authenticatedApiProvider = AuthenticatedApiProvider._();

/// The signed-in shelfsdk client of the active account; throws when signed
/// out.

final class AuthenticatedApiProvider
    extends
        $FunctionalProvider<
          AudiobookshelfApi,
          AudiobookshelfApi,
          AudiobookshelfApi
        >
    with $Provider<AudiobookshelfApi> {
  /// The signed-in shelfsdk client of the active account; throws when signed
  /// out.
  AuthenticatedApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authenticatedApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authenticatedApiHash();

  @$internal
  @override
  $ProviderElement<AudiobookshelfApi> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AudiobookshelfApi create(Ref ref) {
    return authenticatedApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudiobookshelfApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudiobookshelfApi>(value),
    );
  }
}

String _$authenticatedApiHash() => r'30885eab0891741ac9df23559a3ec61ae188cf20';

/// fetch continue listening audiobooks

@ProviderFor(fetchContinueListening)
final fetchContinueListeningProvider = FetchContinueListeningProvider._();

/// fetch continue listening audiobooks

final class FetchContinueListeningProvider
    extends
        $FunctionalProvider<
          AsyncValue<GetUserSessionsResponse>,
          GetUserSessionsResponse,
          FutureOr<GetUserSessionsResponse>
        >
    with
        $FutureModifier<GetUserSessionsResponse>,
        $FutureProvider<GetUserSessionsResponse> {
  /// fetch continue listening audiobooks
  FetchContinueListeningProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchContinueListeningProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchContinueListeningHash();

  @$internal
  @override
  $FutureProviderElement<GetUserSessionsResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GetUserSessionsResponse> create(Ref ref) {
    return fetchContinueListening(ref);
  }
}

String _$fetchContinueListeningHash() =>
    r'50aeb77369eda38d496b2f56f3df2aea135dab45';

@ProviderFor(me)
final meProvider = MeProvider._();

final class MeProvider
    extends $FunctionalProvider<AsyncValue<User>, User, FutureOr<User>>
    with $FutureModifier<User>, $FutureProvider<User> {
  MeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meHash();

  @$internal
  @override
  $FutureProviderElement<User> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User> create(Ref ref) {
    return me(ref);
  }
}

String _$meHash() => r'b3b6d6d940b465c60d0c29cd6e81ba2fcccab186';
