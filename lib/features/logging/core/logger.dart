import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:logging_appenders/logging_appenders.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/shared/extensions/duration_format.dart';

Future<String> getLoggingFilePath() async {
  final Directory directory = await getApplicationDocumentsDirectory();
  return '${directory.path}/vaani.log';
}

/// Filters every log line before it is written. Debug builds keep server
/// addresses and usernames, which help when debugging.
final logRedactor = LogRedactor(hideIdentity: !kDebugMode);

Future<void> initLogging() async {
  final formatter = RedactingFormatter(
    const DefaultLogRecordFormatter(),
    logRedactor,
  );
  Logger.root.level = kReleaseMode ? Level.INFO : Level.FINE;
  RotatingFileAppender(
    baseFilePath: await getLoggingFilePath(),
    formatter: formatter,
  ).attachToLogger(Logger.root);
  if (!kReleaseMode) {
    Logger.root.onRecord.listen((record) {
      debugPrint(
        logRedactor.redact(
          '${record.loggerName}: ${record.level.name}: ${record.time.time}: ${record.message}'
          '${record.error == null ? '' : '\n${record.error}'}'
          '${record.stackTrace == null ? '' : '\n${record.stackTrace}'}',
        ),
      );
    });
  }
  logUncaughtErrors(Logger('uncaught'));
}

/// Sends errors nothing caught to [logger], so they are redacted and reach
/// the log file that users share. Flutter's own handling prints them raw to
/// the console, which other apps can read on Android; [presentInDebug]
/// keeps it in debug builds for the error screen and full details.
void logUncaughtErrors(Logger logger, {bool presentInDebug = kDebugMode}) {
  FlutterError.onError = (details) {
    logger.shout(
      'Uncaught framework error: ${details.context ?? ''}',
      details.exception,
      details.stack,
    );
    if (presentInDebug) FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    logger.shout('Uncaught error', error, stack);
    return true;
  };
}

/// Runs the whole formatted record, error and stack trace included, through
/// [redactor].
class RedactingFormatter extends LogRecordFormatter {
  const RedactingFormatter(this.inner, this.redactor);

  final LogRecordFormatter inner;
  final LogRedactor redactor;

  @override
  StringBuffer formatToStringBuffer(LogRecord rec, StringBuffer sb) =>
      sb..write(redactor.redact(inner.format(rec)));
}
