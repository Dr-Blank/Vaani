import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart' show noRetry;
import 'package:vaani/features/logging/core/logger.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
part 'logs_provider.g.dart';

final _logger = Logger('Logs');

@Riverpod(keepAlive: true)
Future<String> logFilePath(Ref ref) => getLoggingFilePath();

/// The log file's lines, each run through the current redactor again: a line
/// may have been written before the secret in it was known.
@Riverpod(retry: noRetry)
class Logs extends _$Logs {
  @override
  Future<List<LogRecord>> build() async {
    final lines = await _redactedLines();
    return lines.map(parseLogLine).toList();
  }

  Future<List<String>> _redactedLines() async {
    final file = File(await ref.read(logFilePathProvider.future));
    if (!file.existsSync()) return [];
    final redactor = ref.read(logRedactorProvider);
    return [for (final line in await file.readAsLines()) redactor.redact(line)];
  }

  Future<void> clear() async {
    final file = File(await ref.read(logFilePathProvider.future));
    await file.writeAsString('');
    state = AsyncData([]);
  }

  /// Zips the redacted log into [into], the temporary folder by default,
  /// and returns the zip's path.
  Future<String> getZipFilePath({Directory? into}) async {
    final dir = into ?? await getTemporaryDirectory();
    final targetZipPath = '${dir.path}/${generateZipFileName()}';
    final lines = await _redactedLines();
    if (lines.isEmpty) _logger.warning('Log file is empty or missing');
    final bytes = utf8.encode(lines.map((l) => '$l\n').join());
    final encoder = ZipFileEncoder()..create(targetZipPath);
    encoder.addArchiveFile(ArchiveFile.bytes('vaani.log', bytes));
    await encoder.close();
    return targetZipPath;
  }
}

String generateZipFileName() {
  return 'vaani-${DateTime.now().microsecondsSinceEpoch}.zip';
}

Level parseLevel(String level) {
  return Level.LEVELS.firstWhere(
    (l) => l.name == level,
    orElse: () => Level.ALL,
  );
}

LogRecord parseLogLine(String line) {
  // 2024-10-03 00:48:58.012400 INFO GoRouter - getting location for name: "logs"

  final RegExp logLineRegExp = RegExp(
    r'(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{6}) (\w+) (\w+) - (.+)',
  );

  final match = logLineRegExp.firstMatch(line);
  if (match == null) {
    // return as is
    return LogRecord(Level.ALL, line, 'Unknown');
  }

  final timeString = match.group(1)!;
  final levelString = match.group(2)!;
  final loggerName = match.group(3)!;
  final message = match.group(4)!;

  final time = DateTime.parse(timeString);
  final level = parseLevel(levelString);

  return LogRecord(level, message, loggerName, time);
}
