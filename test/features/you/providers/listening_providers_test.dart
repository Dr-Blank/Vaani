import 'dart:async';

import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/stats_repository.dart';
import 'package:vaani/features/you/providers/listening_providers.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

/// Holds a sessions request back while [gate] is set.
class _GatedStats extends StatsRepository {
  _GatedStats(super.store, super.backend);

  Future<void>? gate;

  @override
  Future<Paged<ListeningSession>> sessions({
    required int page,
    int limit = 20,
  }) async {
    final held = gate;
    final result = await super.sessions(page: page, limit: limit);
    if (held != null) await held;
    return result;
  }
}

void main() {
  late MemoryBackend backend;
  late _GatedStats repository;
  late ProviderContainer container;

  Future<void> start(int sessions) async {
    final db = memoryDatabase();
    addTearDown(db.close);
    final store = SnapshotStore(db, await addAccount(db));
    backend = MemoryBackend(
      librarySeed().copyWith(
        sessions: [for (var i = 0; i < sessions; i++) listeningSession(i)],
      ),
    );
    repository = _GatedStats(store, () async => backend);
    container = ProviderContainer(
      overrides: [
        statsRepositoryProvider.overrideWith((ref) async => repository),
      ],
    );
    addTearDown(container.dispose);
    container.listen(listeningSessionsProvider, (_, _) {});
  }

  int pageSize() => ListeningSessions.pageSize;

  test('first page, then more until the end', () async {
    await start(pageSize() + 5);

    final first = await container.read(listeningSessionsProvider.future);
    expect(first.sessions, hasLength(pageSize()));
    expect(first.hasMore, isTrue);

    await container.read(listeningSessionsProvider.notifier).loadMore();
    final all = container.read(listeningSessionsProvider).requireValue;

    expect(all.sessions, hasLength(pageSize() + 5));
    expect(all.sessions.map((s) => s.id).toSet(), hasLength(pageSize() + 5));
    expect(all.hasMore, isFalse);
  });

  test('a failed page keeps the list and waits for Retry', () async {
    await start(pageSize() + 5);
    await container.read(listeningSessionsProvider.future);
    final notifier = container.read(listeningSessionsProvider.notifier);

    backend.offline = true;
    await notifier.loadMore();
    var state = container.read(listeningSessionsProvider).requireValue;
    expect(state.sessions, hasLength(pageSize()));
    expect(state.moreError, isNotNull);

    backend.offline = false;
    await notifier.loadMore();
    state = container.read(listeningSessionsProvider).requireValue;
    expect(state.sessions, hasLength(pageSize()), reason: 'scrolling waits');

    await notifier.loadMore(retry: true);
    state = container.read(listeningSessionsProvider).requireValue;
    expect(state.sessions, hasLength(pageSize() + 5));
    expect(state.moreError, isNull);
  });

  test('a page that lands after a refresh is dropped', () async {
    await start(pageSize() * 2 + 5);
    await container.read(listeningSessionsProvider.future);
    final gate = Completer<void>();
    repository.gate = gate.future;

    final late = container.read(listeningSessionsProvider.notifier).loadMore();
    await Future<void>.delayed(Duration.zero);
    container.read(listeningSessionsProvider.notifier).refresh();
    repository.gate = null;
    await container.read(listeningSessionsProvider.future);
    gate.complete();
    await late;

    final fresh = container.read(listeningSessionsProvider).requireValue;
    expect(fresh.sessions, hasLength(pageSize()), reason: 'stale page added');
    await container.read(listeningSessionsProvider.notifier).loadMore();
    final next = container.read(listeningSessionsProvider).requireValue;
    expect(
      next.sessions.map((s) => s.id).toList(),
      (await repository.sessions(
        page: 0,
        limit: pageSize() * 2,
      )).items.map((s) => s.id).toList(),
      reason: 'page 1 skipped',
    );
  });

  test('scrolling while a refresh loads keeps the fresh list', () async {
    await start(pageSize() * 2 + 5);
    await container.read(listeningSessionsProvider.future);
    final notifier = container.read(listeningSessionsProvider.notifier);
    final gate = Completer<void>();
    repository.gate = gate.future;

    notifier.refresh();
    await Future<void>.delayed(Duration.zero);
    repository.gate = null;
    await notifier.loadMore();
    gate.complete();
    await container.read(listeningSessionsProvider.future);
    await Future<void>.delayed(Duration.zero);

    final state = container.read(listeningSessionsProvider).requireValue;
    expect(state.sessions, hasLength(pageSize()));
    expect(state.loadingMore, isFalse);

    await notifier.loadMore();
    final next = container.read(listeningSessionsProvider).requireValue;
    expect(
      next.sessions.map((s) => s.id).toList(),
      (await repository.sessions(
        page: 0,
        limit: pageSize() * 2,
      )).items.map((s) => s.id).toList(),
      reason: 'page 1 skipped',
    );
  });

  test('offline at first is an error, not endless loading', () async {
    await start(3);
    backend.offline = true;
    container.invalidate(listeningSessionsProvider);

    await expectLater(
      container.read(listeningSessionsProvider.future),
      throwsA(anything),
    );
    expect(container.read(listeningSessionsProvider).hasError, isTrue);
  });
}
