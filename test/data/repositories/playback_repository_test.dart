import 'dart:io';

import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

const _client = PlaybackClient(
  clientName: 'Vaani',
  clientVersion: '1.0.0',
  deviceId: 'device',
  model: 'Pixel',
);

void main() {
  late VaaniDatabase db;
  late AccountId account;
  late _DroppingBackend backend;
  late TestClock clock;
  late ProgressRepository progress;
  late DownloadRepository downloads;
  late FakeFetcher fetcher;
  var ids = 0;

  setUp(() async {
    ids = 0;
    db = memoryDatabase();
    addTearDown(db.close);
    account = await addAccount(db);
    clock = TestClock();
    backend = _DroppingBackend(librarySeed(), clock: clock.call);
    progress = ProgressRepository(
      db,
      account,
      () async => backend,
      clock: clock.call,
    );
    final root = await Directory.systemTemp.createTemp('downloads');
    addTearDown(() => root.delete(recursive: true));
    fetcher = FakeFetcher();
    downloads = DownloadRepository(
      db,
      account,
      () async => backend,
      fetcher,
      root,
    );
    addTearDown(downloads.dispose);
  });

  PlaybackRepository repo() => PlaybackRepository(
    db,
    account,
    () async => backend,
    progress,
    downloads,
    isOffline: () => backend.offline,
    clock: clock.call,
    newId: () => 'local_${++ids}',
  );

  Future<List<SessionRow>> stored() => db.select(db.localSessions).get();

  Future<Duration> serverListening() async =>
      (await backend.stats!.stats()).totalTime;

  test('streams from the server and reports to it live', () async {
    final playback = repo();

    final session = await playback.start(alphaDetail, client: _client);
    expect(session.playMethod, PlayMethod.directPlay);
    clock.advance(const Duration(minutes: 1));
    await playback.sync(
      session.id,
      position: const Duration(minutes: 1),
      timeListened: const Duration(minutes: 1),
    );
    await playback.close(
      session.id,
      position: const Duration(minutes: 2),
      timeListened: const Duration(minutes: 1),
    );

    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 2),
    );
    expect(await serverListening(), const Duration(minutes: 2));
    expect((await progress.get(alpha))?.position, const Duration(minutes: 2));
    expect(await stored(), isEmpty);
  });

  test('a discarded session leaves no progress, history or upload', () async {
    final playback = repo();

    final session = await playback.start(alphaDetail, client: _client);
    await playback.discard(session.id);
    await playback.uploadPending();

    expect(await stored(), isEmpty);
    expect(await progress.get(alpha), isNull);
    expect(await backend.progress.get(alpha), isNull);
    expect(await serverListening(), Duration.zero);
  });

  test('a local session resumes where the device left off', () async {
    await progress.save(progressAt(alpha, const Duration(minutes: 9), t0));

    await downloads.enqueue(alphaDetail);
    await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state.isPlayable ?? false);
    final session = await repo().start(alphaDetail, client: _client);

    expect(session.startPosition, const Duration(minutes: 9));
  });

  test('reports the server could not take are uploaded later, with the '
      'listening time of the whole session', () async {
    final playback = repo();
    final session = await playback.start(alphaDetail, client: _client);
    await playback.sync(
      session.id,
      position: const Duration(minutes: 1),
      timeListened: const Duration(minutes: 1),
    );

    backend.offline = true;
    await playback.sync(
      session.id,
      position: const Duration(minutes: 3),
      timeListened: const Duration(minutes: 2),
    );
    await playback.close(
      session.id,
      position: const Duration(minutes: 4),
      timeListened: const Duration(minutes: 1),
    );
    expect((await stored()).single.pending, true);
    expect(
      (await stored()).single.session.timeListening,
      const Duration(minutes: 4),
    );

    backend.offline = false;
    await playback.uploadPending();

    expect(await stored(), isEmpty);
    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 4),
    );
    final uploaded = (await backend.stats!.sessions()).items.single;
    expect(uploaded.id, session.id);
    expect(uploaded.timeListening, const Duration(minutes: 4));
  });

  test('a downloaded item plays locally and its session is uploaded', () async {
    await downloads.enqueue(alphaDetail);
    await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state.isPlayable ?? false);
    final playback = repo();

    final session = await playback.start(alphaDetail, client: _client);
    expect(session.playMethod, PlayMethod.local);
    expect(session.id, const SessionId('local_1'));
    expect(session.tracks.map((t) => t.uri.scheme), ['file', 'file']);
    expect(session.tracks[1].startOffset, const Duration(minutes: 30));
    expect(session.chapters, (alphaDetail as BookDetail).chapters);

    backend.offline = true;
    await playback.close(
      session.id,
      position: const Duration(minutes: 5),
      timeListened: const Duration(minutes: 5),
    );
    expect((await stored()).single.session.deviceName, 'Pixel');

    backend.offline = false;
    await playback.uploadPending();

    expect(await stored(), isEmpty);
    expect(await serverListening(), const Duration(minutes: 5));
    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 5),
    );
  });

  group('with only some parts downloaded', () {
    setUp(() async {
      fetcher.failing.add('part2.mp3');
      await downloads.enqueue(alphaDetail);
      await downloads
          .watch(alpha)
          .firstWhere((d) => d?.state == DownloadState.failed);
    });

    test(
      'online, streams the rest and plays downloaded parts from files',
      () async {
        final session = await repo().start(alphaDetail, client: _client);

        expect(session.playMethod, PlayMethod.directPlay);
        expect(session.tracks.map((t) => t.uri.scheme), ['file', 'memory']);
        expect(session.tracks.first.headers, isEmpty);
      },
    );

    test(
      'offline, plays the downloaded parts when resuming in one of them',
      () async {
        await progress.save(progressAt(alpha, const Duration(minutes: 10), t0));
        backend.offline = true;

        final session = await repo().start(alphaDetail, client: _client);

        expect(session.playMethod, PlayMethod.local);
        expect(session.tracks.map((t) => t.index), [1]);
        expect(session.startPosition, const Duration(minutes: 10));
      },
    );

    test(
      'offline, resuming in a part not downloaded needs the server',
      () async {
        await progress.save(progressAt(alpha, const Duration(minutes: 40), t0));
        backend.offline = true;

        await expectLater(
          repo().start(alphaDetail, client: _client),
          throwsA(isA<NetworkException>()),
        );
      },
    );
  });

  test('an open local session is uploaded and kept', () async {
    await downloads.enqueue(alphaDetail);
    await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state.isPlayable ?? false);
    final playback = repo();
    final session = await playback.start(alphaDetail, client: _client);

    await playback.sync(
      session.id,
      position: const Duration(minutes: 1),
      timeListened: const Duration(minutes: 1),
    );
    await playback.uploadPending();

    expect((await stored()).single.pending, false);
    await playback.sync(
      session.id,
      position: const Duration(minutes: 2),
      timeListened: const Duration(minutes: 1),
    );
    await playback.uploadPending();
    expect(await serverListening(), const Duration(minutes: 2));
  });

  test('without offline sessions on the server, the position still gets '
      'there as progress', () async {
    backend = _DroppingBackend(
      librarySeed(),
      clock: clock.call,
      capabilities: Capability.values.toSet()
        ..remove(Capability.offlineSessionSync),
    );
    final playback = repo();
    final session = await playback.start(alphaDetail, client: _client);
    backend.offline = true;
    await playback.close(
      session.id,
      position: const Duration(minutes: 6),
      timeListened: const Duration(minutes: 6),
    );
    backend.offline = false;

    await playback.uploadPending();
    await progress.sync();

    expect(await stored(), isEmpty);
    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 6),
    );
  });

  test('reports of one session keep their order', () async {
    final playback = repo();
    final session = await playback.start(alphaDetail, client: _client);

    await Future.wait([
      for (var i = 1; i <= 5; i++)
        playback.sync(
          session.id,
          position: Duration(minutes: i),
          timeListened: const Duration(minutes: 1),
        ),
    ]);

    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 5),
    );
    expect(
      (await stored()).single.session.timeListening,
      const Duration(minutes: 5),
    );
  });

  test(
    'a session never closed here is cleaned up once the server has it',
    () async {
      final crashed = repo();
      await crashed.start(alphaDetail, client: _client);

      await repo().uploadPending();

      expect(await stored(), isEmpty);
    },
  );

  test('a session the server dropped is reported offline, without asking '
      'the server for it again', () async {
    final playback = repo();
    final session = await playback.start(alphaDetail, client: _client);
    await playback.sync(
      session.id,
      position: const Duration(minutes: 1),
      timeListened: const Duration(minutes: 1),
    );

    backend.dropped.add(session.id);
    for (var i = 2; i <= 4; i++) {
      await playback.sync(
        session.id,
        position: Duration(minutes: i),
        timeListened: const Duration(minutes: 1),
      );
      await playback.uploadPending();
    }
    await playback.close(
      session.id,
      position: const Duration(minutes: 5),
      timeListened: const Duration(minutes: 1),
    );
    await playback.uploadPending();

    expect(backend.reportsToDropped, 1);
    expect(
      (await backend.progress.get(alpha))?.position,
      const Duration(minutes: 5),
    );
    final uploaded = (await backend.stats!.sessions()).items.single;
    expect(uploaded.id, session.id);
    expect(uploaded.timeListening, const Duration(minutes: 5));
    expect(await stored(), isEmpty);
  });
}

