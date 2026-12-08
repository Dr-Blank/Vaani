import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show activeLibraryProvider, homeRepositoryProvider, noRetry;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani_domain/vaani_domain.dart' show Shelf;

part 'home_shelves_provider.g.dart';

/// Home shelves of the active library: cached ones first, then the
/// server's. With no library chosen yet, the first one is chosen, which
/// rebuilds this; with none to choose, it fails with [NoLibrariesException]. Not retried by itself: the backend already retries, and
/// home offers Try again.
@Riverpod(retry: noRetry)
class HomeShelves extends _$HomeShelves {
  @override
  Stream<List<Shelf>> build() async* {
    final library = ref.watch(activeLibraryProvider);
    if (library == null) {
      final libraries = await ref.watch(librariesProvider.future);
      final first =
          libraries.firstOrNull ?? (throw const NoLibrariesException());
      await ref.read(activeLibraryProvider.notifier).choose(first.id);
      return;
    }
    final repository = await ref.watch(homeRepositoryProvider.future);
    yield* repository.watch(library);
  }

  /// Asks the server again, reopening a backend that gave up on it.
  void refresh() {
    reopenIfGaveUp(ref);
    // With no library yet, the list may have been empty: ask for it again.
    if (ref.read(activeLibraryProvider) == null) {
      ref.invalidate(librariesProvider);
    }
    ref.invalidateSelf();
  }
}
