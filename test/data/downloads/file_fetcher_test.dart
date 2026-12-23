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
      if (t.group == group) t,
  ];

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

  @override
  Future<void> resumeFromBackground() async {}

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
      split: (path) async =>
          (BaseDirectory.root, p.dirname(path), p.basename(path)),
    );
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> fetch({
    void Function(FetchProgress)? onProgress,
    String token = 't',
  }) => fetcher.fetch(
    uri: Uri.parse('https://abs.test/file'),
    headers: {'Authorization': 'Bearer $token'},
    path: path,
    group: 'g',
    label: 'Dungeon Crawler Carl',
    onProgress: onProgress,
  );

  Future<void> settle() => Future<void>.delayed(Duration.zero);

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

    await expectLater(done, throwsA(isA<FetchException>()));
    expect(downloader.cancelledIds, [path]);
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
