import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani/features/playback_reporting/core/playback_reporter.dart';
import 'package:vaani/features/player/core/audiobook_player.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _sec = Duration(seconds: 1);
const _session = SessionId('s1');

final _playing = NowPlaying(
  item: const BookDetail(
    book: BookSummary(
      id: ItemId('b'),
      libraryId: LibraryId('l'),
      title: 'Dune',
      duration: Duration(minutes: 10),
    ),
  ),
  session: const PlaybackSession(
    id: _session,
    itemId: ItemId('b'),
    tracks: [],
    startPosition: Duration.zero,
    playMethod: PlayMethod.directPlay,
  ),
);

/// Elapsed time the test sets by hand.
class _Stopwatch implements Stopwatch {
  @override
  Duration elapsed = Duration.zero;
  var running = false;

  @override
  void start() => running = true;
  @override
  void stop() => running = false;
  @override
  void reset() => elapsed = Duration.zero;
  @override
  bool get isRunning => running;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Player implements AudiobookPlayer {
  final states = StreamController<PlayerState>.broadcast();
  final handlers = <UnloadHandler>[];

  @override
  NowPlaying? current = _playing;
  @override
  Duration positionInBook = Duration.zero;
  @override
  bool playing = false;
  @override
  Stream<PlayerState> get playerStateStream => states.stream;

  @override
  void addUnloadHandler(UnloadHandler handler) => handlers.add(handler);
  @override
  void removeUnloadHandler(UnloadHandler handler) => handlers.remove(handler);

  Future<void> setPlaying(bool value) async {
    playing = value;
    states.add(PlayerState(value, ProcessingState.ready));
    await pumpEventQueue();
  }

  Future<void> unload() async {
    for (final h in [...handlers]) {
      await h(current!, positionInBook);
    }
    current = null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Playback implements PlaybackRepository {
  final calls = <String>[];

  /// While set, syncs wait for it, as on a slow network.
  Completer<void>? syncGate;

  @override
  Future<void> sync(
    SessionId id, {
    required Duration position,
    required Duration timeListened,
  }) async {
    await syncGate?.future;
    calls.add('sync ${position.inSeconds}s +${timeListened.inSeconds}s');
  }

  @override
  Future<void> close(
    SessionId id, {
    required Duration position,
    required Duration timeListened,
  }) async =>
      calls.add('close ${position.inSeconds}s +${timeListened.inSeconds}s');

  @override
  Future<void> discard(SessionId id) async => calls.add('discard');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Progress implements ProgressRepository {
  final saved = <Progress>[];

  @override
  Future<Progress?> get(ItemId item, {EpisodeId? episode}) async => null;

  /// The next save throws, as a full disk would.
  var failNext = false;

  /// While set, saves wait for it.
  Completer<void>? saveGate;

  @override
  Future<void> save(Progress progress) async {
    await saveGate?.future;
    if (failNext) {
      failNext = false;
      throw Exception('disk full');
    }
    saved.add(progress);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Player player;
  late _Playback playback;
  late _Progress progress;
  late _Stopwatch listening;
  late List<NowPlaying> finishedUnloaded;

  setUp(() {
    player = _Player();
    playback = _Playback();
    progress = _Progress();
    listening = _Stopwatch();
    finishedUnloaded = [];
  });

  PlaybackReporter reporter({
    Duration? minimumPosition = const Duration(seconds: 10),
  }) {
    final r = PlaybackReporter(
      player,
      playback,
      progress,
      settings: () => (
        interval: const Duration(hours: 1),
        minimumListened: _sec,
        minimumPosition: minimumPosition,
        markFinishedWhenLeft: _sec * 15,
      ),
      onFinishedUnloaded: (p) async => finishedUnloaded.add(p),
      stopwatch: () => listening,
    );
    addTearDown(r.dispose);
    return r;
  }

  test('pausing before the minimum position reports nothing and does not '
      'throw', () async {
    reporter();
    await player.setPlaying(true);
    listening.elapsed = _sec * 7;
    player.positionInBook = _sec * 7;

    await player.setPlaying(false);

    expect(playback.calls, isEmpty);
  });

  test('pausing reports the position and the time listened since the last '
      'report', () async {
    reporter();
    await player.setPlaying(true);
    listening.elapsed = _sec * 20;
    player.positionInBook = _sec * 80;

    await player.setPlaying(false);

    expect(playback.calls, ['sync 80s +20s']);
    expect(listening.elapsed, Duration.zero);
  });

  test('listened long enough counts even below the minimum position', () async {
    reporter();
    await player.setPlaying(true);
    listening.elapsed = _sec * 12;
    player.positionInBook = _sec * 5;

    await player.setPlaying(false);

    expect(playback.calls, ['sync 5s +12s']);
  });

  test(
    'unloading after a report closes the session where it stopped',
    () async {
      final r = reporter();
      player.positionInBook = _sec * 80;
      listening.elapsed = _sec * 20;
      await r.report();
      listening.elapsed = _sec * 3;
      player.positionInBook = _sec * 83;

      await player.unload();

      expect(playback.calls.last, 'close 83s +3s');
    },
  );

  test('unloading a session only browsed discards it', () async {
    reporter();
    player.positionInBook = _sec * 4;
    listening.elapsed = _sec * 4;

    await player.unload();

    expect(playback.calls, ['discard']);
  });

  test('near the end marks the item finished once, and its unload is '
      'announced', () async {
    final r = reporter();
    player.positionInBook = const Duration(minutes: 9, seconds: 50);
    listening.elapsed = _sec * 30;

    await r.report();
    listening.elapsed = _sec * 2;
    await r.report();
    await player.unload();

    expect(progress.saved, hasLength(1));
    expect(progress.saved.single.isFinished, true);
    expect(finishedUnloaded, [_playing]);
  });

  test('unloading below the minimum position after listening long enough, '
      'with no report yet, closes instead of discarding', () async {
    reporter();
    player.positionInBook = _sec * 5;
    listening.elapsed = _sec * 12;

    await player.unload();

    expect(playback.calls, ['close 5s +12s']);
  });

  test(
    'two reports at once near the end mark the item finished once',
    () async {
      final r = reporter();
      player.positionInBook = const Duration(minutes: 9, seconds: 50);
      listening.elapsed = _sec * 30;

      await Future.wait([r.report(), r.report()]);

      expect(progress.saved, hasLength(1));
    },
  );

  test('a failed finish is tried again on the next report', () async {
    final r = reporter();
    player.positionInBook = const Duration(minutes: 9, seconds: 50);
    listening.elapsed = _sec * 30;
    progress.failNext = true;

    await r.report();
    listening.elapsed = _sec * 2;
    await r.report();

    expect(progress.saved, hasLength(1));
  });

  test('a slow report of the last item does not count for the next one, '
      'which is still discarded when only browsed', () async {
    final r = reporter();
    player.positionInBook = _sec * 80;
    listening.elapsed = _sec * 20;
    playback.syncGate = Completer();
    final slow = r.report();
    await player.unload();
    player.current = NowPlaying(
      item: _playing.item,
      session: const PlaybackSession(
        id: SessionId('s2'),
        itemId: ItemId('b'),
        tracks: [],
        startPosition: Duration.zero,
        playMethod: PlayMethod.directPlay,
      ),
    );
    player.positionInBook = _sec * 2;
    listening.elapsed = _sec * 2;
    await r.report();

    playback.syncGate!.complete();
    await slow;
    await player.unload();

    expect(playback.calls.last, 'discard');
  });

  test('unloading while the finish is saved waits for it, and keeps the '
      'download when the save fails', () async {
    final r = reporter();
    player.positionInBook = const Duration(minutes: 9, seconds: 50);
    listening.elapsed = _sec * 30;
    progress
      ..saveGate = Completer()
      ..failNext = true;
    final finishing = r.report();
    await pumpEventQueue();

    final unloading = player.unload();
    progress.saveGate!.complete();
    await Future.wait([finishing, unloading]);

    expect(finishedUnloaded, isEmpty);
  });

  test('without a minimum position the first report goes out', () async {
    final r = reporter(minimumPosition: null);
    player.positionInBook = _sec * 2;
    listening.elapsed = _sec * 2;

    await r.report();

    expect(playback.calls, ['sync 2s +2s']);
  });
}
