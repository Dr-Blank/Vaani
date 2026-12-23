// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_access.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationPermission)
final notificationPermissionProvider = NotificationPermissionProvider._();

final class NotificationPermissionProvider
    extends
        $FunctionalProvider<
          NotificationPermission,
          NotificationPermission,
          NotificationPermission
        >
    with $Provider<NotificationPermission> {
  NotificationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionHash();

  @$internal
  @override
  $ProviderElement<NotificationPermission> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationPermission create(Ref ref) {
    return notificationPermission(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationPermission value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationPermission>(value),
    );
  }
}

String _$notificationPermissionHash() =>
    r'da3695869afbeab143899407652c22b0b3244110';

/// Whether the app may show notifications. Checked again when the app comes
/// back, as it can change in the system's settings.

@ProviderFor(NotificationAccess)
final notificationAccessProvider = NotificationAccessProvider._();

/// Whether the app may show notifications. Checked again when the app comes
/// back, as it can change in the system's settings.
final class NotificationAccessProvider
    extends $AsyncNotifierProvider<NotificationAccess, bool> {
  /// Whether the app may show notifications. Checked again when the app comes
  /// back, as it can change in the system's settings.
  NotificationAccessProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationAccessProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationAccessHash();

  @$internal
  @override
  NotificationAccess create() => NotificationAccess();
}

String _$notificationAccessHash() =>
    r'd00eea08a296f350def26207b0b2b0e756fef2ae';

/// Whether the app may show notifications. Checked again when the app comes
/// back, as it can change in the system's settings.

abstract class _$NotificationAccess extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
