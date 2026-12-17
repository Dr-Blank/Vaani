// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shake_detector.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ShakeDetector)
final shakeDetectorProvider = ShakeDetectorProvider._();

final class ShakeDetectorProvider
    extends $NotifierProvider<ShakeDetector, core.ShakeDetector?> {
  ShakeDetectorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shakeDetectorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shakeDetectorHash();

  @$internal
  @override
  ShakeDetector create() => ShakeDetector();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(core.ShakeDetector? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<core.ShakeDetector?>(value),
    );
  }
}

String _$shakeDetectorHash() => r'c2b8f5b0028d8790fbdfa47397cf5336dc32967e';

abstract class _$ShakeDetector extends $Notifier<core.ShakeDetector?> {
  core.ShakeDetector? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<core.ShakeDetector?, core.ShakeDetector?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<core.ShakeDetector?, core.ShakeDetector?>,
              core.ShakeDetector?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
