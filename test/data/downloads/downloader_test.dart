import 'dart:convert';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/downloads/downloader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('on Android, paused tasks are those the platform reports', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    const channel = MethodChannel('com.bbflight.background_downloader');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final paused = DownloadTask(taskId: 'a', url: 'https://abs.test/a');
    messenger.setMockMethodCallHandler(
      channel,
      (call) async =>
          call.method == 'pausedTasks' ? [jsonEncode(paused.toJson())] : null,
    );
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    expect((await downloaderStorage.retrievePausedTask('a'))?.taskId, 'a');
    expect(await downloaderStorage.retrievePausedTask('b'), isNull);
  });
}
