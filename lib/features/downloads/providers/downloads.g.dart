// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'downloads.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every download of the active account, oldest first.

@ProviderFor(downloads)
final downloadsProvider = DownloadsProvider._();

/// Every download of the active account, oldest first.

final class DownloadsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Download>>,
          List<Download>,
          Stream<List<Download>>
        >
    with $FutureModifier<List<Download>>, $StreamProvider<List<Download>> {
  /// Every download of the active account, oldest first.
  DownloadsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'downloadsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadsHash();

  @$internal
  @override
  $StreamProviderElement<List<Download>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Download>> create(Ref ref) {
    return downloads(ref);
  }
}

String _$downloadsHash() => r'a99730bdbd8c5ed90cb7d0a2201ee5e2d751f988';

/// The download of [id], if it was ever started and not removed.

@ProviderFor(itemDownload)
final itemDownloadProvider = ItemDownloadFamily._();

/// The download of [id], if it was ever started and not removed.

final class ItemDownloadProvider
    extends
        $FunctionalProvider<AsyncValue<Download?>, Download?, Stream<Download?>>
    with $FutureModifier<Download?>, $StreamProvider<Download?> {
  /// The download of [id], if it was ever started and not removed.
  ItemDownloadProvider._({
    required ItemDownloadFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: null,
         name: r'itemDownloadProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemDownloadHash();

  @override
  String toString() {
    return r'itemDownloadProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Download?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Download?> create(Ref ref) {
    final argument = this.argument as ItemId;
    return itemDownload(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemDownloadProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemDownloadHash() => r'ea8868ce0903aa779a28d69e1801992eb21df187';

/// The download of [id], if it was ever started and not removed.

final class ItemDownloadFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Download?>, ItemId> {
  ItemDownloadFamily._()
    : super(
        retry: null,
        name: r'itemDownloadProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The download of [id], if it was ever started and not removed.

  ItemDownloadProvider call(ItemId id) =>
      ItemDownloadProvider._(argument: id, from: this);

  @override
  String toString() => r'itemDownloadProvider';
}

/// How far the download of [id] got, 0..1, also within the file being
/// fetched now. 0 when there is none.

@ProviderFor(itemDownloadFraction)
final itemDownloadFractionProvider = ItemDownloadFractionFamily._();

/// How far the download of [id] got, 0..1, also within the file being
/// fetched now. 0 when there is none.

final class ItemDownloadFractionProvider
    extends $FunctionalProvider<AsyncValue<double>, double, Stream<double>>
    with $FutureModifier<double>, $StreamProvider<double> {
  /// How far the download of [id] got, 0..1, also within the file being
  /// fetched now. 0 when there is none.
  ItemDownloadFractionProvider._({
    required ItemDownloadFractionFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: null,
         name: r'itemDownloadFractionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemDownloadFractionHash();

  @override
  String toString() {
    return r'itemDownloadFractionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<double> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double> create(Ref ref) {
    final argument = this.argument as ItemId;
    return itemDownloadFraction(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemDownloadFractionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemDownloadFractionHash() =>
    r'45f91d630271caef65012e515ffc13bb6cdab226';

/// How far the download of [id] got, 0..1, also within the file being
/// fetched now. 0 when there is none.

final class ItemDownloadFractionFamily extends $Family
    with $FunctionalFamilyOverride<Stream<double>, ItemId> {
  ItemDownloadFractionFamily._()
    : super(
        retry: null,
        name: r'itemDownloadFractionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// How far the download of [id] got, 0..1, also within the file being
  /// fetched now. 0 when there is none.

  ItemDownloadFractionProvider call(ItemId id) =>
      ItemDownloadFractionProvider._(argument: id, from: this);

  @override
  String toString() => r'itemDownloadFractionProvider';
}

/// Bytes a second coming in for [id]; null while none are.

@ProviderFor(itemDownloadSpeed)
final itemDownloadSpeedProvider = ItemDownloadSpeedFamily._();

/// Bytes a second coming in for [id]; null while none are.

final class ItemDownloadSpeedProvider
    extends $FunctionalProvider<AsyncValue<double?>, double?, Stream<double?>>
    with $FutureModifier<double?>, $StreamProvider<double?> {
  /// Bytes a second coming in for [id]; null while none are.
  ItemDownloadSpeedProvider._({
    required ItemDownloadSpeedFamily super.from,
    required ItemId super.argument,
  }) : super(
         retry: null,
         name: r'itemDownloadSpeedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemDownloadSpeedHash();

  @override
  String toString() {
    return r'itemDownloadSpeedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<double?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double?> create(Ref ref) {
    final argument = this.argument as ItemId;
    return itemDownloadSpeed(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemDownloadSpeedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemDownloadSpeedHash() => r'67addc1e5dbf646af0c1c3edb62c5f6ba32d12ef';

/// Bytes a second coming in for [id]; null while none are.

final class ItemDownloadSpeedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<double?>, ItemId> {
  ItemDownloadSpeedFamily._()
    : super(
        retry: null,
        name: r'itemDownloadSpeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Bytes a second coming in for [id]; null while none are.

  ItemDownloadSpeedProvider call(ItemId id) =>
      ItemDownloadSpeedProvider._(argument: id, from: this);

  @override
  String toString() => r'itemDownloadSpeedProvider';
}
