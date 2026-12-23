import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:synchronized/synchronized.dart';
import 'package:vaani/data/downloads/file_fetcher.dart';
import 'package:vaani/data/downloads/free_space.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/models/item_media.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('DownloadRepository');

typedef _Key = ({ItemId item, EpisodeId? episode});
typedef _InFlight = ({int bytes, double? bytesPerSecond});

/// Items of one account downloaded for offline play, one at a time.
///
/// File URLs and auth headers are asked for again right before each file
/// and each retry: stored ones break when the server URL changes or the
/// token expires.
class DownloadRepository {
  DownloadRepository(
    this._db,
    this._account,
    this._backend,
    this._fetcher,
    this._root, {
    DateTime Function()? clock,
    this.attempts = 3,
    bool Function()? resumePausedOnStart,
    bool Function()? retryFailedOnStart,
    Future<int?> Function(String path)? freeBytes,
  }) : _now = clock ?? DateTime.now,
       _freeBytes = freeBytes ?? ((_) async => null),
       _resumePausedOnStart = resumePausedOnStart ?? (() => false),
       _retryFailedOnStart = retryFailedOnStart ?? (() => true) {
    _changes = _fetcher.changes.listen(
      (c) => _changing
          .synchronized(() => _applyChange(c.group, c.change))
          .catchError((Object e, StackTrace st) {
            _logger.warning('Could not apply ${c.change.name}', e, st);
          }),
    );
  }

  final VaaniDatabase _db;
  final AccountId _account;
  final BackendSource _backend;
  final FileFetcher _fetcher;

  /// Where downloads of all accounts go.
  final Directory _root;
  final DateTime Function() _now;

  /// Tries per download before it is marked failed.
  final int attempts;

  /// Read by [resume]: whether paused downloads go on, and failed ones are
  /// tried again, each time the backend opens (app start, network back).
  final bool Function() _resumePausedOnStart;
  final bool Function() _retryFailedOnStart;

  /// Bytes free where downloads go; null when unknown, which skips the check.
  final Future<int?> Function(String path) _freeBytes;

  Future<void>? _pumping;
  var _disposed = false;
  final _enqueueLock = Lock();
  late final StreamSubscription<void> _changes;

  /// Changes from the notification are applied one by one, and before
  /// [resume] looks at the states.
  final _changing = Lock();

  Stream<List<Download>> watchAll() => _watch(null);

  Stream<Download?> watch(ItemId item, {EpisodeId? episode}) =>
      _watch((item: item, episode: episode)).map((all) => all.firstOrNull);

  Stream<List<Download>> _watch(_Key? only) {
    final query = _db.select(_db.downloads).join([
      leftOuterJoin(
        _db.downloadedFiles,
        _db.downloadedFiles.accountId.equalsExp(_db.downloads.accountId) &
            _db.downloadedFiles.itemId.equalsExp(_db.downloads.itemId) &
            _db.downloadedFiles.episodeId.equalsExp(_db.downloads.episodeId),
      ),
    ])..where(_db.downloads.accountId.equals(_account.value));
    if (only != null) {
      query.where(
        _db.downloads.itemId.equals(only.item.value) &
            _db.downloads.episodeId.equals(only.episode?.value ?? ''),
      );
    }
    query.orderBy([OrderingTerm.asc(_db.downloads.addedAt)]);
    return query
        .watch()
        .map((rows) {
          final downloads =
              <(String, String), (DownloadRow, List<DownloadedFileRow>)>{};
          for (final row in rows) {
            final download = row.readTable(_db.downloads);
            final entry = downloads[(download.itemId, download.episodeId)] ??= (
              download,
              [],
            );
            if (row.readTableOrNull(_db.downloadedFiles) case final file?) {
              entry.$2.add(file);
            }
          }
          return [
            for (final (download, files) in downloads.values)
              Download(
                item: download.item,
                episode: _episode(download.episodeId),
                state: download.state,
                filesDone: files.where((f) => f.done).length,
                filesTotal: files.length,
                bytesTotal: files.any((f) => f.size == null)
                    ? null
                    : files.fold<int>(0, (sum, f) => sum + f.size!),
                bytesDone: files.any((f) => f.size == null)
                    ? null
                    : files
                          .where((f) => f.done)
                          .fold<int>(0, (sum, f) => sum + f.size!),
                addedAt: download.addedAt,
              ),
          ];
        })
        .distinct(const ListEquality<Download>().equals);
  }

