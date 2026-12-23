import 'dart:async';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:vaani/data/downloads/downloader.dart' as shared;

final _logger = Logger('FileFetcher');

/// How far one file got, and how fast it is coming in.
typedef FetchProgress = ({double fraction, double? bytesPerSecond});

/// What the user did, from the system's notification, to a file no [fetch]
/// waits for.
///
/// [fetch]: FileFetcher.fetch
enum FetchChange { paused, resumed, cancelled }

/// Fetches one file to disk.
abstract interface class FileFetcher {
  /// Tells on [changes] what happened while the app was not running; done
  /// once all of it is told.
  Future<void> start();

  /// Changes made outside the app to files no [fetch] waits for, by group.
  Stream<({String group, FetchChange change})> get changes;

  /// Fires when the user taps a download's notification. One listener; a tap
  /// that opened the app is kept for it.
  Stream<void> get notificationTaps;

  /// Completes once the whole file is at [path]. Tasks in the same [group]
  /// can be paused or cancelled together. A part kept from an earlier,
  /// paused or failed, try is carried on from. [label] names the file in
  /// the system's progress notification. Throws [FetchPaused] when [pause]
  /// or the notification paused it, [FetchCancelled] when it was cancelled,
  /// [FetchException] on failure.
  Future<void> fetch({
    required Uri uri,
    required Map<String, String> headers,
    required String path,
    required String group,
    String label = '',
    void Function(FetchProgress progress)? onProgress,
  });

  /// Stops the files of [group] downloading, keeping what they got where
  /// the server allows it; the rest is lost.
  Future<void> pause(String group);

  Future<void> cancel(String group);
}

class FetchException implements Exception {
  const FetchException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      'FetchException($message${statusCode == null ? '' : ', $statusCode'})';
}

/// The fetch was paused; its kept part is carried on from by the next one.
class FetchPaused implements Exception {
  const FetchPaused();
}

/// The fetch was cancelled, by the app or from the notification; nothing of
/// it is kept.
class FetchCancelled implements Exception {
  const FetchCancelled();
}

/// Downloads through `background_downloader`, so a download goes on while
/// the app is in the background.
///
/// Each file has one task id, its path, so a task an earlier run of the app
/// left running is waited for instead of started again. Tasks may pause:
/// Android stops a background task after 9 minutes, and only a pausable one
/// carries on from where it stopped. A task carried on from a kept part gets
/// the headers of the fetch that carries it on, so an expired token is not
/// sent again.
///
/// Our group is kept in the task's metadata, not in the downloader's own
/// group: a tapped notification is only reported to a callback registered
/// for its group, and ours are not known in advance.
class BackgroundFileFetcher implements FileFetcher {
  BackgroundFileFetcher({
    bool Function()? requiresWiFi,
    @visibleForTesting FileDownloader? downloader,
    @visibleForTesting
    Future<(BaseDirectory, String, String)> Function(String path)? split,
    @visibleForTesting Future<bool> Function(String taskId)? isPaused,
  }) : _requiresWiFi = requiresWiFi ?? (() => false),
       _downloader = downloader ?? shared.downloader,
       _isPaused =
           isPaused ??
           ((id) async =>
               await shared.downloaderStorage.retrievePausedTask(id) != null),
       _split = split ?? ((path) => Task.split(filePath: path)) {
    // Here and not in [start], so the tap that opened the app isn't missed.
    _downloader.registerCallbacks(
      taskNotificationTapCallback: (_, _) => _taps.add(null),
    );
  }

  /// Read for each file, so a changed setting applies to the next one.
  final bool Function() _requiresWiFi;
  final FileDownloader _downloader;
  final Future<bool> Function(String taskId) _isPaused;

  /// Splits a path into the downloader's base directory and the rest; asks
  /// the platform where its base directories are.
  final Future<(BaseDirectory, String, String)> Function(String path) _split;

  /// Tries the downloader makes itself, each from the kept part, before it
  /// gives up on a file that gets no further.
  static const retries = 3;

  final _waiting =
      <
        String,
        ({
          Completer<TaskStatusUpdate> done,
          void Function(FetchProgress)? onProgress,
        })
      >{};

  /// The last status each task had since the app started.
  final _lastStatus = <String, TaskStatus>{};
  Future<void>? _started;

  @override
  Stream<({String group, FetchChange change})> get changes => _changes.stream;
  final _changes =
      StreamController<({String group, FetchChange change})>.broadcast(
        sync: true,
      );

  @override
  Stream<void> get notificationTaps => _taps.stream;
  final _taps = StreamController<void>();

