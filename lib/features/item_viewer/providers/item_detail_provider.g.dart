// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// An item's details: cached ones first, then the server's.
///
/// Not retried by itself: the backend already retries, and the item page
/// offers Try again.

@ProviderFor(ItemDetails)
final itemDetailsProvider = ItemDetailsFamily._();

/// An item's details: cached ones first, then the server's.
///
/// Not retried by itself: the backend already retries, and the item page
/// offers Try again.
final class ItemDetailsProvider
    extends $StreamNotifierProvider<ItemDetails, ItemDetail> {
  /// An item's details: cached ones first, then the server's.
  ///
  /// Not retried by itself: the backend already retries, and the item page
  /// offers Try again.
  ItemDetailsProvider._({
    required ItemDetailsFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: noRetry,
         name: r'itemDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemDetailsHash();

  @override
  String toString() {
    return r'itemDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ItemDetails create() => ItemDetails();

  @override
  bool operator ==(Object other) {
    return other is ItemDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemDetailsHash() => r'423ccde8292b5f860a0b1932a3379023bd030e15';

/// An item's details: cached ones first, then the server's.
///
/// Not retried by itself: the backend already retries, and the item page
/// offers Try again.

final class ItemDetailsFamily extends $Family
    with
        $ClassFamilyOverride<
          ItemDetails,
          AsyncValue<ItemDetail>,
          ItemDetail,
          Stream<ItemDetail>,
          ItemId
        > {
  ItemDetailsFamily._()
    : super(
        retry: noRetry,
        name: r'itemDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// An item's details: cached ones first, then the server's.
  ///
  /// Not retried by itself: the backend already retries, and the item page
  /// offers Try again.

  ItemDetailsProvider call(ItemId id) =>
      ItemDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'itemDetailsProvider';
}

/// An item's details: cached ones first, then the server's.
///
/// Not retried by itself: the backend already retries, and the item page
/// offers Try again.

abstract class _$ItemDetails extends $StreamNotifier<ItemDetail> {
  late final _$args = ref.$arg as ItemId;
  ItemId get id => _$args;

  Stream<ItemDetail> build(ItemId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ItemDetail>, ItemDetail>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ItemDetail>, ItemDetail>,
              AsyncValue<ItemDetail>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// The listener's progress on an item, as kept on this device.

@ProviderFor(itemProgress)
final itemProgressProvider = ItemProgressFamily._();

/// The listener's progress on an item, as kept on this device.

final class ItemProgressProvider
    extends
        $FunctionalProvider<AsyncValue<Progress?>, Progress?, Stream<Progress?>>
    with $FutureModifier<Progress?>, $StreamProvider<Progress?> {
  /// The listener's progress on an item, as kept on this device.
  ItemProgressProvider._({
    required ItemProgressFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: null,
         name: r'itemProgressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemProgressHash();

  @override
  String toString() {
    return r'itemProgressProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Progress?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Progress?> create(Ref ref) {
    final argument = this.argument as ItemId;
    return itemProgress(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemProgressProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemProgressHash() => r'e2e21977081cdee8754f4e14bef94cff45e6cdbf';

/// The listener's progress on an item, as kept on this device.

final class ItemProgressFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Progress?>, ItemId> {
  ItemProgressFamily._()
    : super(
        retry: null,
        name: r'itemProgressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The listener's progress on an item, as kept on this device.

  ItemProgressProvider call(ItemId id) =>
      ItemProgressProvider._(argument: id, from: this);

  @override
  String toString() => r'itemProgressProvider';
}
