import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/app/reconnect.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../data/fakes.dart';

void main() {
  /// Runs [body] with the app signed in and the backend listened to, as the
  /// app root does. [chance] stands in for a resume or a network coming up.
  void signedIn(
    void Function(
      FakeAsync async,
      ProviderContainer container,
      FakeDescriptor descriptor,
      void Function() chance,
    )
    body,
  ) {
    fakeAsync((async) {
      final db = memoryDatabase();
      final descriptor = FakeDescriptor();
      final chances = StreamController<void>.broadcast();
      final container = ProviderContainer.test(
        overrides: [
          vaaniDatabaseProvider.overrideWithValue(db),
          backendRegistryProvider.overrideWithValue(
            BackendRegistry([descriptor]),
          ),
          reconnectChancesProvider.overrideWithValue(chances.stream),
        ],
      );
      container
        ..listen(activeAccountProvider, (_, _) {})
        ..listen(backendProvider, (_, _) {})
        ..listen(backendReconnectProvider, (_, _) {});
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
      body(async, container, descriptor, () {
        chances.add(null);
        async.flushMicrotasks();
      });
      container.dispose();
      unawaited(db.close());
      async.flushMicrotasks();
    });
  }

  /// Long enough for every retry to run out.
  const givingUp = Duration(minutes: 2);

  test('a backend that gave up on an unreachable server opens again', () {
    signedIn((async, container, descriptor, chance) {
      descriptor.failOpen = const NetworkException('offline');
      container.invalidate(backendProvider);
      async.elapse(givingUp);
      expect(container.read(backendProvider), isA<AsyncError<MediaBackend>>());

      descriptor.failOpen = null;
      chance();
      async.elapse(const Duration(seconds: 1));

      expect(container.read(backendProvider), isA<AsyncData<MediaBackend>>());
    });
  });

  test('an open backend is left alone', () {
    signedIn((async, container, descriptor, chance) {
      async.elapse(const Duration(seconds: 1));
      final open = container.read(backendProvider).requireValue;

      chance();
      async.elapse(const Duration(seconds: 1));

      expect(container.read(backendProvider).value, same(open));
      expect(descriptor.opened, hasLength(1));
    });
  });

  test('a backend still retrying is left to its retries', () {
    signedIn((async, container, descriptor, chance) {
      descriptor.failOpen = const NetworkException('offline');
      container.invalidate(backendProvider);
      async.elapse(const Duration(milliseconds: 100));
      final attempts = descriptor.attempts;

      // Short of the next retry, 200 ms after the first.
      chance();
      async.elapse(const Duration(milliseconds: 10));

      expect(descriptor.attempts, attempts);
    });
  });

  test('a refused sign-in is not retried', () {
    signedIn((async, container, descriptor, chance) {
      descriptor.failOpen = const UnauthorizedException('expired');
      container.invalidate(backendProvider);
      async.elapse(const Duration(seconds: 1));
      final attempts = descriptor.attempts;

      chance();
      async.elapse(const Duration(seconds: 1));

      expect(descriptor.attempts, attempts);
      expect(container.read(backendProvider), isA<AsyncError<MediaBackend>>());
    });
  });
}
