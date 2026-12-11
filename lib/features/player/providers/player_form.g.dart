// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_form.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The current height of the player, written by the miniplayer as it moves.

@ProviderFor(PlayerHeight)
final playerHeightProvider = PlayerHeightProvider._();

/// The current height of the player, written by the miniplayer as it moves.
final class PlayerHeightProvider
    extends $NotifierProvider<PlayerHeight, double> {
  /// The current height of the player, written by the miniplayer as it moves.
  PlayerHeightProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playerHeightProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playerHeightHash();

  @$internal
  @override
  PlayerHeight create() => PlayerHeight();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$playerHeightHash() => r'84e497ddecc79340ad33b3e5c3ba4963d83f36a1';

/// The current height of the player, written by the miniplayer as it moves.

abstract class _$PlayerHeight extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(isPlayerActive)
final isPlayerActiveProvider = IsPlayerActiveProvider._();

final class IsPlayerActiveProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsPlayerActiveProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isPlayerActiveProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isPlayerActiveHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isPlayerActive(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isPlayerActiveHash() => r'eafd9915f9095ae1ac793cf0c8bd159e6c64d4be';
