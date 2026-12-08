// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'libraries_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The active account's libraries: cached ones first, then the server's.

@ProviderFor(Libraries)
final librariesProvider = LibrariesProvider._();

/// The active account's libraries: cached ones first, then the server's.
final class LibrariesProvider
    extends $StreamNotifierProvider<Libraries, List<Library>> {
  /// The active account's libraries: cached ones first, then the server's.
  LibrariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librariesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librariesHash();

  @$internal
  @override
  Libraries create() => Libraries();
}

String _$librariesHash() => r'43ef5ab5a42072456571fec204f4e36e0b27ca10';

/// The active account's libraries: cached ones first, then the server's.

abstract class _$Libraries extends $StreamNotifier<List<Library>> {
  Stream<List<Library>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Library>>, List<Library>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Library>>, List<Library>>,
              AsyncValue<List<Library>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The library the active account browses; null until one is chosen or when
/// the server no longer has it. Taken from the list, which is cached as a
/// whole, so it is found offline.

@ProviderFor(currentLibrary)
final currentLibraryProvider = CurrentLibraryProvider._();

/// The library the active account browses; null until one is chosen or when
/// the server no longer has it. Taken from the list, which is cached as a
/// whole, so it is found offline.

final class CurrentLibraryProvider
    extends
        $FunctionalProvider<AsyncValue<Library?>, Library?, FutureOr<Library?>>
    with $FutureModifier<Library?>, $FutureProvider<Library?> {
  /// The library the active account browses; null until one is chosen or when
  /// the server no longer has it. Taken from the list, which is cached as a
  /// whole, so it is found offline.
  CurrentLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentLibraryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentLibraryHash();

  @$internal
  @override
  $FutureProviderElement<Library?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Library?> create(Ref ref) {
    return currentLibrary(ref);
  }
}

String _$currentLibraryHash() => r'7d2e2b3dc3a09259b7a547f0b99ec225f7c7ac1a';