  /// Bytes fetched so far of the file downloading now for [item], or kept
  /// of it while paused or failed; 0 when none is. Kept in memory only: it
  /// changes many times a second.
  Stream<int> watchInFlight(ItemId item, {EpisodeId? episode}) =>
      _watchInFlight((item: item, episode: episode), (f) => f?.bytes ?? 0);

  /// Bytes a second coming in for [item]; null while it isn't downloading
  /// or the speed isn't known yet.
  Stream<double?> watchSpeed(ItemId item, {EpisodeId? episode}) =>
      _watchInFlight((item: item, episode: episode), (f) => f?.bytesPerSecond);

  Stream<T> _watchInFlight<T>(_Key key, T Function(_InFlight?) pick) async* {
    yield pick(_inFlight[key]);
    yield* _inFlightChanged.stream
        .where((changed) => changed == key)
        .map((_) => pick(_inFlight[key]));
  }

  final _inFlight = <_Key, _InFlight>{};
  final _inFlightChanged = StreamController<_Key>.broadcast();

  void _setInFlight(_Key key, _InFlight? inFlight) {
    if (inFlight == null) {
      if (_inFlight.remove(key) == null) return;
    } else {
      _inFlight[key] = inFlight;
    }
    if (!_inFlightChanged.isClosed) _inFlightChanged.add(key);
  }

  /// Keeps the bytes got so far, without a speed: nothing is coming in.
  void _stopInFlight(_Key key) {
    if (_inFlight[key] case final f? when f.bytesPerSecond != null) {
      _setInFlight(key, (bytes: f.bytes, bytesPerSecond: null));
    }
  }

  /// Queues [item], or [episode] of a podcast, unless it is queued or done
  /// already; a failed one is tried again.
  Future<void> enqueue(ItemDetail item, {EpisodeId? episode}) async {
    if (item is PodcastDetail && episode == null) {
      throw ArgumentError.value(episode, 'episode', 'needed for a podcast');
    }
    // One at a time, so a double tap doesn't queue the item twice.
    await _enqueueLock.synchronized(() => _enqueue(item, episode));
  }

  /// Free space under the downloads folder, or null when it can't be read:
  /// the check is a courtesy, so a broken one never stops a download.
  Future<int?> _free() async {
    try {
      return await _freeBytes(_root.path);
    } catch (e, st) {
      _logger.warning('Could not read free space; downloading anyway', e, st);
      return null;
    }
  }

  Future<void> _enqueue(ItemDetail item, EpisodeId? episode) async {
    final key = (item: item.summary.id, episode: episode);
    final existing = await _row(key);
    if (existing != null) {
      if (existing.state == DownloadState.failed) {
        await retry(key.item, episode: episode);
      } else {
        _logger.fine(
          'Not queueing ${_name(key)}: already ${existing.state.name}',
        );
      }
      return;
    }
    final files = await (await _backend()).playback.downloadFiles(
      key.item,
      episode: episode,
    );
    for (final file in files) {
      _path(key, file.relativePath);
    }
    final needed = files.fold<int>(0, (sum, f) => sum + (f.size ?? 0));
    if (await _free() case final free? when needed > free) {
      throw NotEnoughSpace(needed: needed, free: free);
    }
    await _db.transaction(() async {
      await _db
          .into(_db.downloads)
          .insert(
            DownloadsCompanion.insert(
              accountId: _account.value,
              itemId: key.item.value,
              episodeId: episode?.value ?? '',
              item: item,
              state: DownloadState.queued,
              addedAt: _now(),
            ),
          );
      for (final (position, file) in files.indexed) {
        await _db
            .into(_db.downloadedFiles)
            .insert(
              DownloadedFilesCompanion.insert(
                accountId: _account.value,
                itemId: key.item.value,
                episodeId: episode?.value ?? '',
                position: position,
                relativePath: file.relativePath,
                size: Value(file.size),
                done: false,
              ),
            );
      }
    });
    _logger.info('Queued ${_name(key)}: ${files.length} files, $needed bytes');
    _pump();
  }

  Future<void> retry(ItemId item, {EpisodeId? episode}) async {
    final key = (item: item, episode: episode);
    _logger.info('Retrying ${_name(key)}');
    await _setState(key, DownloadState.queued);
    _pump();
  }

  /// Picks up downloads that were queued or running when the app stopped,
  /// and, as the settings say, paused and failed ones. Runs each time the
  /// backend opens, so also when the network is back.
  Future<void> resume() async {
    try {
      await _fetcher.start();
    } on Object catch (e, st) {
      _logger.warning('Could not read what happened while closed', e, st);
    }
    await _changing.synchronized(_requeue);
    _pump();
  }

