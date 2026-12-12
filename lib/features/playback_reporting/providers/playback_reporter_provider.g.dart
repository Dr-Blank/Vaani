// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_reporter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reports the player to the active account's sessions. Rebuilt only when
/// the account changes; the player is then emptied, as its session belongs
/// to the account left.

@ProviderFor(PlaybackReporter)
final playbackReporterProvider = PlaybackReporterProvider._();

/// Reports the player to the active account's sessions. Rebuilt only when
/// the account changes; the player is then emptied, as its session belongs
/// to the account left.
final class PlaybackReporterProvider
    extends $AsyncNotifierProvider<PlaybackReporter, core.PlaybackReporter> {
  /// Reports the player to the active account's sessions. Rebuilt only when
  /// the account changes; the player is then emptied, as its session belongs
  /// to the account left.
  PlaybackReporterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playbackReporterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playbackReporterHash();

  @$internal
  @override
  PlaybackReporter create() => PlaybackReporter();
}

String _$playbackReporterHash() => r'7f4c9050acfe276e93557b413b46e9252d38437a';

/// Reports the player to the active account's sessions. Rebuilt only when
/// the account changes; the player is then emptied, as its session belongs
/// to the account left.

abstract class _$PlaybackReporter
    extends $AsyncNotifier<core.PlaybackReporter> {
  FutureOr<core.PlaybackReporter> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<core.PlaybackReporter>, core.PlaybackReporter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<core.PlaybackReporter>,
                core.PlaybackReporter
              >,
              AsyncValue<core.PlaybackReporter>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
