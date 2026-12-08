// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The server at [url], or null when no backend this build knows answers
/// there. Throws [TooOldException] for a server too old to sign in to.
/// Not retried by itself: a failure over https moves on to http, and the
/// screen offers to try again.

@ProviderFor(serverProbe)
final serverProbeProvider = ServerProbeFamily._();

/// The server at [url], or null when no backend this build knows answers
/// there. Throws [TooOldException] for a server too old to sign in to.
/// Not retried by itself: a failure over https moves on to http, and the
/// screen offers to try again.

final class ServerProbeProvider
    extends
        $FunctionalProvider<
          AsyncValue<ServerInfo?>,
          ServerInfo?,
          FutureOr<ServerInfo?>
        >
    with $FutureModifier<ServerInfo?>, $FutureProvider<ServerInfo?> {
  /// The server at [url], or null when no backend this build knows answers
  /// there. Throws [TooOldException] for a server too old to sign in to.
  /// Not retried by itself: a failure over https moves on to http, and the
  /// screen offers to try again.
  ServerProbeProvider._({
    required ServerProbeFamily super.from,
    required Uri super.argument,
  }) : super(
         retry: _noRetry,
         name: r'serverProbeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverProbeHash();

  @override
  String toString() {
    return r'serverProbeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ServerInfo?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ServerInfo?> create(Ref ref) {
    final argument = this.argument as Uri;
    return serverProbe(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ServerProbeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverProbeHash() => r'5a115af8749a09722c9f7b9e7ce18bb383ce649f';

/// The server at [url], or null when no backend this build knows answers
/// there. Throws [TooOldException] for a server too old to sign in to.
/// Not retried by itself: a failure over https moves on to http, and the
/// screen offers to try again.

final class ServerProbeFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ServerInfo?>, Uri> {
  ServerProbeFamily._()
    : super(
        retry: _noRetry,
        name: r'serverProbeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The server at [url], or null when no backend this build knows answers
  /// there. Throws [TooOldException] for a server too old to sign in to.
  /// Not retried by itself: a failure over https moves on to http, and the
  /// screen offers to try again.

  ServerProbeProvider call(Uri url) =>
      ServerProbeProvider._(argument: url, from: this);

  @override
  String toString() => r'serverProbeProvider';
}

/// The server at a typed [address]. Without a scheme, https is tried first
/// and plain http only when no server answers over https or the connection
/// is refused. A failed secure connection or a timeout is not retried over
/// http: someone on the network could cause them to force plain http.

@ProviderFor(serverAt)
final serverAtProvider = ServerAtFamily._();

/// The server at a typed [address]. Without a scheme, https is tried first
/// and plain http only when no server answers over https or the connection
/// is refused. A failed secure connection or a timeout is not retried over
/// http: someone on the network could cause them to force plain http.

final class ServerAtProvider
    extends
        $FunctionalProvider<
          AsyncValue<ServerInfo?>,
          ServerInfo?,
          FutureOr<ServerInfo?>
        >
    with $FutureModifier<ServerInfo?>, $FutureProvider<ServerInfo?> {
  /// The server at a typed [address]. Without a scheme, https is tried first
  /// and plain http only when no server answers over https or the connection
  /// is refused. A failed secure connection or a timeout is not retried over
  /// http: someone on the network could cause them to force plain http.
  ServerAtProvider._({
    required ServerAtFamily super.from,
    required String super.argument,
  }) : super(
         retry: _noRetry,
         name: r'serverAtProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverAtHash();

  @override
  String toString() {
    return r'serverAtProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ServerInfo?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ServerInfo?> create(Ref ref) {
    final argument = this.argument as String;
    return serverAt(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ServerAtProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverAtHash() => r'884aa4e00d6baa4ac320dcd81b69334cf664d4cc';

/// The server at a typed [address]. Without a scheme, https is tried first
/// and plain http only when no server answers over https or the connection
/// is refused. A failed secure connection or a timeout is not retried over
/// http: someone on the network could cause them to force plain http.

final class ServerAtFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ServerInfo?>, String> {
  ServerAtFamily._()
    : super(
        retry: _noRetry,
        name: r'serverAtProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The server at a typed [address]. Without a scheme, https is tried first
  /// and plain http only when no server answers over https or the connection
  /// is refused. A failed secure connection or a timeout is not retried over
  /// http: someone on the network could cause them to force plain http.

  ServerAtProvider call(String address) =>
      ServerAtProvider._(argument: address, from: this);

  @override
  String toString() => r'serverAtProvider';
}

/// Browser sign-ins waiting for the redirect back, by state. Kept while the
/// user is in the browser, even though no screen watches them.

@ProviderFor(PendingBrowserSignIns)
final pendingBrowserSignInsProvider = PendingBrowserSignInsProvider._();

/// Browser sign-ins waiting for the redirect back, by state. Kept while the
/// user is in the browser, even though no screen watches them.
final class PendingBrowserSignInsProvider
    extends
        $NotifierProvider<
          PendingBrowserSignIns,
          Map<String, PendingBrowserSignIn>
        > {
  /// Browser sign-ins waiting for the redirect back, by state. Kept while the
  /// user is in the browser, even though no screen watches them.
  PendingBrowserSignInsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingBrowserSignInsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingBrowserSignInsHash();

  @$internal
  @override
  PendingBrowserSignIns create() => PendingBrowserSignIns();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, PendingBrowserSignIn> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, PendingBrowserSignIn>>(
        value,
      ),
    );
  }
}

String _$pendingBrowserSignInsHash() =>
    r'a5dc85a8c9004fd9538208e86af33df135f83f59';

/// Browser sign-ins waiting for the redirect back, by state. Kept while the
/// user is in the browser, even though no screen watches them.

abstract class _$PendingBrowserSignIns
    extends $Notifier<Map<String, PendingBrowserSignIn>> {
  Map<String, PendingBrowserSignIn> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<String, PendingBrowserSignIn>,
              Map<String, PendingBrowserSignIn>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, PendingBrowserSignIn>,
                Map<String, PendingBrowserSignIn>
              >,
              Map<String, PendingBrowserSignIn>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Signs in to a server found with [serverProbe]. The state is the account
/// signed into, the sign-in under way, or why it failed.

@ProviderFor(SignIn)
final signInProvider = SignInProvider._();

/// Signs in to a server found with [serverProbe]. The state is the account
/// signed into, the sign-in under way, or why it failed.
final class SignInProvider
    extends $NotifierProvider<SignIn, AsyncValue<Account?>> {
  /// Signs in to a server found with [serverProbe]. The state is the account
  /// signed into, the sign-in under way, or why it failed.
  SignInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInHash();

  @$internal
  @override
  SignIn create() => SignIn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Account?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Account?>>(value),
    );
  }
}

String _$signInHash() => r'0bf5a063a3c891e0ba064fcd503f9a19fe531ae6';

/// Signs in to a server found with [serverProbe]. The state is the account
/// signed into, the sign-in under way, or why it failed.

abstract class _$SignIn extends $Notifier<AsyncValue<Account?>> {
  AsyncValue<Account?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Account?>, AsyncValue<Account?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Account?>, AsyncValue<Account?>>,
              AsyncValue<Account?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
