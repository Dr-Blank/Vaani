import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:vaani/features/logging/core/logger.dart';

void main() {
  late List<LogRecord> records;

  setUp(() {
    final flutterOnError = FlutterError.onError;
    final platformOnError = PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = flutterOnError;
      PlatformDispatcher.instance.onError = platformOnError;
    });
    records = [];
    final sub = Logger('uncaught-test').onRecord.listen(records.add);
    addTearDown(sub.cancel);
    hierarchicalLoggingEnabled = true;
    Logger('uncaught-test').level = Level.ALL;
  });

  test('a framework error goes to the log with its stack', () {
    logUncaughtErrors(Logger('uncaught-test'), presentInDebug: false);
    final stack = StackTrace.fromString('#0 build (widget.dart:1)');

    FlutterError.onError!(
      FlutterErrorDetails(exception: Exception('layout broke'), stack: stack),
    );

    expect(records, hasLength(1));
    expect(records.single.level, Level.SHOUT);
    expect(records.single.error.toString(), contains('layout broke'));
    expect(records.single.stackTrace, stack);
  });

  test('an error no zone caught goes to the log and counts as handled', () {
    logUncaughtErrors(Logger('uncaught-test'), presentInDebug: false);
    final stack = StackTrace.fromString('#0 later (async.dart:1)');

    final handled = PlatformDispatcher.instance.onError!(
      StateError('lost future'),
      stack,
    );

    expect(handled, isTrue);
    expect(records.single.level, Level.SHOUT);
    expect(records.single.error, isA<StateError>());
    expect(records.single.stackTrace, stack);
  });
}
