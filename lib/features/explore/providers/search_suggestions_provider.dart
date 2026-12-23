import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show activeLibraryProvider, searchRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
// Unfiltered: the generated copyWith reaches into SearchResults' own.
import 'package:vaani_domain/vaani_domain.dart';

part 'search_suggestions_provider.freezed.dart';
part 'search_suggestions_provider.g.dart';

final _logger = Logger('SearchSuggestions');

/// What the search view shows for the text typed so far.
@freezed
abstract class Suggestions with _$Suggestions {
  const factory Suggestions({
    /// The trimmed text the [results] (or the request in flight) are for.
    @Default('') String query,

    /// The last answer; kept while the next one loads, so the list does not
    /// jump on every keystroke. Null before the first answer.
    SearchResults? results,

    /// A request is waiting for its debounce or the server.
    @Default(false) bool loading,

    /// Why the last request failed; null after a good answer.
    Object? error,
  }) = _Suggestions;
}

/// Matches per kind in the live suggestions.
const suggestionLimit = 8;

/// How long typing must pause before a request goes out.
const suggestionDebounce = Duration(milliseconds: 300);

/// Live suggestions for the search view. Kept while the app runs, so the
/// view reopens with what it showed; a library change starts over.
@Riverpod(keepAlive: true)
class SearchSuggestions extends _$SearchSuggestions {
  Timer? _debounce;

  /// Bumped per request, so an answer to an older query is dropped.
  var _generation = 0;

  @override
  Suggestions build() {
    ref.watch(activeLibraryProvider);
    ref.onDispose(() => _debounce?.cancel());
    _generation++;
    return const Suggestions();
  }

  /// The text in the search field changed.
  void type(String text) {
    final query = text.trim();
    if (query == state.query && (state.loading || state.results != null)) {
      return;
    }
    _debounce?.cancel();
    final generation = ++_generation;
    if (query.isEmpty) {
      state = const Suggestions();
      return;
    }
    state = Suggestions(query: query, results: state.results, loading: true);
    _debounce = Timer(suggestionDebounce, () => _run(query, generation));
  }

  /// Asks again for the current text, reopening a backend that gave up.
  void retry() {
    if (state.query.isEmpty) return;
    reopenIfGaveUp(ref);
    final generation = ++_generation;
    state = Suggestions(
      query: state.query,
      results: state.results,
      loading: true,
    );
    unawaited(_run(state.query, generation));
  }

  Future<void> _run(String query, int generation) async {
    final library = ref.read(activeLibraryProvider);
    try {
      final results = library == null
          ? const SearchResults()
          : await (await ref.read(searchRepositoryProvider.future))
                .search(library, query, limit: suggestionLimit);
      if (generation != _generation || !ref.mounted) return;
      state = Suggestions(query: query, results: results);
    } on Object catch (error, st) {
      // Not only Exceptions: anything left uncaught would leave the view
      // loading forever.
      _logger.warning('Search failed', error, st);
      if (generation != _generation || !ref.mounted) return;
      state = Suggestions(query: query, error: error);
    }
  }
}
