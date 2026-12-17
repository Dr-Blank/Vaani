import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:logging_appenders/logging_appenders.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
import 'package:vaani/features/logging/providers/logs_provider.dart';

void main() {
  test('Should parse log line', () async {
    final formatter = DefaultLogRecordFormatter();
    final logRecord = LogRecord(
      Level.INFO,
      'getting location for name: "logs"',
      'GoRouter',
    );
    final expected = parseLogLine(formatter.format(logRecord));
    expect(logRecord.message, expected.message);
    expect(logRecord.level, expected.level);
    expect(logRecord.loggerName, expected.loggerName);
  });

  group('lines written before a secret was known', () {
    late Directory dir;
    late ProviderContainer container;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('vaani-logs-');
      addTearDown(() => dir.deleteSync(recursive: true));
      File('${dir.path}/vaani.log').writeAsStringSync(
        '2026-12-12 10:00:00.000000 INFO AbsBackend - opened with '
        'opaque-old-token\n',
      );
      container = ProviderContainer.test(
        overrides: [
          logFilePathProvider.overrideWith((ref) => '${dir.path}/vaani.log'),
          logRedactorProvider.overrideWithValue(
            LogRedactor(hideIdentity: true)..addSecrets(['opaque-old-token']),
          ),
        ],
      );
    });

    test('are hidden on the Logs page', () async {
      final records = await container.read(logsProvider.future);

      expect(records.single.message, 'opened with <token>');
    });

    test('are hidden in the shared zip', () async {
      final zipPath = await container
          .read(logsProvider.notifier)
          .getZipFilePath(into: dir);

      final archive = ZipDecoder().decodeBytes(File(zipPath).readAsBytesSync());
      final log = utf8.decode(archive.findFile('vaani.log')!.content);
      expect(log, isNot(contains('opaque-old-token')));
      expect(log, contains('opened with <token>'));
    });
  });

  test('a log that fails to load shows the error, not a spinner, so the '
      'page offers Retry', () async {
    final dir = Directory.systemTemp.createTempSync('vaani-logs-');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/vaani.log')..writeAsStringSync('line\n');
    Process.runSync('chmod', ['000', file.path]);
    final container = ProviderContainer.test(
      overrides: [logFilePathProvider.overrideWith((ref) => file.path)],
    );
    container.listen(logsProvider, (_, _) {});
    await pumpEventQueue();

    final state = container.read(logsProvider);
    expect(state.error, isA<FileSystemException>());
    expect(state.isLoading, isFalse);
  });
}
