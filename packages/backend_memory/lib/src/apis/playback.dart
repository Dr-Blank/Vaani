part of '../memory_backend.dart';

final class _OpenSession {
  _OpenSession({
    required this.item,
    required this.episode,
    required this.title,
    required this.author,
    required this.duration,
    required this.start,
    required this.startedAt,
  }) : position = start;

  final ItemId item;
  final EpisodeId? episode;
  final String title;
  final String? author;
  final Duration duration;
  final Duration start;
  final DateTime startedAt;
  Duration position;
  Duration listened = Duration.zero;
}

final class _ProgressApi implements ProgressApi {
  _ProgressApi(this._b);
  final MemoryBackend _b;

  @override
  Future<List<Progress>> all() => _b._call(() => _b._progress.values.toList());

  @override
  Future<Progress?> get(ItemId item, {EpisodeId? episode}) =>
      _b._call(() => _b._progress[MemoryBackend._key(item, episode)]);

  @override
  Future<void> update(Progress progress) => _b._call(() => _save(progress));

  void _save(Progress progress) {
    _b._item(progress.itemId);
    _b._progress[MemoryBackend._key(progress.itemId, progress.episodeId)] =
        progress;
    _b._emit(ProgressChanged(progress));
  }

  /// All or nothing: an unknown item fails the batch before any write.
  @override
  Future<void> updateAll(List<Progress> progress) => _b._call(() {
    for (final p in progress) {
      _b._item(p.itemId);
    }
    progress.forEach(_save);
  });

  @override
  Future<void> hideFromContinueListening(ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        _b._need(Capability.hideFromContinueListening);
        final key = MemoryBackend._key(item, episode);
        final progress = _b._progress[key];
        if (progress == null) {
          throw NotFoundException('no progress for ${item.value}');
        }
        final hidden = progress.copyWith(hideFromContinueListening: true);
        _b._progress[key] = hidden;
        _b._emit(ProgressChanged(hidden));
      });
}

final class _Playback implements PlaybackApi {
  _Playback(this._b);
  final MemoryBackend _b;

  Uri _trackUri(String owner, int position, int index) {
    final uris = _b._trackUris[owner];
    if (uris != null && position < uris.length) return uris[position];
    return Uri(scheme: 'memory', path: '$owner/track/$index');
  }

  @override
  Future<PlaybackSession> start(
    ItemId item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) => _b._call(() {
    final detail = _b._item(item);
    final Episode? ep;
    final List<TrackInfo> tracks;
    final List<Chapter> chapters;
    switch (detail) {
      case BookDetail():
        ep = null;
        tracks = detail.tracks;
        chapters = detail.chapters;
      case PodcastDetail():
        if (episode == null) {
          throw const NotFoundException('podcast needs an episode');
        }
        ep = _b._episode(detail, episode);
        tracks = [?ep.track];
        chapters = ep.chapters;
    }
    if (tracks.isEmpty) throw NotFoundException('no audio in ${item.value}');

    final progress = _b._progress[MemoryBackend._key(item, episode)];
    final start = progress == null || progress.isFinished
        ? Duration.zero
        : progress.position;
    final id = SessionId(
      _b._newId(
        'ses',
        (id) =>
            _b._open.containsKey(SessionId(id)) ||
            _b._history.containsKey(SessionId(id)),
      ),
    );
    final owner = episode?.value ?? item.value;
    _b._open[id] = _OpenSession(
      item: item,
      episode: episode,
      title: ep?.title ?? detail.summary.title,
      author: detail.summary.authors.map((a) => a.name).join(', '),
      duration: _b._duration(detail, ep),
      start: start,
      startedAt: _b._now(),
    );
    return PlaybackSession(
      id: id,
      itemId: item,
      episodeId: episode,
      tracks: [
        for (final (i, track) in tracks.indexed)
          PlayableTrack(
            index: track.index,
            uri: _trackUri(owner, i, track.index),
            startOffset: track.startOffset,
            duration: track.duration,
            mimeType: track.mimeType,
          ),
      ],
      chapters: chapters,
      startPosition: start,
      playMethod: PlayMethod.directPlay,
    );
  });

  _OpenSession _session(SessionId id) =>
      _b._open[id] ?? (throw NotFoundException('session ${id.value}'));

  void _sync(_OpenSession session, Duration position, Duration listened) {
    session
      ..position = position
      ..listened += listened;
    _b._savePosition(
      session.item,
      session.episode,
      position,
      session.duration,
      _b._now(),
    );
  }

