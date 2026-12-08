import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show activeLibraryProvider, libraryRepositoryProvider, noRetry;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani_domain/vaani_domain.dart' show Library;

part 'libraries_provider.g.dart';

/// The active account's libraries: cached ones first, then the server's.
/// Not retried by itself, like home shelves, which wait on it: the backend
/// already retries, and both screens offer Try again.
@Riverpod(retry: noRetry)
class Libraries extends _$Libraries {
  @override
  Stream<List<Library>> build() async* {
    final repository = await ref.watch(libraryRepositoryProvider.future);
    yield* repository.watchAll();
  }

  /// Asks the server again, reopening a backend that gave up on it.
  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// The library the active account browses; null until one is chosen or when
/// the server no longer has it. Taken from the list, which is cached as a
/// whole, so it is found offline.
@riverpod
Future<Library?> currentLibrary(Ref ref) async {
  final id = ref.watch(activeLibraryProvider);
  if (id == null) return null;
  final libraries = await ref.watch(librariesProvider.future);
  return libraries.firstWhereOrNull((library) => library.id == id);
}
