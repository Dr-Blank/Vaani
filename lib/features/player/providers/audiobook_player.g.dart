// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiobook_player.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The one player of the app. Simple because it doesn't rebuild when the
/// player state changes; it needs no account, so it never rebuilds.

@ProviderFor(SimpleAudiobookPlayer)
final simpleAudiobookPlayerProvider = SimpleAudiobookPlayerProvider._();

/// The one player of the app. Simple because it doesn't rebuild when the
/// player state changes; it needs no account, so it never rebuilds.
final class SimpleAudiobookPlayerProvider
    extends $NotifierProvider<SimpleAudiobookPlayer, core.AudiobookPlayer> {
  /// The one player of the app. Simple because it doesn't rebuild when the
  /// player state changes; it needs no account, so it never rebuilds.
  SimpleAudiobookPlayerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'simpleAudiobookPlayerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$simpleAudiobookPlayerHash();

  @$internal
  @override
  SimpleAudiobookPlayer create() => SimpleAudiobookPlayer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(core.AudiobookPlayer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<core.AudiobookPlayer>(value),
    );
  }
}

String _$simpleAudiobookPlayerHash() =>
    r'd47d2b5ba409ee531aa3da7decfeca2865615a09';

/// The one player of the app. Simple because it doesn't rebuild when the
/// player state changes; it needs no account, so it never rebuilds.

abstract class _$SimpleAudiobookPlayer extends $Notifier<core.AudiobookPlayer> {
  core.AudiobookPlayer build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<core.AudiobookPlayer, core.AudiobookPlayer>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<core.AudiobookPlayer, core.AudiobookPlayer>,
              core.AudiobookPlayer,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The player, notifying when its state or loaded item changes.

@ProviderFor(AudiobookPlayer)
final audiobookPlayerProvider = AudiobookPlayerProvider._();

/// The player, notifying when its state or loaded item changes.
final class AudiobookPlayerProvider
    extends $NotifierProvider<AudiobookPlayer, core.AudiobookPlayer> {
  /// The player, notifying when its state or loaded item changes.
  AudiobookPlayerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audiobookPlayerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audiobookPlayerHash();

  @$internal
  @override
  AudiobookPlayer create() => AudiobookPlayer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(core.AudiobookPlayer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<core.AudiobookPlayer>(value),
    );
  }
}

String _$audiobookPlayerHash() => r'e89d854f1abaf0cb6d691c673de70c3c6aecc6f3';

/// The player, notifying when its state or loaded item changes.

abstract class _$AudiobookPlayer extends $Notifier<core.AudiobookPlayer> {
  core.AudiobookPlayer build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<core.AudiobookPlayer, core.AudiobookPlayer>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<core.AudiobookPlayer, core.AudiobookPlayer>,
              core.AudiobookPlayer,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
