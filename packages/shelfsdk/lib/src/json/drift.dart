import 'package:logging/logging.dart';

final _logger = Logger('shelfsdk.drift');

/// A field in a server reply that did not have the shape the client expects:
/// present with the wrong type, a required field missing, or an enum value
/// the client does not know.
final class DriftEvent {
  const DriftEvent({
    required this.path,
    required this.key,
    required this.expected,
    required this.actual,
  });

  /// Where the map holding [key] sits in the reply, e.g. `item.media`.
  final String path;
  final String key;

  /// What the reader wanted, e.g. `String` or `MediaType`.
  final String expected;

  /// The value found; `null` when the field was missing.
  final Object? actual;

  String get location => path.isEmpty ? key : '$path.$key';

  @override
  String toString() =>
      'DriftEvent($location: expected $expected, got '
      '${actual == null ? 'nothing' : actual.runtimeType})';
}

typedef DriftReporter = void Function(DriftEvent event);

/// Where readers send [DriftEvent]s. The app logs them and carries on with
/// the fallback value; tests set a reporter that throws, so any drift in a
/// fixture fails loudly.
abstract final class JsonDrift {
  static DriftReporter reporter = logDrift;

  static void logDrift(DriftEvent event) => _logger.warning(event.toString());

  static void report(DriftEvent event) => reporter(event);
}
