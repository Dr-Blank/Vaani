import 'dart:async';

import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:synchronized/synchronized.dart';
import 'package:uuid/uuid.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/item_media.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('PlaybackRepository');

/// Playback sessions of one account. A downloaded item plays from its files
/// in a local session; anything else streams in a server session.
///
/// Every session is also kept on the device. When the server can't take a
/// report, or the session is local, it is uploaded later as an offline
/// session under the same id: the server updates a session it already knows
/// and its listening time is the running total, so sending again is safe.
class PlaybackRepository {
  PlaybackRepository(
    this._db,
    this._account,
    this._backend,
    this._progress,
    this._downloads, {
    bool Function()? isOffline,
    DateTime Function()? clock,
    String Function()? newId,
  }) : _isOffline = isOffline ?? (() => false),
       _now = clock ?? DateTime.now,
       _newId = newId ?? const Uuid().v4;

  final VaaniDatabase _db;
  final AccountId _account;
  final BackendSource _backend;
  final ProgressRepository _progress;
  final DownloadRepository _downloads;

  /// True while the backend is known to fail opening, so starting a server
  /// session would only wait for it to give up.
  final bool Function() _isOffline;
  final DateTime Function() _now;
  final String Function() _newId;

  /// Reports for one session must reach the server in order.
  final _sessionLocks = <SessionId, Lock>{};
  final _uploadLock = Lock();

  /// Sessions started here and not closed yet.
  final _open = <SessionId>{};

  /// Server sessions the server no longer has, e.g. after it restarted.
  /// They are reported like local ones, through the offline upload.
  final _dropped = <SessionId>{};

  Lock _lock(SessionId id) => _sessionLocks[id] ??= Lock();

  /// Starts playing [item], or [episode] of a podcast. Downloaded parts play
  /// from their files:
  /// - every part downloaded: a local session, without asking the server;
  /// - some parts, online: a server session, downloaded parts from files;
  /// - some parts, while the backend is failing: a local session of the
  ///   downloaded parts, if the one to resume in is among them.
  Future<PlaybackSession> start(
    ItemDetail item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) async {
    final id = item.summary.id;
    final media = item.media(episode);
    final local = await _downloads.localTracks(item, episode: episode);
    final resume = await _resumePosition(id, episode);
    final playLocally =
        local.isNotEmpty &&
        (local.length == media.tracks.length ||
            (_isOffline() &&
                media.tracks.any(
                  (t) =>
                      local.containsKey(t.index) &&
                      resume >= t.startOffset &&
                      resume < t.startOffset + t.duration,
                )));
    final PlaybackSession session;
    if (playLocally) {
      session = PlaybackSession(
        id: SessionId(_newId()),
        itemId: id,
        episodeId: episode,
        tracks: [
          for (final track in media.tracks)
            if (local[track.index] case final uri?)
              PlayableTrack(
                index: track.index,
                uri: uri,
                startOffset: track.startOffset,
                duration: track.duration,
                mimeType: track.mimeType,
              ),
        ],
        chapters: media.chapters,
        startPosition: resume,
        playMethod: PlayMethod.local,
      );
    } else {
      final remote = await (await _backend()).playback.start(
        id,
        episode: episode,
        client: client,
      );
      session = remote.copyWith(
        tracks: [
          for (final track in remote.tracks)
            if (local[track.index] case final uri?)
              track.copyWith(uri: uri, headers: const {})
            else
              track,
        ],
      );
    }
    final now = _now();
    await _write(
      ListeningSession(
        id: session.id,
        itemId: id,
        episodeId: episode,
        displayTitle: media.title,
        displayAuthor: item.summary.authors.map((a) => a.name).join(', '),
        duration: media.duration,
        startPosition: session.startPosition,
        currentPosition: session.startPosition,
        timeListening: Duration.zero,
        startedAt: now,
        updatedAt: now,
        playMethod: session.playMethod,
        deviceName: client.model,
      ),
      pending: false,
    );
    _open.add(session.id);
    _logger.info(
      'Session ${session.id.value} started for ${id.value}'
      '${episode == null ? '' : ' episode ${episode.value}'} at '
      '${session.startPosition}, ${session.playMethod.name}, '
      '${local.length} of ${media.tracks.length} tracks downloaded',
    );
    return session;
  }

  Future<Duration> _resumePosition(ItemId item, EpisodeId? episode) async {
    final progress = await _progress.get(item, episode: episode);
    return progress == null || progress.isFinished
        ? Duration.zero
        : progress.position;
  }

  /// Reports where playback is and how long was listened since the last
  /// report.
  Future<void> sync(
    SessionId id, {
    required Duration position,
    required Duration timeListened,
  }) => _report(id, position, timeListened, closing: false);

