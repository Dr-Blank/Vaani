// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authenticated_users_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// provides with a set of authenticated users

@ProviderFor(AuthenticatedUsers)
final authenticatedUsersProvider = AuthenticatedUsersProvider._();

/// provides with a set of authenticated users
final class AuthenticatedUsersProvider
    extends
        $NotifierProvider<AuthenticatedUsers, Set<model.AuthenticatedUser>> {
  /// provides with a set of authenticated users
  AuthenticatedUsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authenticatedUsersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authenticatedUsersHash();

  @$internal
  @override
  AuthenticatedUsers create() => AuthenticatedUsers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<model.AuthenticatedUser> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<model.AuthenticatedUser>>(value),
    );
  }
}

String _$authenticatedUsersHash() =>
    r'21d949152543d9bf1e8f11ca436a95c1d8c088d4';

/// provides with a set of authenticated users

abstract class _$AuthenticatedUsers
    extends $Notifier<Set<model.AuthenticatedUser>> {
  Set<model.AuthenticatedUser> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<Set<model.AuthenticatedUser>, Set<model.AuthenticatedUser>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Set<model.AuthenticatedUser>,
                Set<model.AuthenticatedUser>
              >,
              Set<model.AuthenticatedUser>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