  @override
  Future<void> sync(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._call(() => _sync(_session(session), position, timeListened));

  @override
  Future<void> close(
    SessionId session, {
    required Duration position,
    required Duration timeListened,
  }) => _b._call(() {
    final open = _session(session);
    _sync(open, position, timeListened);
    _b._open.remove(session);
    _b._history[session] = ListeningSession(
      id: session,
      itemId: open.item,
      episodeId: open.episode,
      displayTitle: open.title,
      displayAuthor: open.author,
      duration: open.duration,
      startPosition: open.start,
      currentPosition: open.position,
      timeListening: open.listened,
      startedAt: open.startedAt,
      updatedAt: _b._now(),
      playMethod: PlayMethod.directPlay,
    );
  });

  /// Listening time always counts. The position moves unless the progress on
  /// the server is newer than the session, so a later update made elsewhere
  /// wins; on a tie the session does.
  @override
  Future<void> syncOffline(List<ListeningSession> sessions) => _b._call(() {
    _b._need(Capability.offlineSessionSync);
    // Look everything up first, so a bad entry fails the call before any
    // write.
    final durations = [
      for (final session in sessions)
        switch ((_b._item(session.itemId), session.episodeId)) {
          (final PodcastDetail podcast, final EpisodeId id) => _b._duration(
            podcast,
            _b._episode(podcast, id),
          ),
          (final detail, _) => _b._duration(detail, null),
        },
    ];
    for (final (i, session) in sessions.indexed) {
      _b._history[session.id] = session;
      final key = MemoryBackend._key(session.itemId, session.episodeId);
      final current = _b._progress[key];
      if (current == null || !current.lastUpdate.isAfter(session.updatedAt)) {
        _b._savePosition(
          session.itemId,
          session.episodeId,
          session.currentPosition,
          durations[i],
          session.updatedAt,
        );
      }
    }
  });

  @override
  Future<List<DownloadFile>> downloadFiles(ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        if (!_b._user.permissions.download) {
          throw const ForbiddenException('no download permission');
        }
        // Each entry: whose tracks (item or episode id) and the tracks.
        final owners = switch (_b._item(item)) {
          BookDetail(:final tracks) => [(item.value, tracks)],
          // Like the ABS adapter: no episode means every episode.
          PodcastDetail(:final episodes) => [
            for (final e in episodes)
              if (episode == null || e.id == episode) (e.id.value, [?e.track]),
          ],
        };
        if (episode != null && owners.isEmpty) {
          throw NotFoundException('episode ${episode.value}');
        }
        return [
          for (final (owner, tracks) in owners)
            for (final (i, track) in tracks.indexed)
              DownloadFile(
                uri: _trackUri(owner, i, track.index),
                relativePath: track.fileName ?? 'track-${track.index}',
                size: track.size,
              ),
        ];
      });
}

final class _Stats implements StatsApi {
  _Stats(this._b);
  final MemoryBackend _b;

  List<ListeningSession> get _newestFirst =>
      _b._history.values.toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  static String _day(DateTime time) {
    final local = time.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${local.year}-${two(local.month)}-${two(local.day)}';
  }

  @override
  Future<ListeningStats> stats() => _b._call(() {
    final sessions = _newestFirst;
    final days = <String, Duration>{};
    final weekdays = <int, Duration>{};
    final items = <ItemId, ItemListening>{};
    var total = Duration.zero;
    for (final s in sessions) {
      total += s.timeListening;
      final day = _day(s.startedAt);
      days[day] = (days[day] ?? Duration.zero) + s.timeListening;
      final weekday = s.startedAt.toLocal().weekday;
      weekdays[weekday] =
          (weekdays[weekday] ?? Duration.zero) + s.timeListening;
      final item = items[s.itemId];
      items[s.itemId] = ItemListening(
        itemId: s.itemId,
        title: s.displayTitle,
        timeListening: (item?.timeListening ?? Duration.zero) + s.timeListening,
      );
    }
    return ListeningStats(
      totalTime: total,
      days: days,
      dayOfWeek: weekdays,
      items: items.values.toList(),
      recentSessions: sessions.take(10).toList(),
    );
  });

  @override
  Future<Paged<ListeningSession>> sessions({int page = 0, int limit = 10}) =>
      _b._call(() => _page(_newestFirst, page, limit));
}
