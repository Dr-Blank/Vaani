// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'browse_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Genres, tags and narrators of the active library: cached first, then the
/// server's. Null with no library chosen.

@ProviderFor(ActiveFilterValues)
final activeFilterValuesProvider = ActiveFilterValuesProvider._();

/// Genres, tags and narrators of the active library: cached first, then the
/// server's. Null with no library chosen.
final class ActiveFilterValuesProvider
    extends $StreamNotifierProvider<ActiveFilterValues, LibraryFilterValues?> {
  /// Genres, tags and narrators of the active library: cached first, then the
  /// server's. Null with no library chosen.
  ActiveFilterValuesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'activeFilterValuesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeFilterValuesHash();

  @$internal
  @override
  ActiveFilterValues create() => ActiveFilterValues();
}

String _$activeFilterValuesHash() =>
    r'105ef9b3cada3683d23fb71fbbd550702018ff96';

/// Genres, tags and narrators of the active library: cached first, then the
/// server's. Null with no library chosen.

abstract class _$ActiveFilterValues
    extends $StreamNotifier<LibraryFilterValues?> {
  Stream<LibraryFilterValues?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<LibraryFilterValues?>, LibraryFilterValues?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<LibraryFilterValues?>,
                LibraryFilterValues?
              >,
              AsyncValue<LibraryFilterValues?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.

@ProviderFor(BrowsedItems)
final browsedItemsProvider = BrowsedItemsFamily._();

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.
final class BrowsedItemsProvider
    extends $StreamNotifierProvider<BrowsedItems, BrowsePages> {
  /// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
  /// page is cached, so pages seen once show offline.
  BrowsedItemsProvider._({
    required BrowsedItemsFamily super.from,
    required ItemQuery super.argument,
  }) : super(
         retry: noRetry,
         name: r'browsedItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$browsedItemsHash();

  @override
  String toString() {
    return r'browsedItemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BrowsedItems create() => BrowsedItems();

  @override
  bool operator ==(Object other) {
    return other is BrowsedItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$browsedItemsHash() => r'7b384a6352cbc2a507d33924e99ecc17af2f05fe';

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.

final class BrowsedItemsFamily extends $Family
    with
        $ClassFamilyOverride<
          BrowsedItems,
          AsyncValue<BrowsePages>,
          BrowsePages,
          Stream<BrowsePages>,
          ItemQuery
        > {
  BrowsedItemsFamily._()
    : super(
        retry: noRetry,
        name: r'browsedItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
  /// page is cached, so pages seen once show offline.

  BrowsedItemsProvider call(ItemQuery first) =>
      BrowsedItemsProvider._(argument: first, from: this);

  @override
  String toString() => r'browsedItemsProvider';
}

/// Items matching [first] (page 0), and more pages as [loadMore] asks. Each
/// page is cached, so pages seen once show offline.

abstract class _$BrowsedItems extends $StreamNotifier<BrowsePages> {
  late final _$args = ref.$arg as ItemQuery;
  ItemQuery get first => _$args;

  Stream<BrowsePages> build(ItemQuery first);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BrowsePages>, BrowsePages>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BrowsePages>, BrowsePages>,
              AsyncValue<BrowsePages>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// An author with their books and series: cached first, then the server's.

@ProviderFor(AuthorDetails)
final authorDetailsProvider = AuthorDetailsFamily._();

/// An author with their books and series: cached first, then the server's.
final class AuthorDetailsProvider
    extends $StreamNotifierProvider<AuthorDetails, AuthorDetail> {
  /// An author with their books and series: cached first, then the server's.
  AuthorDetailsProvider._({
    required AuthorDetailsFamily super.from,
    required AuthorId super.argument,
  }) : super(
         retry: noRetry,
         name: r'authorDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$authorDetailsHash();

  @override
  String toString() {
    return r'authorDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AuthorDetails create() => AuthorDetails();

  @override
  bool operator ==(Object other) {
    return other is AuthorDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$authorDetailsHash() => r'e2eaf3916096550ee13058188fd63b20f2587cdf';

/// An author with their books and series: cached first, then the server's.

final class AuthorDetailsFamily extends $Family
    with
        $ClassFamilyOverride<
          AuthorDetails,
          AsyncValue<AuthorDetail>,
          AuthorDetail,
          Stream<AuthorDetail>,
          AuthorId
        > {
  AuthorDetailsFamily._()
    : super(
        retry: noRetry,
        name: r'authorDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// An author with their books and series: cached first, then the server's.

  AuthorDetailsProvider call(AuthorId id) =>
      AuthorDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'authorDetailsProvider';
}

/// An author with their books and series: cached first, then the server's.

abstract class _$AuthorDetails extends $StreamNotifier<AuthorDetail> {
  late final _$args = ref.$arg as AuthorId;
  AuthorId get id => _$args;

  Stream<AuthorDetail> build(AuthorId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AuthorDetail>, AuthorDetail>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AuthorDetail>, AuthorDetail>,
              AsyncValue<AuthorDetail>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// A series with its books in order: cached first, then the server's.

@ProviderFor(SeriesDetails)
final seriesDetailsProvider = SeriesDetailsFamily._();

/// A series with its books in order: cached first, then the server's.
final class SeriesDetailsProvider
    extends $StreamNotifierProvider<SeriesDetails, SeriesDetail> {
  /// A series with its books in order: cached first, then the server's.
  SeriesDetailsProvider._({
    required SeriesDetailsFamily super.from,
    required SeriesId super.argument,
  }) : super(
         retry: noRetry,
         name: r'seriesDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$seriesDetailsHash();

  @override
  String toString() {
    return r'seriesDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SeriesDetails create() => SeriesDetails();

  @override
  bool operator ==(Object other) {
    return other is SeriesDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$seriesDetailsHash() => r'91ada98508f24fadb7e6d0f7de37e118ee5c7ad9';

/// A series with its books in order: cached first, then the server's.

final class SeriesDetailsFamily extends $Family
    with
        $ClassFamilyOverride<
          SeriesDetails,
          AsyncValue<SeriesDetail>,
          SeriesDetail,
          Stream<SeriesDetail>,
          SeriesId
        > {
  SeriesDetailsFamily._()
    : super(
        retry: noRetry,
        name: r'seriesDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A series with its books in order: cached first, then the server's.

  SeriesDetailsProvider call(SeriesId id) =>
      SeriesDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'seriesDetailsProvider';
}

/// A series with its books in order: cached first, then the server's.

abstract class _$SeriesDetails extends $StreamNotifier<SeriesDetail> {
  late final _$args = ref.$arg as SeriesId;
  SeriesId get id => _$args;

  Stream<SeriesDetail> build(SeriesId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SeriesDetail>, SeriesDetail>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SeriesDetail>, SeriesDetail>,
              AsyncValue<SeriesDetail>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
