import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/stats_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

const session = listeningSession;

void main() {
  late SnapshotStore store;

  setUp(() async {
    final db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
  });

  MemoryBackend backendWith(
    List<ListeningSession> sessions, {
    Set<OptionalApi>? apis,
  }) => MemoryBackend(
    librarySeed().copyWith(sessions: sessions),
    optionalApis: apis,
  );

  test('offline, shows the stats fetched before', () async {
    final backend = backendWith([session(0), session(1)]);
    Future<MediaBackend> source() async => backend;

    final online = await StatsRepository(store, source).watch().first;
    expect(online.totalTime, const Duration(minutes: 20));

    backend.offline = true;
    final offline = await StatsRepository(store, source).watch().first;

    expect(offline.totalTime, const Duration(minutes: 20));
  });

  test('offline with nothing cached fails with the network error', () async {
    final backend = backendWith([session(0)])..offline = true;

    await expectLater(
      StatsRepository(store, () async => backend).watch().first,
      throwsA(isA<NetworkException>()),
    );
  });

  test('a backend without stats fails with UnsupportedException', () async {
    final backend = backendWith([session(0)], apis: {});
    final repository = StatsRepository(store, () async => backend);

    await expectLater(
      repository.watch().first,
      throwsA(isA<UnsupportedException>()),
    );
    await expectLater(
      repository.sessions(page: 0),
      throwsA(isA<UnsupportedException>()),
    );
  });

  test('sessions come newest first, a page at a time', () async {
    final backend = backendWith([for (var i = 0; i < 5; i++) session(i)]);
    final repository = StatsRepository(store, () async => backend);

    final first = await repository.sessions(page: 0, limit: 3);
    final second = await repository.sessions(page: 1, limit: 3);

    expect(first.items.map((s) => s.id.value), ['s4', 's3', 's2']);
    expect(first.hasMore, isTrue);
    expect(second.items.map((s) => s.id.value), ['s1', 's0']);
    expect(second.hasMore, isFalse);
  });
}