/// A server that can lose open sessions, as after a restart: a report to
/// one fails with [NotFoundException] and is counted.
class _DroppingBackend extends MemoryBackend {
  _DroppingBackend(super.seed, {super.clock, super.capabilities});

  final dropped = <SessionId>{};
  var reportsToDropped = 0;

  @override
  PlaybackApi get playback => _DroppingPlayback(this, super.playback);
}

class _DroppingPlayback implements PlaybackApi {
  _DroppingPlayback(this._backend, this._inner);

  final _DroppingBackend _backend;
  final PlaybackApi _inner;

  Future<void> _report(SessionId session, Future<void> Function() send) async {
    if (!_backend.dropped.contains(session)) return send();
    _backend.reportsToDropped++;
    throw NotFoundException('session ${session.value}');
  }

  @override
  Future<PlaybackSession> start(
    ItemId item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) => _inner.start(item, episode: episode, client: client);

  @override
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _report(
    session,
    () => _inner.sync(session, position: position, timeListened: timeListened),
  );

  @override
  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _report(
    session,
    () => _inner.close(session, position: position, timeListened: timeListened),
  );

  @override
  Future<void> syncOffline(List<ListeningSession> sessions) =>
      _inner.syncOffline(sessions);

  @override
  Future<List<DownloadFile>> downloadFiles(ItemId item, {EpisodeId? episode}) =>
      _inner.downloadFiles(item, episode: episode);
}
