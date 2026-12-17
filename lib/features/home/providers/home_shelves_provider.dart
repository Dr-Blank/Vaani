import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show
        activeLibraryProvider,
        homeRepositoryProvider,
        libraryRepositoryProvider,
        noRetry;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani_domain/vaani_domain.dart' show Shelf;

part 'home_shelves_provider.g.dart';

/// Home shelves of the active library: cached ones first, then the
/// server's. When no library is chosen, or the chosen one is not in the
/// library list (any more), the first listed library is chosen, which
/// rebuilds this; with none listed it fails with [NoLibrariesException].
///
/// Not retried by itself: the backend already retries, and home offers
/// Try again.
@Riverpod(retry: noRetry)
class HomeShelves extends _$HomeShelves {
  @override
  Stream<List<Shelf>> build() async* {
    final chosen = ref.watch(activeLibraryProvider);
    final libraries = await ref.watch(librariesProvider.future);
    final library =
        libraries.firstWhereOrNull((l) => l.id == chosen) ??
        libraries.firstOrNull ??
        (throw const NoLibrariesException());
    if (library.id != chosen) {
      // The choice rebuilds this through activeLibraryProvider; until then
      // home stays loading rather than showing an empty page.
      await ref.read(activeLibraryProvider.notifier).choose(library.id);
      return;
    }
    final repository = await ref.watch(homeRepositoryProvider.future);
    yield* repository.watch(library.id);
  }

  /// Asks the server again, library list included, reopening a backend that
  /// gave up on it.
  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidate(librariesProvider);
    ref.invalidateSelf();
  }

  /// [refresh], finishing once the server has answered; throws when it
  /// could not.
  Future<void> refreshFromServer() async {
    final library = ref.read(activeLibraryProvider);
    final libraries = ref.read(libraryRepositoryProvider.future);
    final home = ref.read(homeRepositoryProvider.future);
    refresh();
    await Future.wait([
      (await libraries).refreshAll(),
      if (library != null) (await home).refresh(library),
    ]);
  }
}
