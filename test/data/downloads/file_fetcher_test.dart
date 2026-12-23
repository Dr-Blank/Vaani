import 'dart:async';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:vaani/data/downloads/file_fetcher.dart';

class _FakeDownloader extends Fake implements FileDownloader {
  final _updates = StreamController<TaskUpdate>();
  final enqueued = <DownloadTask>[];

  /// Tasks the platform reports as not finished, by id.
  final active = <String, Task>{};

  @override
  Stream<TaskUpdate> get updates => _updates.stream;

  @override
  Future<bool> enqueue(Task task) async {
    enqueued.add(task as DownloadTask);
    active[task.taskId] = task;
    return true;
  }

  /// Like the real one, also finds paused tasks: they are kept until resumed.
  @override
  Future<Task?> taskForId(String taskId) async =>
      active[taskId] ?? paused[taskId];

  /// Tasks paused or failed with a part kept, by id.
  final kept = <String>{};

  /// Tasks paused, by id; the real downloader stores them apart.
  final paused = <String, Task>{};
  final resumed = <DownloadTask>[];
  final pausedTasks = <String>[];
  final cancelledIds = <String>[];

  /// Whether the server lets a task carry on from a part.
  bool canPause = true;

  @override
  Future<bool> resume(DownloadTask task) async {
    paused.remove(task.taskId);
    if (!kept.remove(task.taskId)) return false;
    resumed.add(task);
    active[task.taskId] = task;
    return true;
  }

  /// Like the real one, lists paused tasks too.
  @override
  Future<List<Task>> allTasks({
    String group = FileDownloader.defaultGroup,
    bool includeTasksWaitingToRetry = true,
    bool allGroups = false,
  }) async => [
    for (final t in [...active.values, ...paused.values])
      if (allGroups || t.group == group) t,
  ];

  TaskNotificationTapCallback? onTap;

  @override
  FileDownloader registerCallbacks({
    String group = FileDownloader.defaultGroup,
    TaskStatusCallback? taskStatusCallback,
    TaskProgressCallback? taskProgressCallback,
    TaskNotificationTapCallback? taskNotificationTapCallback,
  }) {
    if (group == FileDownloader.defaultGroup) {
      onTap = taskNotificationTapCallback;
    }
    return this;
  }

  /// The notification's buttons: the platform acts on its own and only
  /// reports it. The paused record stays when a task is resumed this way.
  void pauseFromNotification(Task task) {
    active.remove(task.taskId);
    paused[task.taskId] = task;
    kept.add(task.taskId);
    _updates.add(TaskStatusUpdate(task, TaskStatus.paused));
  }

  void resumeFromNotification(Task task) {
    active[task.taskId] = task;
    _updates
      ..add(TaskStatusUpdate(task, TaskStatus.enqueued))
      ..add(TaskStatusUpdate(task, TaskStatus.running));
  }

  @override
  Future<bool> cancelAll({Iterable<Task>? tasks, String? group}) async {
    for (final task in [...?tasks]) {
      paused.remove(task.taskId);
      await cancelTaskWithId(task.taskId);
    }
    return true;
  }

  @override
  Future<bool> pause(DownloadTask task) async {
    if (!canPause || paused.containsKey(task.taskId)) return false;
    pausedTasks.add(task.taskId);
    active.remove(task.taskId);
    paused[task.taskId] = task;
    kept.add(task.taskId);
    _updates.add(TaskStatusUpdate(task, TaskStatus.paused));
    return true;
  }

  @override
  Future<bool> cancelTaskWithId(String taskId) async {
    cancelledIds.add(taskId);
    if (active.remove(taskId) case final task?) {
      _updates.add(TaskStatusUpdate(task, TaskStatus.canceled));
    }
    return true;
  }

  /// Updates kept while the app was not running.
  final missed = <TaskUpdate>[];

  @override
  Future<void> resumeFromBackground() async {
    missed
      ..forEach(_updates.add)
      ..clear();
  }

  @override
  Future<List<(String, String)>> configure({
    dynamic globalConfig,
    dynamic androidConfig,
    dynamic iOSConfig,
    dynamic desktopConfig,
  }) async => const [];

  @override
  FileDownloader configureNotification({
    TaskNotification? running,
    TaskNotification? complete,
    TaskNotification? error,
    TaskNotification? paused,
    TaskNotification? canceled,
    bool progressBar = false,
    bool tapOpensFile = false,
    String groupNotificationId = '',
  }) => this;

  void progress(Task task, double progress, {double speed = -1}) =>
      _updates.add(TaskProgressUpdate(task, progress, -1, speed));

