// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_suggestions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Live suggestions for the search view. Kept while the app runs, so the
/// view reopens with what it showed; a library change starts over.

@ProviderFor(SearchSuggestions)
final searchSuggestionsProvider = SearchSuggestionsProvider._();

/// Live suggestions for the search view. Kept while the app runs, so the
/// view reopens with what it showed; a library change starts over.
final class SearchSuggestionsProvider
    extends $NotifierProvider<SearchSuggestions, Suggestions> {
  /// Live suggestions for the search view. Kept while the app runs, so the
  /// view reopens with what it showed; a library change starts over.
  SearchSuggestionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchSuggestionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchSuggestionsHash();

  @$internal
  @override
  SearchSuggestions create() => SearchSuggestions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Suggestions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Suggestions>(value),
    );
  }
}

String _$searchSuggestionsHash() => r'5604104916258bffda0013574a70c419b6f6d053';

/// Live suggestions for the search view. Kept while the app runs, so the
/// view reopens with what it showed; a library change starts over.

abstract class _$SearchSuggestions extends $Notifier<Suggestions> {
  Suggestions build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Suggestions, Suggestions>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Suggestions, Suggestions>,
              Suggestions,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
