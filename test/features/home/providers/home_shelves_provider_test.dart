import 'dart:async';

import 'package:backend_memory/backend_memory.dart' show MemorySeed;
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani/features/home/providers/home_shelves_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

void main() {
  /// Runs [body] signed in to a server holding [librarySeed], with no
  /// library chosen yet.
  void signedIn(
    void Function(
      FakeAsync async,
      ProviderContainer container,
      FakeDescriptor descriptor,
    )
    body, {
    bool noLibraries = false,
    MemorySeed Function(String userId)? seed,
  }) {
    fakeAsync((async) {
      final db = memoryDatabase();
      final descriptor = FakeDescriptor(
        seed:
            seed ??
            (userId) => noLibraries
                ? librarySeed(userId: userId).copyWith(libraries: const [])
                : librarySeed(userId: userId),
      );
      final container = ProviderContainer.test(
        overrides: [
          vaaniDatabaseProvider.overrideWithValue(db),
          backendRegistryProvider.overrideWithValue(
            BackendRegistry([descriptor]),
          ),
        ],
      );
      container
        ..listen(activeAccountProvider, (_, _) {})
        ..listen(backendProvider, (_, _) {});
      unawaited(
        container
            .read(accountRepositoryProvider)
            .signIn(
              BackendKind.memory,
              Uri.parse('memory://home'),
              username: 'ann',
              password: 'secret',
            ),
      );
      async.flushMicrotasks();
      body(async, container, descriptor);
      container.dispose();
      unawaited(db.close());
      async.flushMicrotasks();
    });
  }

  List<String>? titles(ProviderContainer container) => [
    for (final shelf
        in container.read(homeShelvesProvider).value ?? const <Shelf>[])
      if (shelf case ItemShelf(:final entries))
        for (final item in entries) item.title,
  ];

  void goOffline(FakeAsync async, ProviderContainer c, FakeDescriptor d) {
    d.failOpen = const NetworkException('offline');
    c.invalidate(backendProvider);
    async.elapse(const Duration(minutes: 2));
  }

  test("shows the chosen library's shelves", () {
    signedIn((async, container, _) {
      unawaited(container.read(activeLibraryProvider.notifier).choose(books));
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
    });
  });

  test('shows only the chosen library', () {
    signedIn((async, container, _) {
      unawaited(container.read(activeLibraryProvider.notifier).choose(pods));
      async.elapse(const Duration(seconds: 1));
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(titles(container), ['Quiet Cast']);
    });
  });

  test('a chosen library the server no longer has gives way to one it has', () {
    signedIn((async, container, _) {
      unawaited(
        container
            .read(activeLibraryProvider.notifier)
            .choose(const LibraryId('gone')),
      );
      async.elapse(const Duration(seconds: 1));
      expect(container.read(activeLibraryProvider), const LibraryId('gone'));
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(container.read(activeLibraryProvider), books);
      expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
    });
  });

  test('offline with nothing loaded and no library chosen shows the error, '
      'not a spinner', () {
    signedIn((async, container, descriptor) {
      goOffline(async, container, descriptor);
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      final state = container.read(homeShelvesProvider);
      expect(state.error, isA<NetworkException>());
      expect(state.isLoading, false);
    });
  });

  test('with no library chosen, the first is chosen and home is never shown '
      'empty meanwhile', () {
    signedIn((async, container, _) {
      final states = <AsyncValue<List<Shelf>>>[];
      container.listen(
        homeShelvesProvider,
        (_, next) => states.add(next),
        fireImmediately: true,
      );
      async.elapse(const Duration(seconds: 1));

      expect(container.read(activeLibraryProvider), books);
      expect(states.where((s) => s.value?.isEmpty ?? false), isEmpty);
      expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
    });
  });

  test('a server with no libraries says so instead of an empty home', () {
    signedIn((async, container, _) {
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      final state = container.read(homeShelvesProvider);
      expect(state.error, isA<NoLibrariesException>());
      expect(state.isLoading, false);
      expect(container.read(activeLibraryProvider), isNull);
    }, noLibraries: true);
  });

  test('Try again finds a library added since', () {
    var libraries = const <Library>[];
    signedIn(
      (async, container, _) {
        container.listen(homeShelvesProvider, (_, _) {});
        async.elapse(const Duration(seconds: 1));
        expect(
          container.read(homeShelvesProvider).error,
          isA<NoLibrariesException>(),
        );

        libraries = librarySeed().libraries;
        // A new connection sees the server as it is now.
        container.invalidate(backendProvider);
        async.elapse(const Duration(seconds: 1));
        container.read(homeShelvesProvider.notifier).refresh();
        async.elapse(const Duration(seconds: 1));

        expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
      },
      seed: (userId) =>
          librarySeed(userId: userId).copyWith(libraries: libraries),
    );
  });

  test('offline, shelves loaded once are still shown', () {
    signedIn((async, container, descriptor) {
      unawaited(container.read(activeLibraryProvider.notifier).choose(books));
      final loaded = container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));
      // Disposed, so the shelves are read back from the store below.
      loaded.close();
      async.flushMicrotasks();
      goOffline(async, container, descriptor);

      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
    });
  });

  test('offline with nothing loaded before is an error, which refresh '
      'clears once the server is back', () {
    signedIn((async, container, descriptor) {
      unawaited(container.read(activeLibraryProvider.notifier).choose(books));
      async.flushMicrotasks();
      goOffline(async, container, descriptor);
      container.listen(homeShelvesProvider, (_, _) {});
      async.elapse(const Duration(seconds: 1));
      final state = container.read(homeShelvesProvider);
      expect(state.error, isA<NetworkException>());
      // Not retried on its own: home shows the error, not a spinner.
      expect(state.isLoading, false);

      descriptor.failOpen = null;
      container.read(homeShelvesProvider.notifier).refresh();
      async.elapse(const Duration(seconds: 1));

      expect(titles(container), unorderedEquals(['Alpha', 'Beta']));
    });
  });
}
