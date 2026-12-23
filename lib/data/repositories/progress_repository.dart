import 'package:drift/drift.dart';
import 'package:logging/logging.dart';
import 'package:synchronized/synchronized.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/backend_source.dart';
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('ProgressRepository');

/// Listening progress of one account, kept on the device first and synced
/// with the server when it can be reached. Where both changed, the newer
/// `lastUpdate` wins; on a tie the device's, as ABS decides for offline
/// sessions. Device times are compared with server times as they are; ABS
/// does the same with offline sessions, so a device clock that is off skews
/// both alike.
class ProgressRepository {
  ProgressRepository(
    this._db,
    this._account,
    this._backend, {
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now;

  final VaaniDatabase _db;
  final AccountId _account;
  final BackendSource _backend;
  final DateTime Function() _now;
  final _syncLock = Lock();

  SimpleSelectStatement<$LocalProgressTable, ProgressRow> _query(
    ItemId item,
    EpisodeId? episode,
  ) => _db.select(_db.localProgress)
    ..where(
      (p) =>
          p.accountId.equals(_account.value) &
          p.itemId.equals(item.value) &
          p.episodeId.equals(episode?.value ?? ''),
    );

  Stream<Progress?> watch(ItemId item, {EpisodeId? episode}) =>
      _query(item, episode).watchSingleOrNull().map((row) => row?.progress);

  Future<Progress?> get(ItemId item, {EpisodeId? episode}) async =>
      (await _query(item, episode).getSingleOrNull())?.progress;

  Stream<List<Progress>> watchAll() =>
      (_db.select(_db.localProgress)
            ..where((p) => p.accountId.equals(_account.value)))
          .map((row) => row.progress)
          .watch();

  /// Stores a change the user made and sends it to the server in the
  /// background.
  Future<void> save(Progress progress) async {
    await _write(progress, pending: true);
    syncInBackground();
  }

  /// Records where playback is. [pending] when the server did not get it
  /// through the playback session.
  Future<Progress> savePosition(
    ItemId item,
    EpisodeId? episode, {
    required Duration position,
    required Duration duration,
    required bool pending,
  }) => _db.transaction(() async {
    final row = await _query(item, episode).getSingleOrNull();
    final progress = Progress.played(
      itemId: item,
      episodeId: episode,
      position: position,
      duration: duration,
      at: _now(),
      previous: row?.progress,
    );
    // A pending change must not be cleared by one the server already has.
    await _write(progress, pending: pending || (row?.pending ?? false));
    return progress;
  });

  /// Progress pushed by the server, e.g. from another device.
  Future<void> applyRemote(Progress remote) => _db.transaction(() async {
    final local = await get(remote.itemId, episode: remote.episodeId);
    if (local == null || remote.lastUpdate.isAfter(local.lastUpdate)) {
      await _write(remote, pending: false);
    }
  });

  /// Like [sync], but failures are only logged: the next sync retries.
  void syncInBackground() {
    sync().catchError((Object e, StackTrace st) {
      _logger.info('Progress sync failed; will retry', e, st);
    });
  }

  /// Takes the server's progress where it is newer, then sends what is still
  /// pending here. One sync runs at a time.
  Future<void> sync() => _syncLock.synchronized(() async {
    final backend = await _backend();
    final remote = await backend.progress.all();
    await _db.transaction(() async {
      for (final progress in remote) {
        await applyRemote(progress);
      }
    });
    final pending =
        await (_db.select(_db.localProgress)..where(
              (p) =>
                  p.accountId.equals(_account.value) & p.pending.equals(true),
            ))
            .map((row) => row.progress)
            .get();
    _logger.info(
      'Progress synced: ${remote.length} from the server, '
      '${pending.length} pending to send',
    );
    if (pending.isEmpty) return;
    final sent = await _send(backend, pending);
    await _db.transaction(() async {
      for (final progress in sent) {
        // Cleared only if nothing changed while it was being sent.
        if (await get(progress.itemId, episode: progress.episodeId)
            case final current? when current == progress) {
          await _write(progress, pending: false);
        }
      }
    });
  });

  /// Sends [pending] in one batch. If the server no longer knows an item,
  /// sends one by one and drops the entries it rejects as not found.
  Future<List<Progress>> _send(
    MediaBackend backend,
    List<Progress> pending,
  ) async {
    try {
      await backend.progress.updateAll(pending);
      return pending;
    } on NotFoundException catch (e) {
      _logger.info('Batch progress update refused; sending one by one', e);
      for (final progress in pending) {
        try {
          await backend.progress.update(progress);
        } on NotFoundException catch (e) {
          _logger.warning(
            'Dropping progress of ${progress.itemId.value}: not on the server',
            e,
          );
        }
      }
      return pending;
    }
  }

  Future<void> _write(Progress progress, {required bool pending}) => _db
      .into(_db.localProgress)
      .insertOnConflictUpdate(
        LocalProgressCompanion.insert(
          accountId: _account.value,
          itemId: progress.itemId.value,
          episodeId: progress.episodeId?.value ?? '',
          progress: progress,
          pending: pending,
        ),
      );
}
