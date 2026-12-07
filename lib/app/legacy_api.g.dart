// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legacy_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The shelfsdk client of the active account, for features that still call
/// shelfsdk. It is the open backend's own client, so tokens are renewed in
/// one place. While the backend opens or can't be reached, a client without
/// a token stands in; its requests fail as any offline request does.

@ProviderFor(legacyApi)
final legacyApiProvider = LegacyApiProvider._();

/// The shelfsdk client of the active account, for features that still call
/// shelfsdk. It is the open backend's own client, so tokens are renewed in
/// one place. While the backend opens or can't be reached, a client without
/// a token stands in; its requests fail as any offline request does.

final class LegacyApiProvider
    extends
        $FunctionalProvider<
          AudiobookshelfApi,
          AudiobookshelfApi,
          AudiobookshelfApi
        >
    with $Provider<AudiobookshelfApi> {
  /// The shelfsdk client of the active account, for features that still call
  /// shelfsdk. It is the open backend's own client, so tokens are renewed in
  /// one place. While the backend opens or can't be reached, a client without
  /// a token stands in; its requests fail as any offline request does.
  LegacyApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'legacyApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$legacyApiHash();

  @$internal
  @override
  $ProviderElement<AudiobookshelfApi> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AudiobookshelfApi create(Ref ref) {
    return legacyApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudiobookshelfApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudiobookshelfApi>(value),
    );
  }
}

String _$legacyApiHash() => r'c278e22852149ed175c71831984b854911aa0da9';
