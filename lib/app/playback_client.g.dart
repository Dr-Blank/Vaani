// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This device as the server sees it when a session starts.

@ProviderFor(playbackClient)
final playbackClientProvider = PlaybackClientProvider._();

/// This device as the server sees it when a session starts.

final class PlaybackClientProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlaybackClient>,
          PlaybackClient,
          FutureOr<PlaybackClient>
        >
    with $FutureModifier<PlaybackClient>, $FutureProvider<PlaybackClient> {
  /// This device as the server sees it when a session starts.
  PlaybackClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playbackClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playbackClientHash();

  @$internal
  @override
  $FutureProviderElement<PlaybackClient> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PlaybackClient> create(Ref ref) {
    return playbackClient(ref);
  }
}

String _$playbackClientHash() => r'92ee9e8670817c4a8f9a563145fdb9df28378dce';
