import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show activeLibraryProvider, recentSearchesRepositoryProvider;
import 'package:vaani/data/repositories/recent_searches_repository.dart';
import 'package:vaani_domain/vaani_domain.dart' show LibraryId;

part 'recent_searches_provider.g.dart';

/// Queries searched for in the active library, newest first. Empty with no
/// library chosen.
@riverpod
class RecentSearches extends _$RecentSearches {
  @override
  Stream<List<String>> build() async* {
    final library = ref.watch(activeLibraryProvider);
    if (library == null) {
      yield const [];
      return;
    }
    final repository = await ref.watch(recentSearchesRepositoryProvider.future);
    yield* repository.watch(library);
  }

  Future<void> add(String query) => _with((r, l) => r.add(l, query));

  Future<void> remove(String query) => _with((r, l) => r.remove(l, query));

  /// Forgets them all; returns them for an undo through [restore].
  Future<List<String>> clear() async {
    var cleared = const <String>[];
    await _with((r, l) async => cleared = await r.clear(l));
    return cleared;
  }

  Future<void> restore(List<String> queries) =>
      _with((r, l) => r.restore(l, queries));

  Future<void> _with(
    Future<void> Function(
      RecentSearchesRepository repository,
      LibraryId library,
    )
    body,
  ) async {
    final library = ref.read(activeLibraryProvider);
    if (library == null) return;
    final repository = await ref.read(recentSearchesRepositoryProvider.future);
    await body(repository, library);
  }
}