  @override
  Future<void> start() => _started ??= () async {
    _downloader.updates.listen((update) {
      if (update is TaskStatusUpdate) {
        _lastStatus[update.task.taskId] = update.status;
      }
      final waiter = _waiting[update.task.taskId];
      if (waiter == null) {
        // One that finished or failed is dropped: the file on disk tells
        // when it is asked for again.
        final change = switch (update) {
          TaskStatusUpdate(status: TaskStatus.paused) => FetchChange.paused,
          TaskStatusUpdate(status: TaskStatus.enqueued || TaskStatus.running) =>
            FetchChange.resumed,
          TaskStatusUpdate(status: TaskStatus.canceled) =>
            FetchChange.cancelled,
          _ => null,
        };
        if (change != null) {
          _changes.add((group: update.task.metaData, change: change));
        }
        return;
      }
      switch (update) {
        case TaskProgressUpdate(:final progress, :final networkSpeed)
            when progress >= 0:
          waiter.onProgress?.call((
            fraction: progress,
            bytesPerSecond: networkSpeed > 0 ? networkSpeed * 1e6 : null,
          ));
        case TaskStatusUpdate(:final status)
            when status.isFinalState || status == TaskStatus.paused:
          _waiting.remove(update.task.taskId);
          waiter.done.complete(update);
        case _:
      }
    });
    // Audiobookshelf only sends weak ETags; without this every resume starts
    // the file over. They change with the file's size and modification time.
    await _downloader.configure(globalConfig: (Config.allowWeakETag, true));
    // Brings over what the platform kept while the app was not running,
    // among it the kept parts of paused and failed tasks.
    await _downloader.resumeFromBackground();
    // Those updates come through the stream above; let them all in.
    await Future<void>.delayed(Duration.zero);
    if (!kIsWeb && Platform.isAndroid) {
      // A foreground task has no 9-minute cap and is killed less often. It
      // needs the running notification configured below.
      await _downloader.configure(
        androidConfig: [(Config.runInForeground, Config.always)],
      );
    }
    _downloader.configureNotification(
      running: const TaskNotification('Downloading', '{displayName}'),
      paused: const TaskNotification('Download paused', '{displayName}'),
      error: const TaskNotification('Download failed', '{displayName}'),
      progressBar: true,
    );
  }();

  @override
  Future<void> fetch({
    required Uri uri,
    required Map<String, String> headers,
    required String path,
    required String group,
    String label = '',
    void Function(FetchProgress progress)? onProgress,
  }) async {
    await start();
    final (baseDirectory, directory, filename) = await _split(path);
    final task = DownloadTask(
      taskId: path,
      url: uri.toString(),
      headers: headers,
      baseDirectory: baseDirectory,
      directory: directory,
      filename: filename,
      metaData: group,
      displayName: label,
      requiresWiFi: _requiresWiFi(),
      updates: Updates.statusAndProgress,
      allowPause: true,
      retries: retries,
      // Counts the retries anew each time the file got further.
      options: TaskOptions(retryConfig: const RetryConfig.unreliableNetwork()),
    );
    final done = Completer<TaskStatusUpdate>();
    _waiting[task.taskId] = (done: done, onProgress: onProgress);
    try {
      // The file lands at its path only once complete, so one found there
      // was finished by a task whose update this run never saw.
      if (File(path).existsSync()) return;
      // resume() would start a running task a second time, both writing to
      // the same file.
      if (await _isActive(task.taskId)) {
        _logger.info('Waiting for $label, already downloading');
      } else if (await _downloader.resume(task)) {
        _logger.info('Resuming $label from its kept part');
      } else if (!await _downloader.enqueue(task)) {
        throw const FetchException('could not enqueue');
      }
      final result = await done.future;
      switch (result.status) {
        case TaskStatus.complete:
          return;
        case TaskStatus.paused:
          _logger.info('Paused $label');
          throw const FetchPaused();
        case TaskStatus.canceled:
          _logger.info('Cancelled $label');
          throw const FetchCancelled();
        case _:
          _logger.warning(
            'Fetch of $label ended ${result.status.name} '
            '(HTTP ${result.responseStatusCode}): '
            '${result.exception?.description}',
          );
          throw FetchException(
            result.exception?.description ?? result.status.name,
            statusCode: result.responseStatusCode,
          );
      }
    } finally {
      if (_waiting[task.taskId]?.done == done) _waiting.remove(task.taskId);
    }
  }

  /// Whether the platform has the task queued, running or waiting to retry.
  Future<bool> _isActive(String taskId) async {
    // One that just paused or ended may still be listed for a moment.
    if (_lastStatus[taskId] case final last?
        when last.isFinalState || last == TaskStatus.paused) {
      return false;
    }
    // Paused ones are listed too.
    final tasks = await _downloader.allTasks(allGroups: true);
    return tasks.any((t) => t.taskId == taskId) && !await _isPaused(taskId);
  }

  Future<List<Task>> _tasksOf(String group) async => [
    for (final task in await _downloader.allTasks(allGroups: true))
      if (task.metaData == group) task,
  ];

  @override
  Future<void> pause(String group) async {
    await start();
    for (final task in await _tasksOf(group)) {
      if (task is DownloadTask && !await _downloader.pause(task)) {
        // The server can't carry on from a part, so there is nothing to keep.
        _logger.warning(
          'Could not pause ${task.displayName}; cancelling, its part is lost',
        );
        await _downloader.cancelTaskWithId(task.taskId);
      }
    }
  }

  @override
  Future<void> cancel(String group) async {
    _logger.info('Cancelling downloads of group $group');
    await _downloader.cancelAll(tasks: await _tasksOf(group));
  }
}
