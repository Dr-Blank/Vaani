// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Matches for [query] in the active library. With no library chosen there
/// is nothing to search, so the results are empty.
///
/// Not retried by itself: the backend already retries, and the page offers
/// Try again.

@ProviderFor(searchResult)
final searchResultProvider = SearchResultFamily._();

/// Matches for [query] in the active library. With no library chosen there
/// is nothing to search, so the results are empty.
///
/// Not retried by itself: the backend already retries, and the page offers
/// Try again.

final class SearchResultProvider
    extends
        $FunctionalProvider<
          AsyncValue<SearchResults>,
          SearchResults,
          FutureOr<SearchResults>
        >
    with $FutureModifier<SearchResults>, $FutureProvider<SearchResults> {
  /// Matches for [query] in the active library. With no library chosen there
  /// is nothing to search, so the results are empty.
  ///
  /// Not retried by itself: the backend already retries, and the page offers
  /// Try again.
  SearchResultProvider._({
    required SearchResultFamily super.from,
    required (String, {int limit}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'searchResultProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchResultHash();

  @override
  String toString() {
    return r'searchResultProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<SearchResults> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SearchResults> create(Ref ref) {
    final argument = this.argument as (String, {int limit});
    return searchResult(ref, argument.$1, limit: argument.limit);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchResultHash() => r'b322ef658b7f1fe5c20c21549e58a88c3d9c7d49';

/// Matches for [query] in the active library. With no library chosen there
/// is nothing to search, so the results are empty.
///
/// Not retried by itself: the backend already retries, and the page offers
/// Try again.

final class SearchResultFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<SearchResults>,
          (String, {int limit})
        > {
  SearchResultFamily._()
    : super(
        retry: noRetry,
        name: r'searchResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Matches for [query] in the active library. With no library chosen there
  /// is nothing to search, so the results are empty.
  ///
  /// Not retried by itself: the backend already retries, and the page offers
  /// Try again.

  SearchResultProvider call(String query, {int limit = resultLimit}) =>
      SearchResultProvider._(argument: (query, limit: limit), from: this);

  @override
  String toString() => r'searchResultProvider';
}
