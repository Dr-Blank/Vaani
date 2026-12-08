// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_shelves_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Home shelves of the active library: cached ones first, then the
/// server's. When no library is chosen, or the chosen one is not in the
/// library list (any more), the first listed library is chosen, which
/// rebuilds this; with none listed it fails with [NoLibrariesException].
///
/// Not retried by itself: the backend already retries, and home offers
/// Try again.

@ProviderFor(HomeShelves)
final homeShelvesProvider = HomeShelvesProvider._();

/// Home shelves of the active library: cached ones first, then the
/// server's. When no library is chosen, or the chosen one is not in the
/// library list (any more), the first listed library is chosen, which
/// rebuilds this; with none listed it fails with [NoLibrariesException].
///
/// Not retried by itself: the backend already retries, and home offers
/// Try again.
final class HomeShelvesProvider
    extends $StreamNotifierProvider<HomeShelves, List<Shelf>> {
  /// Home shelves of the active library: cached ones first, then the
  /// server's. When no library is chosen, or the chosen one is not in the
  /// library list (any more), the first listed library is chosen, which
  /// rebuilds this; with none listed it fails with [NoLibrariesException].
  ///
  /// Not retried by itself: the backend already retries, and home offers
  /// Try again.
  HomeShelvesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'homeShelvesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeShelvesHash();

  @$internal
  @override
  HomeShelves create() => HomeShelves();
}

String _$homeShelvesHash() => r'ef669786b5691aa7870d3bab63d2818ab514794f';

/// Home shelves of the active library: cached ones first, then the
/// server's. When no library is chosen, or the chosen one is not in the
/// library list (any more), the first listed library is chosen, which
/// rebuilds this; with none listed it fails with [NoLibrariesException].
///
/// Not retried by itself: the backend already retries, and home offers
/// Try again.

abstract class _$HomeShelves extends $StreamNotifier<List<Shelf>> {
  Stream<List<Shelf>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Shelf>>, List<Shelf>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Shelf>>, List<Shelf>>,
              AsyncValue<List<Shelf>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
