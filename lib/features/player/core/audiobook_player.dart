/// Plays one item, whose audio may be split over several tracks, through
/// one just_audio player. Positions in and out are within the whole item.
library;

import 'dart:async';

import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:logging/logging.dart';
import 'package:synchronized/synchronized.dart';
import 'package:vaani/features/player/core/now_playing.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart';
import 'package:vaani_domain/vaani_domain.dart';

export 'now_playing.dart';

final _logger = Logger('AudiobookPlayer');

/// Called with what is about to be unloaded and where it stopped.
typedef UnloadHandler = Future<void> Function(
  NowPlaying unloaded,
  Duration position,
);

/// The session has no track the player can start from.
class NothingToPlay implements Exception {
  const NothingToPlay(this.item);

  final ItemId item;

  @override
  String toString() => 'NothingToPlay: no playable track for ${item.value}';
}

class AudiobookPlayer extends AudioPlayer {
  AudiobookPlayer({NotificationSettings Function()? notificationSettings})
    : _notificationSettings =
          notificationSettings ??
          (() => loadOrCreateAppSettings().notificationSettings);

  final NotificationSettings Function() _notificationSettings;

  NowPlaying? _current;

  /// The item loaded, if any. Set with [open].
  NowPlaying? get current => _current;

  final _currentChanges = StreamController<NowPlaying?>.broadcast();

  /// Emits [current] each time [open] changes it.
  Stream<NowPlaying?> get currentStream => _currentChanges.stream;

  /// The tracks queued now, in order: see [playableRun].
  List<PlayableTrack> _queued = const [];

  final _unloadHandlers = <UnloadHandler>[];

  /// [handler] runs, and is waited for, before an item is unloaded.
  void addUnloadHandler(UnloadHandler handler) => _unloadHandlers.add(handler);

  void removeUnloadHandler(UnloadHandler handler) =>
      _unloadHandlers.remove(handler);

  final _opening = Lock();

  /// Loads [next] to play from [initialPosition], or its session's start;
  /// null unloads. Positions at the very end start over. [artUri] is shown
  /// in the media notification and must be a local file: the system fetches
  /// it without auth. Throws, with nothing loaded, when [next] can't play.
  /// Calls run one after another, in order.
  Future<void> open(
    NowPlaying? next, {
    Duration? initialPosition,
    Uri? artUri,
    bool preload = true,
  }) => _opening.synchronized(
    () => _open(
      next,
      initialPosition: initialPosition,
      artUri: artUri,
      preload: preload,
    ),
  );

  Future<void> _open(
    NowPlaying? next, {
    required Duration? initialPosition,
    required Uri? artUri,
    required bool preload,
  }) async {
    if (_current case final previous?) {
      final position = positionInBook;
      for (final handler in [..._unloadHandlers]) {
        try {
          await handler(previous, position);
        } on Object catch (e, st) {
          _logger.warning('Unload handler failed', e, st);
        }
      }
    }
    // Cleared before stopping: the pause that stop() causes must not be
    // reported to the session the handlers just closed.
    _current = null;
    _queued = const [];
    await stop();
    _current = next;
    if (next == null) {
      _currentChanges.add(null);
      _logger.info('Unloaded');
      return;
    }
    var start = initialPosition ?? next.session.startPosition;
    if (next.duration > Duration.zero &&
        start >= next.duration - const Duration(seconds: 1)) {
      start = Duration.zero;
    }
    _queued = playableRun(next.session.tracks, start);
    if (_queued.isEmpty) {
      // Kept loaded, its unload would save position 0 over where it was.
      _current = null;
      _currentChanges.add(null);
      throw NothingToPlay(next.itemId);
    }
    _currentChanges.add(next);
    final at = locateInRun(_queued, start);
    final settings = _notificationSettings();
    _logger.info(
      'Loading ${next.itemId.value} at $start, '
      '${_queued.length} of ${next.session.tracks.length} tracks',
    );
    try {
      await setAudioSource(
        ConcatenatingAudioSource(
          useLazyPreparation: true,
          children: [
            for (final track in _queued)
              AudioSource.uri(
                track.uri,
                headers: track.headers.isEmpty ? null : track.headers,
                tag: MediaItem(
                  id: '${next.itemId.value}#${track.index}',
                  title: settings.primaryTitle.formatNotificationTitle(next),
                  album: settings.secondaryTitle.formatNotificationTitle(next),
                  artUri: artUri,
                ),
              ),
          ],
        ),
        initialIndex: at.index,
        initialPosition: at.offset,
        preload: preload,
      );
    } on Object catch (e, st) {
      _logger.severe('Could not load ${next.itemId.value}', e, st);
      // Nothing plays, so nothing must be reported for it.
      _current = null;
      _queued = const [];
      _currentChanges.add(null);
      rethrow;
    }
  }