  /// Ends the session with a last report.
  Future<void> close(
    SessionId id, {
    required Duration position,
    required Duration timeListened,
  }) async {
    _logger.info(
      'Closing session ${id.value} at $position, listened $timeListened',
    );
    await _report(id, position, timeListened, closing: true);
    _open.remove(id);
    _dropped.remove(id);
    _sessionLocks.remove(id);
  }

  /// Forgets a session that should leave no trace in progress or history,
  /// e.g. a few seconds played while browsing. Nothing is sent: ABS can't
  /// close a session without taking a position, and drops it on its own.
  /// Meant for a session nothing was sent for yet: what was sent stays.
  Future<void> discard(SessionId id) => _lock(id).synchronized(() async {
    _logger.info('Discarding session ${id.value}');
    await _delete(id);
    _open.remove(id);
    _dropped.remove(id);
    _sessionLocks.remove(id);
  });

  Future<void> _report(
    SessionId id,
    Duration position,
    Duration timeListened, {
    required bool closing,
  }) => _lock(id).synchronized(() async {
    final row = await _row(id);
    if (row == null) {
      _logger.warning('No local record of session ${id.value}');
      throw NotFoundException('session ${id.value}');
    }
    final session = row.session.copyWith(
      currentPosition: position,
      timeListening: row.session.timeListening + timeListened,
      updatedAt: _now(),
    );
    final pending =
        row.pending ||
        session.playMethod == PlayMethod.local ||
        _dropped.contains(id) ||
        !await _reportLive(id, position, timeListened, closing);
    await _progress.savePosition(
      session.itemId,
      session.episodeId,
      position: position,
      duration: session.duration,
      pending: pending,
    );
    if (closing && !pending) {
      await _delete(id);
      return;
    }
    await _write(session, pending: pending);
    if (pending) uploadInBackground();
  });

  /// False when the server could not take the report; it then goes out with
  /// the offline upload.
  Future<bool> _reportLive(
    SessionId id,
    Duration position,
    Duration timeListened,
    bool closing,
  ) async {
    try {
      final playback = (await _backend()).playback;
      await (closing ? playback.close : playback.sync)(
        id,
        position: position,
        timeListened: timeListened,
      );
      return true;
    } on NotFoundException catch (e) {
      _logger.warning(
        'Server no longer has session ${id.value}; reporting it offline',
        e,
      );
      _dropped.add(id);
      return false;
    } on Exception catch (e) {
      _logger.info('Session report failed; queued for upload', e);
      return false;
    }
  }

  /// Like [uploadPending], but failures are only logged: the next upload
  /// retries.
  void uploadInBackground() {
    uploadPending().catchError((Object e, StackTrace st) {
      _logger.info('Session upload failed; will retry', e, st);
    });
  }

  /// Sends sessions the server hasn't got yet. Closed sessions are then
  /// forgotten.
  Future<void> uploadPending() => _uploadLock.synchronized(() async {
    final pending =
        await (_db.select(_db.localSessions)..where(
              (s) =>
                  s.accountId.equals(_account.value) & s.pending.equals(true),
            ))
            .map((row) => row.session)
            .get();
    if (pending.isNotEmpty) {
      _logger.info('Uploading ${pending.length} offline sessions');
      try {
        await (await _backend()).playback.syncOffline(pending);
      } on UnsupportedException catch (e) {
        // Positions still reach the server as progress; listening time can't.
        _logger.warning('Server takes no offline sessions; dropping them', e);
      }
    }
    await _db.transaction(() async {
      for (final sent in pending) {
        final row = await _row(sent.id);
        // A report that came in while uploading goes out next time.
        if (row == null || row.session != sent) continue;
        if (_open.contains(sent.id)) {
          await _write(sent, pending: false);
        } else {
          await _delete(sent.id);
        }
      }
      // Sessions the server has in full that were never closed here, e.g.
      // when the app was killed while playing.
      await (_db.delete(_db.localSessions)..where(
            (s) =>
                s.accountId.equals(_account.value) &
                s.pending.equals(false) &
                s.id.isNotIn(_open.map((id) => id.value)),
          ))
          .go();
    });
  });

  Future<SessionRow?> _row(SessionId id) =>
      (_db.select(_db.localSessions)..where(
            (s) => s.accountId.equals(_account.value) & s.id.equals(id.value),
          ))
          .getSingleOrNull();

  Future<void> _write(ListeningSession session, {required bool pending}) => _db
      .into(_db.localSessions)
      .insertOnConflictUpdate(
        LocalSessionsCompanion.insert(
          accountId: _account.value,
          id: session.id.value,
          session: session,
          pending: pending,
        ),
      );

  Future<void> _delete(SessionId id) =>
      (_db.delete(_db.localSessions)..where(
            (s) => s.accountId.equals(_account.value) & s.id.equals(id.value),
          ))
          .go();
}
