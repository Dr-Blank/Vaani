// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reconnect.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Fires when the app comes back to the foreground or a network comes up:
/// moments when a server that could not be reached may answer again.

@ProviderFor(reconnectChances)
final reconnectChancesProvider = ReconnectChancesProvider._();

/// Fires when the app comes back to the foreground or a network comes up:
/// moments when a server that could not be reached may answer again.

final class ReconnectChancesProvider
    extends
        $FunctionalProvider<
          Raw<Stream<void>>,
          Raw<Stream<void>>,
          Raw<Stream<void>>
        >
    with $Provider<Raw<Stream<void>>> {
  /// Fires when the app comes back to the foreground or a network comes up:
  /// moments when a server that could not be reached may answer again.
  ReconnectChancesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reconnectChancesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reconnectChancesHash();

  @$internal
  @override
  $ProviderElement<Raw<Stream<void>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Raw<Stream<void>> create(Ref ref) {
    return reconnectChances(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<Stream<void>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<Stream<void>>>(value),
    );
  }
}

String _$reconnectChancesHash() => r'bef4f04c002b39e5883c7f58ad186c1cf6ec7fcf';

/// Opens the backend again on each [reconnectChances] once it has given up
/// on an unreachable server; an open backend, or one still retrying, is
/// left alone. Listen to it from the app root.

@ProviderFor(backendReconnect)
final backendReconnectProvider = BackendReconnectProvider._();

/// Opens the backend again on each [reconnectChances] once it has given up
/// on an unreachable server; an open backend, or one still retrying, is
/// left alone. Listen to it from the app root.

final class BackendReconnectProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Opens the backend again on each [reconnectChances] once it has given up
  /// on an unreachable server; an open backend, or one still retrying, is
  /// left alone. Listen to it from the app root.
  BackendReconnectProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backendReconnectProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backendReconnectHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return backendReconnect(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$backendReconnectHash() => r'a1316bf8179c4a59ba6de2ae63582ac36e7833c0';