  Future<void> togglePlayPause() => playing ? pause() : play();

  /// Seeks within the whole item, or within track [index] when given (as
  /// skipping to the next or previous track does). Outside the queued
  /// tracks it stops at their nearest end.
  @override
  Future<void> seek(Duration? positionInBook, {int? index}) async {
    if (_queued.isEmpty || positionInBook == null) return;
    final at = seekTarget(_queued, positionInBook, index: index);
    return super.seek(at.offset, index: at.index);
  }

  Duration _offsetOfCurrentTrack() {
    if (_queued.isEmpty) return Duration.zero;
    final index = (currentIndex ?? 0).clamp(0, _queued.length - 1);
    return _queued[index].startOffset;
  }

  /// The position within the whole item.
  Duration get positionInBook =>
      _queued.isEmpty ? Duration.zero : position + _offsetOfCurrentTrack();

  Duration get bufferedPositionInBook => _queued.isEmpty
      ? Duration.zero
      : bufferedPosition + _offsetOfCurrentTrack();

  @override
  Stream<Duration> get positionStream => super.positionStream.map(
    (p) => _queued.isEmpty ? Duration.zero : p + _offsetOfCurrentTrack(),
  );

  @override
  Stream<Duration> get bufferedPositionStream =>
      super.bufferedPositionStream.map(
        (p) => _queued.isEmpty ? Duration.zero : p + _offsetOfCurrentTrack(),
      );

  /// Like [positionStream], at most twice a second.
  Stream<Duration> get slowPositionStream => createPositionStream(
    steps: 100,
    minPeriod: const Duration(milliseconds: 500),
    maxPeriod: const Duration(seconds: 1),
  ).map((p) => _queued.isEmpty ? Duration.zero : p + _offsetOfCurrentTrack());

  Chapter? get currentChapter => _current?.chapterAt(positionInBook);

  @override
  Future<void> dispose() async {
    await _currentChanges.close();
    return super.dispose();
  }
}

extension FormatNotificationTitle on String {
  /// Fills `$bookTitle`, `$author` and the other [NotificationTitleType]
  /// names with [playing]'s details; unknown names stay as they are.
  String formatNotificationTitle(NowPlaying playing) =>
      replaceAllMapped(RegExp(r'\$(\w+)'), (match) {
        final type = NotificationTitleType.values
            .where((t) => t.name == match.group(1))
            .firstOrNull;
        return type?.extractFrom(playing) ?? match.group(0) ?? '';
      });
}

extension NotificationTitleUtils on NotificationTitleType {
  String? extractFrom(NowPlaying playing) {
    final summary = playing.summary;
    final item = playing.item;
    return switch (this) {
      NotificationTitleType.bookTitle => playing.media.title,
      // Chapter titles need the position; the notification is set once.
      NotificationTitleType.chapterTitle => playing.media.title,
      NotificationTitleType.author =>
        summary.authors.map((a) => a.name).join(', '),
      NotificationTitleType.narrator => switch (summary) {
        BookSummary(:final narrators) => narrators.join(', '),
        _ => null,
      },
      NotificationTitleType.series => switch (summary) {
        BookSummary(:final series) =>
          series
              .map(
                (s) => s.sequence == null ? s.name : '${s.name} #${s.sequence}',
              )
              .join(', '),
        _ => null,
      },
      NotificationTitleType.subtitle => switch (summary) {
        BookSummary(:final subtitle) => subtitle,
        _ => null,
      },
      NotificationTitleType.year => switch (item) {
        BookDetail(:final publishedYear) => publishedYear,
        _ => null,
      },
    };
  }
}
