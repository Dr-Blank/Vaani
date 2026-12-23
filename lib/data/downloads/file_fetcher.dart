import 'dart:async';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

final _logger = Logger('FileFetcher');

/// How far one file got, and how fast it is coming in.
typedef FetchProgress = ({double fraction, double? bytesPerSecond});

/// Fetches one file to disk.
abstract interface class FileFetcher {
  /// Completes once the whole file is at [path]. Tasks in the same [group]
  /// can be paused or cancelled together. A part kept from an earlier,
  /// paused or failed, try is carried on from. [label] names the file in
  /// the system's progress notification. Throws [FetchPaused] when [pause]
  /// stopped it, [FetchException] on failure.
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

/// Downloads through `background_downloader`, so a download goes on while
/// the app is in the background.
///
/// Each file has one task id, its path, so a task an earlier run of the app
/// left running is waited for instead of started again. Tasks may pause:
/// Android stops a background task after 9 minutes, and only a pausable one
/// carries on from where it stopped. A task carried on from a kept part gets
/// the headers of the fetch that carries it on, so an expired token is not
/// sent again.
class BackgroundFileFetcher implements FileFetcher {
  BackgroundFileFetcher({
    bool Function()? requiresWiFi,
    @visibleForTesting FileDownloader? downloader,
    @visibleForTesting
    Future<(BaseDirectory, String, String)> Function(String path)? split,
  }) : _requiresWiFi = requiresWiFi ?? (() => false),
       _downloader = downloader ?? FileDownloader(),
       _split = split ?? ((path) => Task.split(filePath: path));

  /// Read for each file, so a changed setting applies to the next one.
  final bool Function() _requiresWiFi;
  final FileDownloader _downloader;

  /// Splits a path into the downloader's base directory and the rest; asks
  /// the platform where its base directories are.
  final Future<(BaseDirectory, String, String)> Function(String path) _split;

  /// Tries the downloader makes itself, each from the kept part.
  static const retries = 3;

  final _waiting =
      <
        String,
        ({
          Completer<TaskStatusUpdate> done,
          void Function(FetchProgress)? onProgress,
        })
      >{};
  Future<void>? _started;

  Future<void> _start() => _started ??= () async {
    // Updates of tasks nobody waits for, e.g. one that finished after the
    // app restarted and before its file was asked for again, are dropped:
    // the file on disk tells.
    _downloader.updates.listen((update) {
      final waiter = _waiting[update.task.taskId];
      if (waiter == null) return;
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
    // Brings over what the platform kept while the app was not running,
    // among it the kept parts of paused and failed tasks.
    await _downloader.resumeFromBackground();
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
    await _start();
    final (baseDirectory, directory, filename) = await _split(path);
    final task = DownloadTask(
      taskId: path,
      url: uri.toString(),
      headers: headers,
      baseDirectory: baseDirectory,
      directory: directory,
      filename: filename,
      group: group,
      displayName: label,
      requiresWiFi: _requiresWiFi(),
      updates: Updates.statusAndProgress,
      allowPause: true,
      retries: retries,
    );
    final done = Completer<TaskStatusUpdate>();
    _waiting[task.taskId] = (done: done, onProgress: onProgress);
    try {
      // The file lands at its path only once complete, so one found there
      // was finished by a task whose update this run never saw.
      if (File(path).existsSync()) return;
      // Resume first: a paused task is still listed and found by id, yet
      // waits for nobody but this. Only a task that kept a part resumes, and
      // a running one keeps none. resume() also drops the paused record, so
      // what allTasks lists after it is queued, running or retrying.
      if (await _downloader.resume(task)) {
        _logger.info('Resuming $label from its kept part');
      } else if ((await _downloader.allTasks(group: group))
          .any((t) => t.taskId == task.taskId)) {
        _logger.info('Waiting for $label, already downloading');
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

  @override
  Future<void> pause(String group) async {
    await _start();
    for (final task in await _downloader.allTasks(group: group)) {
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
  Future<void> cancel(String group) {
    _logger.info('Cancelling downloads of group $group');
    return _downloader.cancelAll(group: group);
  }
}
