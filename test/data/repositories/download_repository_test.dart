import 'dart:async';
import 'dart:io';

import 'package:backend_memory/backend_memory.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:vaani/data/downloads/file_fetcher.dart';
import 'package:vaani/data/downloads/free_space.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late AccountId account;
  late _RotatingBackend backend;
  late FakeFetcher fetcher;
  late Directory root;

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    account = await addAccount(db);
    backend = _RotatingBackend(librarySeed());
    fetcher = FakeFetcher();
    root = await Directory.systemTemp.createTemp('downloads');
    addTearDown(() => root.delete(recursive: true));
  });

  DownloadRepository repo({
    BackendSource? source,
    bool resumePaused = false,
    bool retryFailed = true,
    int? free,
    Future<int?> Function(String path)? freeBytes,
  }) {
    final downloads = DownloadRepository(
      db,
      account,
      source ?? () async => backend,
      fetcher,
      root,
      clock: TestClock().call,
      resumePausedOnStart: () => resumePaused,
      retryFailedOnStart: () => retryFailed,
      freeBytes: freeBytes ?? (_) async => free,
    );
    addTearDown(downloads.dispose);
    return downloads;
  }

  Future<Download> settled(
    DownloadRepository downloads,
    ItemId item, {
    EpisodeId? episode,
  }) => downloads
      .watch(item, episode: episode)
      .firstWhere(
        (d) =>
            d != null &&
            (d.state == DownloadState.done || d.state == DownloadState.failed),
      )
      .then((d) => d!);

  String itemDir(ItemId item) => p.join(root.path, account.value, item.value);

  test('fetches every file with headers asked for right before it', () async {
    final downloads = repo();

    await downloads.enqueue(alphaDetail);
    final done = await settled(downloads, alpha);

    expect(done.state, DownloadState.done);
    expect((done.filesDone, done.filesTotal, done.bytesTotal), (2, 2, 300));
    expect(fetcher.fetched.map((f) => f.headers['Authorization']), [
      'Bearer token-1',
      'Bearer token-2',
    ]);
    expect(fetcher.fetched.map((f) => f.path), [
      p.join(itemDir(alpha), 'part1.mp3'),
      p.join(itemDir(alpha), 'part2.mp3'),
    ]);
  });

  test('a failed file is tried again with fresh headers', () async {
    fetcher.failures = 1;
    final downloads = repo();

    await downloads.enqueue(betaDetail);

    expect((await settled(downloads, beta)).state, DownloadState.done);
    expect(fetcher.fetched.single.headers['Authorization'], 'Bearer token-2');
  });

  test('gives up after its tries and can be retried', () async {
    fetcher.failures = 3;
    final downloads = repo();

    await downloads.enqueue(betaDetail);
    expect((await settled(downloads, beta)).state, DownloadState.failed);

    await downloads.retry(beta);
    expect(
      await downloads
          .watch(beta)
          .firstWhere((d) => d?.state == DownloadState.done),
      isNotNull,
    );
  });

  test('a podcast episode downloads on its own', () async {
    final downloads = repo();

    await downloads.enqueue(castDetail, episode: pilot);

    expect(
      (await settled(downloads, cast, episode: pilot)).state,
      DownloadState.done,
    );
    expect(
      fetcher.fetched.single.path,
      p.join(itemDir(cast), pilot.value, 'part1.mp3'),
    );
    expect(() => downloads.enqueue(castDetail), throwsArgumentError);
  });

  test('refuses a file path that leaves the item folder', () async {
    final evil = ItemDetail.book(
      book: const BookSummary(id: ItemId('evil'), libraryId: books, title: 'E'),
      tracks: [
        track(
          1,
          Duration.zero,
          const Duration(minutes: 1),
        ).copyWith(fileName: '../../escape.mp3'),
      ],
    );
    backend = _RotatingBackend(librarySeed().copyWith(items: [evil]));

    await expectLater(repo().enqueue(evil), throwsFormatException);
    expect(fetcher.fetched, isEmpty);
  });

  test(
    'an item id that is a dot segment never reaches outside its folder',
    () async {
      final sentinel = File(p.join(itemDir(alpha), 'keep.mp3'))
        ..createSync(recursive: true);

      for (final id in ['..', '.']) {
        await repo().remove(ItemId(id));
      }

      expect(sentinel.existsSync(), true);
    },
  );

  test(
    'a fetch that fails with an error is tried again, not left running',
    () async {
      fetcher.throwOnce = StateError('bug');
      final downloads = repo();

      await downloads.enqueue(betaDetail);

      expect((await settled(downloads, beta)).state, DownloadState.done);
    },
  );

  test('a download stays queued when its account stops being active', () async {
    final downloads = repo();
    await downloads.enqueue(betaDetail);
    await settled(downloads, beta);
    await downloads.dispose();
    await db
        .update(db.downloads)
        .write(const DownloadsCompanion(state: Value(DownloadState.queued)));
    await db
        .update(db.downloadedFiles)
        .write(const DownloadedFilesCompanion(done: Value(false)));

    final switched = repo(
      source: () async => throw const NoActiveAccountException(),
    );
    await switched.resume();
    await pumpEventQueue();

    expect((await switched.watch(beta).first)?.state, DownloadState.queued);
  });

  test('queuing the same item twice at once downloads it once', () async {
    final downloads = repo();

    await Future.wait([
      downloads.enqueue(betaDetail),
      downloads.enqueue(betaDetail),
    ]);

    expect((await settled(downloads, beta)).state, DownloadState.done);
    expect(fetcher.fetched, hasLength(1));
  });

  test('resuming while a download runs leaves it running', () async {
    fetcher.gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(betaDetail);
    await downloads
        .watch(beta)
        .firstWhere((d) => d?.state == DownloadState.running);

    await downloads.resume();

    expect((await downloads.watch(beta).first)?.state, DownloadState.running);
    fetcher.gate!.complete();
    expect((await settled(downloads, beta)).state, DownloadState.done);
  });

  test('removing cancels it and deletes its files', () async {
    final downloads = repo();
    await downloads.enqueue(betaDetail);
    await settled(downloads, beta);

    await downloads.remove(beta);

    expect(await downloads.watch(beta).first, isNull);
    expect(Directory(itemDir(beta)).existsSync(), false);
    expect(fetcher.cancelled, ['${account.value}/${beta.value}/']);
  });

  test('progress counts the part of the file fetched so far', () async {
    fetcher
      ..progress = [0.5]
      ..gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(alphaDetail);

    final inFlight = await downloads
        .watchInFlight(alpha)
        .firstWhere((bytes) => bytes > 0);
    final running = (await downloads.watch(alpha).first)!;
    // Half of the first file (100 of 300 bytes).
    expect(inFlight, 50);
    expect(running.bytesDone, 0);
    expect(running.fraction(inFlight: inFlight), closeTo(50 / 300, 0.001));

    fetcher.gate!.complete();
    final done = await settled(downloads, alpha);
    expect(await downloads.watchInFlight(alpha).first, 0);
    expect(done.bytesDone, done.bytesTotal);
    expect(done.fraction(), 1);
  });

  test('a failed fetch keeps its bytes, with no speed', () async {
    fetcher
      ..progress = [0.5]
      ..bytesPerSecond = 1000
      ..failing.addAll(['part1.mp3', 'part2.mp3']);
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await settled(downloads, alpha);

    expect(await downloads.watchInFlight(alpha).first, 50);
    expect(await downloads.watchSpeed(alpha).first, isNull);
  });

  test('speed is told while a file comes in', () async {
    fetcher
      ..progress = [0.5]
      ..bytesPerSecond = 1000
      ..gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(alphaDetail);

    expect(
      await downloads.watchSpeed(alpha).firstWhere((s) => s != null),
      1000,
    );
    fetcher.gate!.complete();
    await settled(downloads, alpha);
    expect(await downloads.watchSpeed(alpha).first, isNull);
  });

  test('pausing stops it where it is, resuming finishes it', () async {
    fetcher.gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state == DownloadState.running);

    await downloads.pause(alpha);
    fetcher.gate!.complete();
    fetcher.gate = null;
    final paused = await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state == DownloadState.paused);
    expect(paused!.filesDone, 0);
    expect(fetcher.paused, isEmpty, reason: 'the fetch took the pause');

    await downloads.resumeDownload(alpha);
    expect((await settled(downloads, alpha)).state, DownloadState.done);
  });

  test('a queued download paused is not started', () async {
    fetcher.gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await downloads.enqueue(betaDetail);
    await downloads.pause(beta);
    fetcher.gate!.complete();

    await settled(downloads, alpha);
    expect((await downloads.watch(beta).first)?.state, DownloadState.paused);
    expect(fetcher.fetched.map((f) => p.basename(f.path)), [
      'part1.mp3',
      'part2.mp3',
    ]);
  });

  test('pause all and resume all', () async {
    fetcher.gate = Completer<void>();
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await downloads.enqueue(betaDetail);

    await downloads.pauseAll();
    fetcher.gate!.complete();
    fetcher.gate = null;
    for (final id in [alpha, beta]) {
      await downloads
          .watch(id)
          .firstWhere((d) => d?.state == DownloadState.paused);
    }

    await downloads.resumeAll();
    expect((await settled(downloads, alpha)).state, DownloadState.done);
    expect((await settled(downloads, beta)).state, DownloadState.done);
  });

  test('on start, paused ones go on only when the setting says so', () async {
    for (final resumePaused in [false, true]) {
      await db.delete(db.downloads).go();
      fetcher.gate = Completer<void>();
      final downloads = repo(resumePaused: resumePaused);
      await downloads.enqueue(betaDetail);
      await downloads.pause(beta);
      fetcher.gate!.complete();
      fetcher.gate = null;
      await downloads
          .watch(beta)
          .firstWhere((d) => d?.state == DownloadState.paused);

      await downloads.resume();

      final state = resumePaused
          ? (await settled(downloads, beta)).state
          : (await downloads.watch(beta).first)!.state;
      expect(
        state,
        resumePaused ? DownloadState.done : DownloadState.paused,
        reason: 'resumePaused: $resumePaused',
      );
    }
  });

  test(
    'on start, failed ones are retried only when the setting says so',
    () async {
      for (final retryFailed in [false, true]) {
        await db.delete(db.downloads).go();
        fetcher.failures = 3;
        final downloads = repo(retryFailed: retryFailed);
        await downloads.enqueue(betaDetail);
        expect((await settled(downloads, beta)).state, DownloadState.failed);

        await downloads.resume();

        final state = retryFailed
            ? (await downloads
                      .watch(beta)
                      .firstWhere((d) => d?.state == DownloadState.done))!
                  .state
            : (await downloads.watch(beta).first)!.state;
        expect(
          state,
          retryFailed ? DownloadState.done : DownloadState.failed,
          reason: 'retryFailed: $retryFailed',
        );
      }
    },
  );

  test('a book that does not fit is not queued', () async {
    final downloads = repo(free: 299);

    await expectLater(
      downloads.enqueue(alphaDetail),
      throwsA(
        isA<NotEnoughSpace>()
            .having((e) => e.needed, 'needed', 300)
            .having((e) => e.free, 'free', 299),
      ),
    );
    expect(await downloads.watch(alpha).first, isNull);
  });

  test('a book still downloads when free space cannot be read', () async {
    final downloads = repo(
      freeBytes: (_) async => throw Exception('no storage channel'),
    );

    await downloads.enqueue(alphaDetail);

    expect((await settled(downloads, alpha)).state, DownloadState.done);
  });

  test('each file is named after its book for the notification', () async {
    final downloads = repo();
    await downloads.enqueue(betaDetail);
    await settled(downloads, beta);

    expect(fetcher.labels, [betaDetail.summary.title]);
  });

  test('a book of several files says in the notification which one is '
      'downloading, counting those already done', () async {
    final title = alphaDetail.summary.title;
    fetcher.failing.add('part2.mp3');
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await settled(downloads, alpha);
    fetcher
      ..failing.clear()
      ..labels.clear();

    await downloads.retry(alpha);
    await downloads
        .watch(alpha)
        .firstWhere((d) => d?.state == DownloadState.done);

    expect(fetcher.labels, ['File 2 of 2 · $title']);
  });

  test('removing all stops and deletes every download', () async {
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await downloads.enqueue(betaDetail);
    await settled(downloads, alpha);

    await downloads.removeAll();

    expect(await downloads.watchAll().first, isEmpty);
    expect(Directory(itemDir(alpha)).existsSync(), false);
    expect(Directory(itemDir(beta)).existsSync(), false);
  });

  test('removing all goes on past one that fails, then reports it', () async {
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await downloads.enqueue(betaDetail);
    await settled(downloads, alpha);
    await settled(downloads, beta);
    fetcher.throwOnCancel = const FetchException('busy');

    await expectLater(downloads.removeAll(), throwsA(isA<FetchException>()));

    expect(Directory(itemDir(alpha)).existsSync(), false);
    expect(Directory(itemDir(beta)).existsSync(), false);
  });

  test('a download running when the app stopped starts again', () async {
    final first = repo();
    await first.enqueue(betaDetail);
    await settled(first, beta);
    await first.dispose();
    // As if the app stopped halfway.
    await db
        .update(db.downloads)
        .write(const DownloadsCompanion(state: Value(DownloadState.running)));
    await db
        .update(db.downloadedFiles)
        .write(const DownloadedFilesCompanion(done: Value(false)));

    final restarted = repo();
    await restarted.resume();

    expect((await settled(restarted, beta)).state, DownloadState.done);
    expect(fetcher.fetched, hasLength(2));
  });

  group('from the notification,', () {
    Future<Download> inState(
      DownloadRepository downloads,
      ItemId item,
      DownloadState state,
    ) => downloads
        .watch(item)
        .firstWhere((d) => d?.state == state)
        .timeout(const Duration(seconds: 2))
        .then((d) => d!);

    String groupOf(ItemId item) => '${account.value}/${item.value}/';

    /// A row in [state] with nothing fetched, as a stopped app leaves it.
    Future<void> leftBehind(DownloadState state) async {
      final before = repo();
      await before.enqueue(betaDetail);
      await settled(before, beta);
      await before.dispose();
      await db
          .update(db.downloads)
          .write(DownloadsCompanion(state: Value(state)));
      await db
          .update(db.downloadedFiles)
          .write(const DownloadedFilesCompanion(done: Value(false)));
      fetcher.fetched.clear();
      fetcher.labels.clear();
    }

    test('pausing keeps it paused until it is resumed', () async {
      fetcher.throwOnce = const FetchPaused();
      final downloads = repo();
      await downloads.enqueue(betaDetail);

      await inState(downloads, beta, DownloadState.paused);
      await pumpEventQueue();
      expect(fetcher.labels, hasLength(1), reason: 'not fetched again');

      await downloads.resumeDownload(beta);
      await inState(downloads, beta, DownloadState.done);
    });

    test('pausing one lets the next in the queue go on', () async {
      fetcher.throwOnce = const FetchPaused();
      final downloads = repo();
      await downloads.enqueue(alphaDetail);
      await downloads.enqueue(betaDetail);

      await inState(downloads, beta, DownloadState.done);
      await inState(downloads, alpha, DownloadState.paused);
    });

    test('cancelling removes it, like cancelling in the app', () async {
      fetcher.throwOnce = const FetchCancelled();
      final downloads = repo();
      await downloads.enqueue(betaDetail);

      await downloads
          .watch(beta)
          .firstWhere((d) => d == null)
          .timeout(const Duration(seconds: 2));
      await pumpEventQueue();
      expect(fetcher.labels, hasLength(1), reason: 'not fetched again');
      expect(Directory(itemDir(beta)).existsSync(), false);
    });

    test('a cancel that was a pause the server could not keep, resumed right '
        'away in the app, does not remove it', () async {
      fetcher
        ..gate = Completer<void>()
        ..throwOnce = const FetchCancelled();
      final downloads = repo();
      await downloads.enqueue(betaDetail);
      await inState(downloads, beta, DownloadState.running);
      await pumpEventQueue();

      await downloads.pause(beta);
      fetcher.paused.clear();
      await downloads.resumeDownload(beta);
      fetcher.gate!.complete();

      await inState(downloads, beta, DownloadState.done);
    });

    test('cancelling a paused one removes it', () async {
      await leftBehind(DownloadState.paused);
      final downloads = repo();

      fetcher.change(groupOf(beta), FetchChange.cancelled);

      await downloads
          .watch(beta)
          .firstWhere((d) => d == null)
          .timeout(const Duration(seconds: 2));
      expect(Directory(itemDir(beta)).existsSync(), false);
    });

    test('resuming a paused one goes on with it', () async {
      await leftBehind(DownloadState.paused);
      final downloads = repo();

      fetcher.change(groupOf(beta), FetchChange.resumed);

      await inState(downloads, beta, DownloadState.done);
      expect(fetcher.fetched, hasLength(1));
    });

    test('one paused while the app was closed stays paused', () async {
      await leftBehind(DownloadState.running);
      fetcher.missed.add((group: groupOf(beta), change: FetchChange.paused));
      final downloads = repo();

      await downloads.resume();
      await pumpEventQueue();

      expect((await downloads.watch(beta).first)?.state, DownloadState.paused);
      expect(fetcher.fetched, isEmpty);
    });

    test('one cancelled while the app was closed is gone', () async {
      await leftBehind(DownloadState.running);
      fetcher.missed.add((group: groupOf(beta), change: FetchChange.cancelled));
      final downloads = repo();

      await downloads.resume();
      await pumpEventQueue();

      expect(await downloads.watch(beta).first, isNull);
      expect(fetcher.fetched, isEmpty);
    });

    test('changes of another account or an unknown item do nothing', () async {
      await leftBehind(DownloadState.paused);
      final downloads = repo();

      fetcher
        ..change('someone else/${beta.value}/', FetchChange.cancelled)
        ..change('${account.value}/gone/', FetchChange.resumed);
      await pumpEventQueue();

      expect((await downloads.watch(beta).first)?.state, DownloadState.paused);
      expect(fetcher.fetched, isEmpty);
    });
  });

  test('every downloaded part is local, by track index', () async {
    final downloads = repo();
    expect(await downloads.localTracks(alphaDetail), isEmpty);

    await downloads.enqueue(alphaDetail);
    await settled(downloads, alpha);

    expect(await downloads.localTracks(alphaDetail), {
      1: Uri.file(p.join(itemDir(alpha), 'part1.mp3')),
      2: Uri.file(p.join(itemDir(alpha), 'part2.mp3')),
    });
  });

  test('parts are local before the whole item is', () async {
    fetcher.failing.add('part2.mp3');
    final downloads = repo();

    await downloads.enqueue(alphaDetail);
    expect((await settled(downloads, alpha)).state, DownloadState.failed);

    expect(await downloads.localTracks(alphaDetail), {
      1: Uri.file(p.join(itemDir(alpha), 'part1.mp3')),
    });
  });

  test('a deleted file is not local', () async {
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await settled(downloads, alpha);

    File(p.join(itemDir(alpha), 'part2.mp3')).deleteSync();

    expect((await downloads.localTracks(alphaDetail)).keys, [1]);
  });

  test('files that no longer match the tracks are not used', () async {
    final downloads = repo();
    await downloads.enqueue(alphaDetail);
    await settled(downloads, alpha);

    final changed = (alphaDetail as BookDetail).copyWith(
      tracks: [track(1, Duration.zero, const Duration(hours: 1))],
    );

    expect(await downloads.localTracks(changed), isEmpty);
  });
}

/// Hands out a new token on every header request, like a backend that
/// renews them.
class _RotatingBackend extends MemoryBackend {
  _RotatingBackend(super.seed);

  var _tokens = 0;

  @override
  AuthApi get auth => _RotatingAuth(this, super.auth);
}

class _RotatingAuth implements AuthApi {
  _RotatingAuth(this._backend, this._inner);

  final _RotatingBackend _backend;
  final AuthApi _inner;

  @override
  User get currentUser => _inner.currentUser;

  @override
  Future<User> refreshUser() => _inner.refreshUser();

  @override
  Future<Map<String, String>> requestHeaders() async {
    await _inner.requestHeaders();
    return {'Authorization': 'Bearer token-${++_backend._tokens}'};
  }

  @override
  Future<void> logout() => _inner.logout();
}