  Future<void> _requeue() async {
    final again = [
      // While downloading, the one marked running really is.
      if (_pumping == null) DownloadState.running,
      if (_resumePausedOnStart()) DownloadState.paused,
      if (_retryFailedOnStart()) DownloadState.failed,
    ];
    if (again.isNotEmpty) {
      final count =
          await (_db.update(_db.downloads)..where(
                (d) =>
                    d.accountId.equals(_account.value) &
                    d.state.isInValues(again),
              ))
              .write(
                const DownloadsCompanion(state: Value(DownloadState.queued)),
              );
      if (count > 0) {
        _logger.info(
          'Picking up $count downloads that were '
          '${again.map((s) => s.name).join('/')}',
        );
      }
    }
  }

  /// Follows what the user did from the notification to a download not
  /// being waited for; one that is ends its fetch instead.
  Future<void> _applyChange(String group, FetchChange change) async {
    final row = (await _rows()).firstWhereOrNull(
      (row) => _groupOf(_account, row.itemId, row.episodeId) == group,
    );
    if (row == null) return;
    final key = (item: ItemId(row.itemId), episode: _episode(row.episodeId));
    // Marked running by an earlier run of the app, which stopped since.
    final leftRunning = row.state == DownloadState.running && _pumping == null;
    final paused = row.state == DownloadState.paused;
    switch (change) {
      case FetchChange.paused when leftRunning:
        _logger.info('${_name(key)} was paused from the notification');
        await _setState(key, DownloadState.paused);
      case FetchChange.resumed when paused:
        _logger.info('${_name(key)} was resumed from the notification');
        await _setState(key, DownloadState.queued);
        _pump();
      case FetchChange.cancelled when paused || leftRunning:
        _logger.info('${_name(key)} was cancelled from the notification');
        await remove(key.item, episode: key.episode);
      case _:
    }
  }

  /// Stops [item] downloading, keeping what it got; [resumeDownload] goes
  /// on from there. A finished download stays as it is.
  Future<void> pause(ItemId item, {EpisodeId? episode}) async {
    final key = (item: item, episode: episode);
    final row = await _row(key);
    if (row == null ||
        row.state == DownloadState.done ||
        row.state == DownloadState.paused) {
      _logger.fine('Not pausing ${_name(key)}: ${row?.state.name ?? 'gone'}');
      return;
    }
    _logger.info('Pausing ${_name(key)} (was ${row.state.name})');
    await _setState(key, DownloadState.paused);
    if (row.state == DownloadState.running) await _fetcher.pause(_group(key));
  }

  Future<void> resumeDownload(ItemId item, {EpisodeId? episode}) async {
    final key = (item: item, episode: episode);
    final state = (await _row(key))?.state;
    if (state != DownloadState.paused) {
      _logger.fine('Not resuming ${_name(key)}: ${state?.name ?? 'gone'}');
      return;
    }
    _logger.info('Resuming ${_name(key)}');
    await _setState(key, DownloadState.queued);
    _pump();
  }

  /// Pauses every download not finished yet.
  Future<void> pauseAll() async {
    for (final row in await _rows()) {
      await pause(ItemId(row.itemId), episode: _episode(row.episodeId));
    }
  }

  /// Goes on with every paused download.
  Future<void> resumeAll() async {
    final count =
        await (_db.update(_db.downloads)..where(
              (d) =>
                  d.accountId.equals(_account.value) &
                  d.state.equalsValue(DownloadState.paused),
            ))
            .write(
              const DownloadsCompanion(state: Value(DownloadState.queued)),
            );
    _logger.info('Resuming all: $count paused');
    _pump();
  }

  Future<List<DownloadRow>> _rows() => (_db.select(
    _db.downloads,
  )..where((d) => d.accountId.equals(_account.value))).get();

