// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_reporter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlaybackReporter)
final playbackReporterProvider = PlaybackReporterProvider._();

final class PlaybackReporterProvider
    extends $AsyncNotifierProvider<PlaybackReporter, core.PlaybackReporter> {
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

String _$playbackReporterHash() => r'f5436d652e51c37bcc684acdaec94e17a97e68e5';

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