  void finish(Task task, TaskStatus status) {
    active.remove(task.taskId);
    _updates.add(TaskStatusUpdate(task, status));
  }
}

void main() {
  late Directory dir;
  late _FakeDownloader downloader;
  late BackgroundFileFetcher fetcher;
  late String path;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('fetcher');
    path = p.join(dir.path, 'book', 'part 1.m4b');
    downloader = _FakeDownloader();
    fetcher = BackgroundFileFetcher(
      downloader: downloader,
      isPaused: (id) async => downloader.paused.containsKey(id),
      split: (path) async =>
          (BaseDirectory.root, p.dirname(path), p.basename(path)),
    );
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> fetch({
    void Function(FetchProgress)? onProgress,
    String token = 't',
    String group = 'g',
    String? to,
  }) => fetcher.fetch(
    uri: Uri.parse('https://abs.test/file'),
    headers: {'Authorization': 'Bearer $token'},
    path: to ?? path,
    group: group,
    label: 'Dungeon Crawler Carl',
    onProgress: onProgress,
  );

  Future<void> settle() => pumpEventQueue();

  test('a download may pause, so it outlives the 9-minute task cap', () async {
    final done = fetch();
    await settle();

    final task = downloader.enqueued.single;
    expect(task.allowPause, isTrue);
    expect(task.retries, greaterThan(0));
    downloader.finish(task, TaskStatus.complete);
    await done;
  });

  test(
    'a task left running by an earlier run is waited for, not doubled',
    () async {
      final earlier = DownloadTask(
        taskId: path,
        url: 'https://abs.test/file',
        group: 'g',
      );
      downloader.active[path] = earlier;
      final seen = <FetchProgress>[];

      final done = fetch(onProgress: seen.add);
      await settle();
      downloader
        ..progress(earlier, 0.5, speed: 1.5)
        ..finish(earlier, TaskStatus.complete);
      await done;

      expect(downloader.enqueued, isEmpty);
      expect(seen, [(fraction: 0.5, bytesPerSecond: 1.5e6)]);
    },
  );

  test('the same file gets the same task id on every try', () async {
    for (var i = 0; i < 2; i++) {
      final done = fetch();
      await settle();
      downloader.finish(downloader.enqueued.last, TaskStatus.complete);
      await done;
    }

    expect(downloader.enqueued.map((t) => t.taskId).toSet(), hasLength(1));
  });

  test('a file finished while nobody listened is not fetched again', () async {
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync('audio');

    await fetch();

    expect(downloader.enqueued, isEmpty);
  });

  test('a failed task throws', () async {
    final done = fetch();
    await settle();
    downloader.finish(downloader.enqueued.single, TaskStatus.failed);

    await expectLater(done, throwsA(isA<FetchException>()));
  });

  test('pausing ends the fetch paused, and the next one carries on from the '
      'kept part with fresh headers', () async {
    final first = fetch(token: 'old');
    await settle();
    await fetcher.pause('g');
    await expectLater(first, throwsA(isA<FetchPaused>()));

    final second = fetch(token: 'new');
    await settle();
    expect(downloader.resumed, hasLength(1), reason: 'paused task resumed');
    final resumed = downloader.resumed.single;
    downloader.finish(resumed, TaskStatus.complete);
    await second;

    expect(downloader.enqueued, hasLength(1));
    expect(resumed.headers['Authorization'], 'Bearer new');
  });

  test(
    'a paused task whose part is gone starts over instead of hanging',
    () async {
      final first = fetch();
      await settle();
      await fetcher.pause('g');
      await expectLater(first, throwsA(isA<FetchPaused>()));
      downloader.kept.clear();

      final second = fetch();
      await settle();
      expect(downloader.enqueued, hasLength(2), reason: 'enqueued afresh');
      downloader.finish(downloader.enqueued.last, TaskStatus.complete);
      await second;
    },
  );

  test('a failed task with a kept part is carried on from', () async {
    final first = fetch();
    await settle();
    downloader
      ..kept.add(path)
      ..finish(downloader.enqueued.single, TaskStatus.failed);
    await expectLater(first, throwsA(isA<FetchException>()));

    final second = fetch();
    await settle();
    downloader.finish(downloader.resumed.single, TaskStatus.complete);
    await second;

    expect(downloader.enqueued, hasLength(1));
  });

  test('pausing where the server keeps no part cancels the task', () async {
    downloader.canPause = false;
    final done = fetch();
    await settle();
    await fetcher.pause('g');

    await expectLater(done, throwsA(isA<FetchCancelled>()));
    expect(downloader.cancelledIds, [path]);
  });

  test('a task resumed before and still running after a restart is waited '
      'for, not started twice', () async {
    final earlier = DownloadTask(taskId: path, url: 'https://abs.test/file');
    downloader
      ..active[path] = earlier
      ..kept.add(path);

    final done = fetch();
    await settle();
    downloader.finish(earlier, TaskStatus.complete);
    await done;

    expect(downloader.resumed, isEmpty);
    expect(downloader.enqueued, isEmpty);
  });

  test('one paused before a restart is resumed', () async {
    final earlier = DownloadTask(taskId: path, url: 'https://abs.test/file');
    downloader
      ..paused[path] = earlier
      ..kept.add(path);

    final done = fetch();
    await settle();
    downloader.finish(downloader.resumed.single, TaskStatus.complete);
    await done;
  });

  test('a paused task the platform has not let go of yet is resumed', () async {
    final first = fetch();
    await settle();
    await fetcher.pause('g');
    await expectLater(first, throwsA(isA<FetchPaused>()));
    downloader.active[path] = downloader.enqueued.single;

    final second = fetch();
    await settle();
    expect(downloader.resumed, hasLength(1));
    downloader.finish(downloader.resumed.single, TaskStatus.complete);
    await second;
  });

  test('pausing and cancelling touch only their own group', () async {
    final other = p.join(dir.path, 'other', 'part 1.m4b');
    final mine = fetch();
    final others = fetch(to: other, group: 'h');
    await settle();

    await fetcher.pause('g');
    await expectLater(mine, throwsA(isA<FetchPaused>()));
    expect(downloader.pausedTasks, [path]);

    await fetcher.cancel('h');
    await expectLater(others, throwsA(isA<FetchCancelled>()));
    expect(downloader.cancelledIds, [other]);
  });

  group('from the notification,', () {
    late List<({String group, FetchChange change})> changes;

    setUp(() {
      changes = [];
      fetcher.changes.listen(changes.add);
    });

    test('pausing ends the fetch paused', () async {
      final done = fetch();
      await settle();
      downloader.pauseFromNotification(downloader.enqueued.single);

      await expectLater(done, throwsA(isA<FetchPaused>()));
      expect(changes, isEmpty, reason: 'the fetch told it already');
    });

    test('cancelling ends the fetch cancelled', () async {
      final done = fetch();
      await settle();
      downloader.finish(downloader.enqueued.single, TaskStatus.canceled);

      await expectLater(done, throwsA(isA<FetchCancelled>()));
      expect(changes, isEmpty, reason: 'the fetch told it already');
    });

    test('resuming is told, and the next fetch waits for that task', () async {
      final first = fetch();
      await settle();
      final task = downloader.enqueued.single;
      downloader.pauseFromNotification(task);
      await expectLater(first, throwsA(isA<FetchPaused>()));

      downloader.resumeFromNotification(task);
      await settle();
      expect(changes.toSet(), {(group: 'g', change: FetchChange.resumed)});

      final second = fetch();
      await settle();
      downloader.finish(task, TaskStatus.complete);
      await second;
      expect(downloader.resumed, isEmpty, reason: 'already running');
      expect(downloader.enqueued, hasLength(1));
    });

    test('what happened while the app was closed is told by start', () async {
      DownloadTask task(String id) => DownloadTask(
        taskId: id,
        url: 'https://abs.test/$id',
        metaData: 'group $id',
      );
      downloader.missed
        ..add(TaskStatusUpdate(task('a'), TaskStatus.paused))
        ..add(TaskStatusUpdate(task('b'), TaskStatus.canceled))
        ..add(TaskStatusUpdate(task('c'), TaskStatus.complete));

      await fetcher.start();

      expect(changes, [
        (group: 'group a', change: FetchChange.paused),
        (group: 'group b', change: FetchChange.cancelled),
      ]);
    });

    test('a tap is told, also one from before anybody listened', () async {
      final task = DownloadTask(url: 'https://abs.test/file');
      downloader.onTap!(task, NotificationType.running);

      var taps = 0;
      fetcher.notificationTaps.listen((_) => taps++);
      await settle();
      expect(taps, 1);

      downloader.onTap!(task, NotificationType.paused);
      await settle();
      expect(taps, 2);
    });
  });

  test('the task is named for the notification', () async {
    final done = fetch();
    await settle();
    final task = downloader.enqueued.single;
    downloader.finish(task, TaskStatus.complete);
    await done;

    expect(task.displayName, 'Dungeon Crawler Carl');
  });
}
