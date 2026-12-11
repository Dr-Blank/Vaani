// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cover_image.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A server photo, such as an author's. Empty bytes when there is none.
/// Not kept alive: the cache keeps the bytes, and a long author list would
/// otherwise hold every photo in memory.

@ProviderFor(photo)
final photoProvider = PhotoFamily._();

/// A server photo, such as an author's. Empty bytes when there is none.
/// Not kept alive: the cache keeps the bytes, and a long author list would
/// otherwise hold every photo in memory.

final class PhotoProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// A server photo, such as an author's. Empty bytes when there is none.
  /// Not kept alive: the cache keeps the bytes, and a long author list would
  /// otherwise hold every photo in memory.
  PhotoProvider._({
    required PhotoFamily super.from,
    required ImageRef super.argument,
  }) : super(
         retry: null,
         name: r'photoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$photoHash();

  @override
  String toString() {
    return r'photoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List> create(Ref ref) {
    final argument = this.argument as ImageRef;
    return photo(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PhotoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$photoHash() => r'50aeb5e67baead0b0b4427935bce723648816f8a';

/// A server photo, such as an author's. Empty bytes when there is none.
/// Not kept alive: the cache keeps the bytes, and a long author list would
/// otherwise hold every photo in memory.

final class PhotoFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List>, ImageRef> {
  PhotoFamily._()
    : super(
        retry: null,
        name: r'photoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A server photo, such as an author's. Empty bytes when there is none.
  /// Not kept alive: the cache keeps the bytes, and a long author list would
  /// otherwise hold every photo in memory.

  PhotoProvider call(ImageRef image) =>
      PhotoProvider._(argument: image, from: this);

  @override
  String toString() => r'photoProvider';
}

/// An item's cover: the cached one, then the server's when it changed.
/// Empty bytes when the item has none.

@ProviderFor(CoverImage)
final coverImageProvider = CoverImageFamily._();

/// An item's cover: the cached one, then the server's when it changed.
/// Empty bytes when the item has none.
final class CoverImageProvider
    extends $StreamNotifierProvider<CoverImage, Uint8List> {
  /// An item's cover: the cached one, then the server's when it changed.
  /// Empty bytes when the item has none.
  CoverImageProvider._({
    required CoverImageFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: null,
         name: r'coverImageProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$coverImageHash();

  @override
  String toString() {
    return r'coverImageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CoverImage create() => CoverImage();

  @override
  bool operator ==(Object other) {
    return other is CoverImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$coverImageHash() => r'7dbc8bdfc23da87d226a28c79dfa9bff346ac78a';

/// An item's cover: the cached one, then the server's when it changed.
/// Empty bytes when the item has none.

final class CoverImageFamily extends $Family
    with
        $ClassFamilyOverride<
          CoverImage,
          AsyncValue<Uint8List>,
          Uint8List,
          Stream<Uint8List>,
          ItemId
        > {
  CoverImageFamily._()
    : super(
        retry: null,
        name: r'coverImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// An item's cover: the cached one, then the server's when it changed.
  /// Empty bytes when the item has none.

  CoverImageProvider call(ItemId id) =>
      CoverImageProvider._(argument: id, from: this);

  @override
  String toString() => r'coverImageProvider';
}

/// An item's cover: the cached one, then the server's when it changed.
/// Empty bytes when the item has none.

abstract class _$CoverImage extends $StreamNotifier<Uint8List> {
  late final _$args = ref.$arg as ItemId;
  ItemId get id => _$args;

  Stream<Uint8List> build(ItemId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Uint8List>, Uint8List>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Uint8List>, Uint8List>,
              AsyncValue<Uint8List>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
