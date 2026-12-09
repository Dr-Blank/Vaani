import 'dart:async';

import 'package:backend_memory/backend_memory.dart' show MemorySeed;
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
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
    body, {
    MemorySeed Function(String userId)? seed,
  }) {
    fakeAsync((async) {
      final db = memoryDatabase();
      final descriptor = FakeDescriptor(
        seed: seed ?? (userId) => librarySeed(userId: userId),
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
              Uri.parse('memory://item'),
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

  void goOffline(FakeAsync async, ProviderContainer c, FakeDescriptor d) {
    d.failOpen = const NetworkException('offline');
    c.invalidate(backendProvider);
    async.elapse(const Duration(minutes: 2));
  }

  String? title(ProviderContainer c) =>
      c.read(itemDetailsProvider(alpha)).value?.summary.title;

  test("shows the server's item", () {
    signedIn((async, container, _) {
      container.listen(itemDetailsProvider(alpha), (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(title(container), 'Alpha');
    });
  });

  test('offline, an item loaded once is still shown', () {
    signedIn((async, container, descriptor) {
      final loaded = container.listen(itemDetailsProvider(alpha), (_, _) {});
      async.elapse(const Duration(seconds: 1));
      // Disposed, so the item is read back from the store below.
      loaded.close();
      async.flushMicrotasks();
      goOffline(async, container, descriptor);

      container.listen(itemDetailsProvider(alpha), (_, _) {});
      async.elapse(const Duration(seconds: 1));

      expect(title(container), 'Alpha');
    });
  });

  test('offline with nothing loaded before is an error, not a spinner, which '
      'refresh clears once the server is back', () {
    signedIn((async, container, descriptor) {
      goOffline(async, container, descriptor);
      container.listen(itemDetailsProvider(alpha), (_, _) {});
      async.elapse(const Duration(seconds: 1));
      final state = container.read(itemDetailsProvider(alpha));
      expect(state.error, isA<NetworkException>());
      expect(state.isLoading, false);

      descriptor.failOpen = null;
      container.read(itemDetailsProvider(alpha).notifier).refresh();
      async.elapse(const Duration(seconds: 1));

      expect(title(container), 'Alpha');
    });
  });

  test('progress follows the one kept on this device', () {
    signedIn((async, container, _) {
      final progress = container.listen(itemProgressProvider(alpha), (_, _) {});
      async.elapse(const Duration(seconds: 1));
      expect(progress.read().value, isNull);

      unawaited(
        container
            .read(progressRepositoryProvider.future)
            .then(
              (repository) => repository.applyRemote(
                progressAt(
                  alpha,
                  const Duration(minutes: 10),
                  DateTime.utc(2026),
                ),
              ),
            ),
      );
      async.elapse(const Duration(seconds: 1));

      expect(progress.read().value?.position, const Duration(minutes: 10));
    });
  });
}
