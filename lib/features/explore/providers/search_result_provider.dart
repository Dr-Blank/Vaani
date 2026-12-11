import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show activeLibraryProvider, noRetry, searchRepositoryProvider;
import 'package:vaani_domain/vaani_domain.dart' show SearchResults;

part 'search_result_provider.g.dart';

/// Matches per kind on the results page. Search can't page, so a kind that
/// fills this ends with a hint to narrow the query instead.
const resultLimit = 50;

/// Matches for [query] in the active library. With no library chosen there
/// is nothing to search, so the results are empty.
///
/// Not retried by itself: the backend already retries, and the page offers
/// Try again.
@Riverpod(retry: noRetry)
Future<SearchResults> searchResult(
  Ref ref,
  String query, {
  int limit = resultLimit,
}) async {
  final library = ref.watch(activeLibraryProvider);
  if (library == null) return const SearchResults();
  final repository = await ref.watch(searchRepositoryProvider.future);
  return repository.search(library, query, limit: limit);
}
