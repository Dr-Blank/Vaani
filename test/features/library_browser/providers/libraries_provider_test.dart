import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

void main() {
  /// Runs [body] signed in to a server holding [librarySeed].
  void signedIn(
    void Function(
      FakeAsync async,
      ProviderContainer container,
      FakeDescriptor descriptor,
    )
    body,
  ) {
    fakeAsync((async) {
      final db = memoryDatabase();
      final descriptor = FakeDescriptor(
        seed: (userId) => librarySeed(userId: userId),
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

  List<String>? names(ProviderContainer container) =>
      container.read(librariesProvider).value?.map((l) => l.name).toList();

  test("lists the server's libraries", () {
    signedIn((async, container, _) {
      container.listen(librariesProvider, (_, _) {});
      async.flushMicrotasks();

      expect(names(container), ['Books', 'Podcasts']);
    });
  });

  test('refresh reaches a server that came back after the app gave up', () {
    signedIn((async, container, descriptor) {
      descriptor.failOpen = const NetworkException('offline');
      container.invalidate(backendProvider);
      container.listen(librariesProvider, (_, _) {});
      async.elapse(const Duration(minutes: 2));
      expect(container.read(librariesProvider).hasError, true);

      descriptor.failOpen = null;
      container.read(librariesProvider.notifier).refresh();
      async.elapse(const Duration(seconds: 1));

      expect(names(container), ['Books', 'Podcasts']);
    });
  });

  test('the current library follows the chosen one', () {
    signedIn((async, container, _) {
      container.listen(currentLibraryProvider, (_, _) {});
      async.flushMicrotasks();
      expect(container.read(currentLibraryProvider).value, isNull);

      unawaited(container.read(activeLibraryProvider.notifier).choose(pods));
      async.elapse(const Duration(seconds: 1));

      expect(container.read(currentLibraryProvider).value?.name, 'Podcasts');
    });
  });

  test('the current library follows a renamed library', () {
    signedIn((async, container, _) {
      container.listen(currentLibraryProvider, (_, _) {});
      unawaited(container.read(activeLibraryProvider.notifier).choose(pods));
      async.elapse(const Duration(seconds: 1));
      expect(container.read(currentLibraryProvider).value?.name, 'Podcasts');

      final account = container.read(activeAccountProvider).value!.id;
      unawaited(
        SnapshotStore(container.read(vaaniDatabaseProvider), account).put(
          SnapshotKind.libraries,
          '',
          const [
            Library(id: books, name: 'Books', mediaKind: MediaKind.book),
            Library(id: pods, name: 'Shows', mediaKind: MediaKind.podcast),
          ],
        ),
      );
      async.elapse(const Duration(seconds: 1));

      expect(container.read(currentLibraryProvider).value?.name, 'Shows');
    });
  });

  test('a library the server no longer has is no current library', () {
    signedIn((async, container, _) {
      container.listen(currentLibraryProvider, (_, _) {});
      unawaited(
        container
            .read(activeLibraryProvider.notifier)
            .choose(const LibraryId('gone')),
      );
      async.elapse(const Duration(seconds: 1));

      expect(container.read(currentLibraryProvider).hasValue, true);
      expect(container.read(currentLibraryProvider).value, isNull);
    });
  });

  test('offline, the current library is found in the cached list', () {
    signedIn((async, container, descriptor) {
      final fetched = container.listen(librariesProvider, (_, _) {});
      async.flushMicrotasks();
      expect(names(container), ['Books', 'Podcasts']);
      // Disposed, so the list is read back from the store below.
      fetched.close();
      async.flushMicrotasks();
      descriptor.failOpen = const NetworkException('offline');
      container.invalidate(backendProvider);
      async.elapse(const Duration(minutes: 2));

      container.listen(currentLibraryProvider, (_, _) {});
      unawaited(container.read(activeLibraryProvider.notifier).choose(pods));
      async.elapse(const Duration(seconds: 1));

      expect(container.read(currentLibraryProvider).value?.name, 'Podcasts');
    });
  });
}
