import 'dart:async';

import 'package:logging/logging.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani/features/player/core/audiobook_player.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('PlaybackReporter');

/// When and what the reporter reports, read at each report so a changed
/// setting applies at once.
typedef ReportingSettings = ({
  /// Read when playback starts, so a change applies from the next play.
  Duration interval,

  /// Reports smaller than this wait for the next one.
  Duration minimumListened,

  /// Below this position nothing is kept, unless listened this long: the
  /// user may only be browsing.
  Duration? minimumPosition,

  /// Closer to the end than this marks the item finished.
  Duration markFinishedWhenLeft,
});

/// Reports what the player plays to its session: every [ReportingSettings.
/// interval] while playing, on pause, and a last time when the item is
/// unloaded.
class PlaybackReporter {
  PlaybackReporter(
    this._player,
    this._playback,
    this._progress, {
    required this._settings,
    this._onFinishedUnloaded,
    Stopwatch Function()? stopwatch,
  }) : _listening = (stopwatch ?? Stopwatch.new)() {
    _player.addUnloadHandler(_unloaded);
    if (_player.playing) _playing();
    _subscription = _player.playerStateStream
        .map((state) => state.playing)
        .distinct()
        .listen((playing) => playing ? _playing() : _paused());
  }

  final AudiobookPlayer _player;
  final PlaybackRepository _playback;
  final ProgressRepository _progress;
  final ReportingSettings Function() _settings;
  final Future<void> Function(NowPlaying finished)? _onFinishedUnloaded;
  late final StreamSubscription<bool> _subscription;

  /// Time listened since the last report; runs while playing.
  final Stopwatch _listening;
  Timer? _timer;

  /// Of the session being played: reports sent, time reported, finished.
  SessionId? _session;
  var _reported = false;
  var _listenedInSession = Duration.zero;
  var _finished = false;
  Future<void>? _finishing;

  void _track(NowPlaying playing) {
    if (_session == playing.session.id) return;
    _session = playing.session.id;
    _reported = false;
    _listenedInSession = Duration.zero;
    _finished = false;
    _finishing = null;
  }

  void _playing() {
    _listening.start();
    _timer ??= Timer.periodic(_settings().interval, (_) => report());
  }

  void _paused() {
    _listening.stop();
    _timer?.cancel();
    _timer = null;
    unawaited(report());
  }

  /// True while the position is below the minimum and not enough was
  /// listened to count anyway.
  bool _browsing(Duration position) {
    final minimum = _settings().minimumPosition;
    if (minimum == null || _reported) return false;
    return position < minimum &&
        _listenedInSession + _listening.elapsed < minimum;
  }

  /// Sends where playback is, if there is enough to tell.
  Future<void> report() async {
    final playing = _player.current;
    if (playing == null) return;
    _track(playing);
    final position = _player.positionInBook;
    final settings = _settings();
    if (_browsing(position)) {
      _logger.fine('Not reporting $position: below the minimum position');
      return;
    }
    final nearEnd =
        playing.duration > Duration.zero &&
        position >= playing.duration - settings.markFinishedWhenLeft;
    final listened = _listening.elapsed;
    if (listened < settings.minimumListened && !(nearEnd && !_finished)) {
      return;
    }
    _listening.reset();
    _listenedInSession += listened;
    // Claimed before any await: a timer tick and a pause can report at once.
    final finishNow = nearEnd && !_finished;
    if (finishNow) _finished = true;
    final sending = _send(playing, position, listened, finish: finishNow);
    // Unloading waits for a finish, to know whether it was kept.
    if (finishNow) _finishing = sending;
    await sending;
  }

  Future<void> _send(
    NowPlaying playing,
    Duration position,
    Duration listened, {
    required bool finish,
  }) async {
    try {
      await _playback.sync(
        playing.session.id,
        position: position,
        timeListened: listened,
      );
      // A slow one may land after the next item started.
      if (_session == playing.session.id) _reported = true;
    } on Exception catch (e, st) {
      // e.g. the session was already closed: nothing left to report to.
      _logger.warning('Could not report playback', e, st);
    }
    if (finish) await _markFinished(playing);
  }

  Future<void> _markFinished(NowPlaying playing) async {
    try {
      final previous = await _progress.get(
        playing.itemId,
        episode: playing.episodeId,
      );
      await _progress.save(
        Progress.played(
          itemId: playing.itemId,
          episodeId: playing.episodeId,
          position: playing.duration,
          duration: playing.duration,
          at: DateTime.now(),
          previous: previous,
        ),
      );
      _logger.info('Marked ${playing.itemId.value} finished');
    } on Exception catch (e, st) {
      // Tried again on the next report.
      if (_session == playing.session.id) _finished = false;
      _logger.warning('Could not mark ${playing.itemId.value} finished', e, st);
    }
  }

  Future<void> _unloaded(NowPlaying unloaded, Duration position) async {
    _track(unloaded);
    _timer?.cancel();
    _timer = null;
    final listened = _listening.elapsed;
    _listening
      ..stop()
      ..reset();
    // Counted before the browse check: it may be all that was listened.
    _listenedInSession += listened;
    final id = unloaded.session.id;
    try {
      if (_browsing(position)) {
        _logger.info('Discarding session ${id.value}: only browsed');
        await _playback.discard(id);
      } else {
        await _playback.close(id, position: position, timeListened: listened);
      }
    } on Exception catch (e, st) {
      _logger.warning('Could not close session ${id.value}', e, st);
    }
    await _finishing;
    _finishing = null;
    final finished = _finished;
    _session = null;
    if (finished) await _onFinishedUnloaded?.call(unloaded);
  }

  /// Stops reporting. The session stays open: closing it is for unloading.
  Future<void> dispose() async {
    _player.removeUnloadHandler(_unloaded);
    _timer?.cancel();
    await _subscription.cancel();
  }
}