  /// Stops every download and deletes every downloaded file of the account.
  /// One that fails doesn't stop the rest; the first failure is rethrown
  /// after.
  Future<void> removeAll() async {
    final rows = await _rows();
    (Object, StackTrace)? failure;
    for (final row in rows) {
      try {
        await remove(ItemId(row.itemId), episode: _episode(row.episodeId));
      } on Object catch (e, st) {
        failure ??= (e, st);
      }
    }
    if (failure case (final error, final stackTrace)) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  /// Stops [item] downloading and deletes its files.
  Future<void> remove(ItemId item, {EpisodeId? episode}) async {
    final key = (item: item, episode: episode);
    _logger.info('Removing ${_name(key)}');
    await _db
        .delete(_db.downloads)
        .delete(
          DownloadsCompanion(
            accountId: Value(_account.value),
            itemId: Value(item.value),
            episodeId: Value(episode?.value ?? ''),
          ),
        );
    _setInFlight(key, null);
    try {
      await _fetcher.cancel(_group(key));
    } finally {
      // The files go even when cancelling fails.
      final dir = Directory(_dir(key));
      if (dir.existsSync()) await dir.delete(recursive: true);
    }
  }

  /// The parts of [item] (or [episode]) on the device, by track index, also
  /// while the rest is still downloading. Empty when the files don't line up
  /// with the item's tracks, e.g. the item changed on the server since.
  Future<Map<int, Uri>> localTracks(
    ItemDetail item, {
    EpisodeId? episode,
  }) async {
    final key = (item: item.summary.id, episode: episode);
    final files = await _files(key);
    if (files.isEmpty) return const {};
    final tracks = item.media(episode).tracks;
    if (tracks.length != files.length) {
      _logger.warning(
        'Download of ${key.item.value} does not match its tracks; streaming',
      );
      return const {};
    }
    final local = <int, Uri>{};
    for (final (i, track) in tracks.indexed) {
      if (!files[i].done) continue;
      final path = _path(key, files[i].relativePath);
      if (File(path).existsSync()) {
        local[track.index] = Uri.file(path);
      } else {
        _logger.warning('Downloaded ${files[i].relativePath} is missing');
      }
    }
    return local;
  }

  /// Finishes the download running now, then stops.
  Future<void> dispose() async {
    _disposed = true;
    await _changes.cancel();
    await _pumping;
    await _inFlightChanged.close();
  }

  void _pump() {
    if (_disposed) return;
    _pumping ??= _drain()
        .catchError((Object e, StackTrace st) {
          _logger.severe('Downloads stopped', e, st);
        })
        .whenComplete(() {
          _pumping = null;
        });
  }

  Future<void> _drain() async {
    while (!_disposed) {
      final next =
          await (_db.select(_db.downloads)
                ..where(
                  (d) =>
                      d.accountId.equals(_account.value) &
                      d.state.equalsValue(DownloadState.queued),
                )
                ..orderBy([(d) => OrderingTerm.asc(d.addedAt)])
                ..limit(1))
              .getSingleOrNull();
      if (next == null) return;
      final keepGoing = await _download((
        item: ItemId(next.itemId),
        episode: _episode(next.episodeId),
      ));
      if (!keepGoing) return;
    }
  }

  /// False when no download can go on now: the account is no longer active,
  /// so it stays queued for when it is again.
  Future<bool> _download(_Key key) async {
    _logger.info('Downloading ${_name(key)}');
    await _setState(key, DownloadState.running);
    for (var attempt = 1; attempt <= attempts; attempt++) {
      try {
        final backend = await _backend();
        final current = {
          for (final file in await backend.playback.downloadFiles(
            key.item,
            episode: key.episode,
          ))
            file.relativePath: file,
        };
        final files = await _files(key);
        for (final (i, row) in files.indexed) {
          if (row.done) continue;
          final download = await _row(key);
          if (download == null || download.state == DownloadState.paused) {
            _logger.info(
              'Stopped ${_name(key)}: ${download == null ? 'removed' : 'paused'}',
            );
            return true;
          }
          final file =
              current[row.relativePath] ??
              (throw NotFoundException('file ${row.relativePath}'));
          final size = row.size ?? file.size;
          try {
            await _fetcher.fetch(
              uri: file.uri,
              headers: {
                ...file.headers,
                ...await backend.auth.requestHeaders(),
              },
              path: _path(key, row.relativePath),
              group: _group(key),
              // The notification's progress bar is that of the file.
              label: [
                if (files.length > 1) 'File ${i + 1} of ${files.length}',
                download.item.summary.title,
              ].join(' · '),
              onProgress: size == null
                  ? null
                  : (progress) => _setInFlight(key, (
                      bytes: (size * progress.fraction).round(),
                      bytesPerSecond: progress.bytesPerSecond,
                    )),
            );
          } on Object {
            _stopInFlight(key);
            rethrow;
          }
          await _markDone(key, row.position);
          _setInFlight(key, null);
        }
        await _setState(key, DownloadState.done);
        _logger.info('Downloaded ${_name(key)}');
        return true;
      } on NoActiveAccountException {
        _logger.info('No active account; ${_name(key)} stays queued');
        await _setState(key, DownloadState.queued);
        return false;
      } on Object catch (e, st) {
        // Errors too: a download must end failed, never stuck running.
        final row = await _row(key);
        if (row == null || row.state == DownloadState.paused) {
          _logger.info(
            'Stopped ${_name(key)}: ${row == null ? 'removed' : 'paused'}',
          );
          return true;
        }
        // Paused and resumed in the app before the fetch ended.
        if (row.state == DownloadState.queued) return true;
        if (e is FetchPaused) {
          _logger.info('${_name(key)} was paused from the notification');
          await _setState(key, DownloadState.paused);
          return true;
        }
        if (e is FetchCancelled) {
          _logger.info('${_name(key)} was cancelled from the notification');
          await remove(key.item, episode: key.episode);
          return true;
        }
        _logger.warning(
          'Download of ${key.item.value} failed ($attempt/$attempts)',
          e,
          st,
        );
      }
    }
    _logger.warning('Gave up on ${_name(key)} after $attempts attempts');
    await _setState(key, DownloadState.failed);
    return true;
  }

  Future<DownloadRow?> _row(_Key key) =>
      (_db.select(_db.downloads)..where(
            (d) =>
                d.accountId.equals(_account.value) &
                d.itemId.equals(key.item.value) &
                d.episodeId.equals(key.episode?.value ?? ''),
          ))
          .getSingleOrNull();

  Future<List<DownloadedFileRow>> _files(_Key key) =>
      (_db.select(_db.downloadedFiles)
            ..where(
              (f) =>
                  f.accountId.equals(_account.value) &
                  f.itemId.equals(key.item.value) &
                  f.episodeId.equals(key.episode?.value ?? ''),
            )
            ..orderBy([(f) => OrderingTerm.asc(f.position)]))
          .get();

  Future<void> _setState(_Key key, DownloadState state) =>
      (_db.update(_db.downloads)..where(
            (d) =>
                d.accountId.equals(_account.value) &
                d.itemId.equals(key.item.value) &
                d.episodeId.equals(key.episode?.value ?? ''),
          ))
          .write(DownloadsCompanion(state: Value(state)));

  Future<void> _markDone(_Key key, int position) =>
      (_db.update(_db.downloadedFiles)..where(
            (f) =>
                f.accountId.equals(_account.value) &
                f.itemId.equals(key.item.value) &
                f.episodeId.equals(key.episode?.value ?? '') &
                f.position.equals(position),
          ))
          .write(const DownloadedFilesCompanion(done: Value(true)));

  String _group(_Key key) =>
      _groupOf(_account, key.item.value, key.episode?.value ?? '');

  static String _groupOf(AccountId account, String item, String episode) =>
      '${account.value}/$item/$episode';

  /// Stops every download of [account] and deletes its files. [running] is
  /// the repository downloading for it, if any: a download in flight is
  /// cancelled and waited for, so no file lands after the folder is gone.
  static Future<void> forgetAccount(
    VaaniDatabase db,
    FileFetcher fetcher,
    Directory root,
    AccountId account, {
    DownloadRepository? running,
  }) async {
    final ofAccount = db.downloads.accountId.equals(account.value);
    final rows = await (db.select(db.downloads)..where((_) => ofAccount)).get();
    // A running download stops once its row is gone.
    await (db.delete(db.downloads)..where((_) => ofAccount)).go();
    for (final row in rows) {
      await fetcher.cancel(_groupOf(account, row.itemId, row.episodeId));
    }
    await running?.dispose();
    final dir = accountDirectory(root, account);
    if (await dir.exists()) await dir.delete(recursive: true);
  }

  /// Where the files of [account] live under [root].
  static Directory accountDirectory(Directory root, AccountId account) =>
      Directory(p.join(root.path, _segment(account.value)));

  String _dir(_Key key) => p.joinAll([
    accountDirectory(_root, _account).path,
    _segment(key.item.value),
    if (key.episode case final episode?) _segment(episode.value),
  ]);

  /// An id as one folder name. `.` and `..` would point at this or the
  /// parent folder, so their dots are escaped too.
  static String _segment(String id) => switch (Uri.encodeComponent(id)) {
    '.' || '..' => id.replaceAll('.', '%2E'),
    final encoded => encoded,
  };

  /// Throws when [relativePath] from the server would land outside the
  /// item's folder.
  String _path(_Key key, String relativePath) {
    final dir = _dir(key);
    final path = p.normalize(p.join(dir, relativePath));
    if (!p.isWithin(dir, path)) {
      throw FormatException('download path escapes its folder', relativePath);
    }
    return path;
  }

  static EpisodeId? _episode(String id) => id.isEmpty ? null : EpisodeId(id);

  /// The download's ids, for the log.
  static String _name(_Key key) => switch (key.episode) {
    final episode? => '${key.item.value} episode ${episode.value}',
    null => key.item.value,
  };
}
