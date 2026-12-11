// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currently_playing_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The item loaded in the player, if any.

@ProviderFor(nowPlaying)
final nowPlayingProvider = NowPlayingProvider._();

/// The item loaded in the player, if any.

final class NowPlayingProvider
    extends $FunctionalProvider<NowPlaying?, NowPlaying?, NowPlaying?>
    with $Provider<NowPlaying?> {
  /// The item loaded in the player, if any.
  NowPlayingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowPlayingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowPlayingHash();

  @$internal
  @override
  $ProviderElement<NowPlaying?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NowPlaying? create(Ref ref) {
    return nowPlaying(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NowPlaying? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NowPlaying?>(value),
    );
  }
}

String _$nowPlayingHash() => r'c87f158fc848f5d2281c2ab0e5968360248a2f37';

/// The chapter being played; changes only when the chapter does.

@ProviderFor(currentPlayingChapter)
final currentPlayingChapterProvider = CurrentPlayingChapterProvider._();

/// The chapter being played; changes only when the chapter does.

final class CurrentPlayingChapterProvider
    extends $FunctionalProvider<Chapter?, Chapter?, Chapter?>
    with $Provider<Chapter?> {
  /// The chapter being played; changes only when the chapter does.
  CurrentPlayingChapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPlayingChapterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPlayingChapterHash();

  @$internal
  @override
  $ProviderElement<Chapter?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Chapter? create(Ref ref) {
    return currentPlayingChapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Chapter? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Chapter?>(value),
    );
  }
}

String _$currentPlayingChapterHash() =>
    r'72fbed8e63d98d55e8ef427415792402e149f707';
