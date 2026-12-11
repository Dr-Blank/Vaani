import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Searches a library on the server. Results are not cached: a search
/// offline fails with the backend's error.
class SearchRepository {
  SearchRepository(this._backend);

  final BackendSource _backend;

  /// Matches for [query] in [library], at most [limit] per kind. A blank
  /// query matches nothing and asks no server.
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const SearchResults();
    return (await _backend()).search.search(library, trimmed, limit: limit);
  }
}
