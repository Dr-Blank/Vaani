import '../errors.dart';
import 'dates.dart';
import 'drift.dart';

typedef JsonMap = Map<String, Object?>;

final _paths = Expando<String>('json path');

/// The largest distance from the epoch a [DateTime] can hold.
const _maxEpochMs = 8640000000000000;

/// Tolerant field readers for server replies.
///
/// A field that is missing or null gives `null` (or the stated default)
/// silently. A field present with the wrong type gives the same fallback and
/// reports a [DriftEvent], so one odd field never fails a whole reply.
/// Only [id] throws: without an id the object is useless.
extension JsonReaders on JsonMap {
  /// Where this map sits in its reply, for drift reports.
  String get jsonPath => _paths[this] ?? '';

  /// Marks this map as the root of a reply named [path], e.g. `GET items/:id`.
  JsonMap at(String path) {
    _paths[this] = path;
    return this;
  }

  String _childPath(String key) => jsonPath.isEmpty ? key : '$jsonPath.$key';

  T? _drift<T>(String key, String expected) {
    JsonDrift.report(
      DriftEvent(
        path: jsonPath,
        key: key,
        expected: expected,
        actual: this[key],
      ),
    );
    return null;
  }

  String? str(String key) => switch (this[key]) {
    null => null,
    final String v => v,
    _ => _drift(key, 'String'),
  };

  /// A finite number, given as a number or a numeric string. NaN and
  /// infinities count as wrong: converting them throws.
  num? _number(String key, String expected) {
    final n = switch (this[key]) {
      null => null,
      final num v => v,
      final String v => num.tryParse(v.trim()),
      _ => null,
    };
    if (n != null && n.isFinite) return n;
    return this[key] == null ? null : _drift(key, expected);
  }

  /// Accepts whole or fractional numbers (truncated) and numeric strings.
  int? int_(String key) => _number(key, 'int')?.toInt();

  /// Accepts numbers and numeric strings.
  double? double_(String key) => _number(key, 'double')?.toDouble();

  /// Accepts `true`/`false`, `1`/`0`, and those as strings.
  bool? bool_(String key) => switch (this[key]) {
    null => null,
    final bool v => v,
    1 || '1' || 'true' => true,
    0 || '0' || 'false' => false,
    _ => _drift(key, 'bool'),
  };

  /// Epoch milliseconds, as a number or numeric string, to local time.
  DateTime? dateMs(String key) => switch (int_(key)) {
    null => null,
    final ms when ms.abs() <= _maxEpochMs =>
      DateTime.fromMillisecondsSinceEpoch(ms),
    _ => _drift(key, 'epoch ms'),
  };

  /// A date given as epoch ms or as free text ([parseLooseDate]: RSS, ISO,
  /// a bare year). Blank text is silent; unreadable text is reported.
  DateTime? dateLoose(String key) => switch (this[key]) {
    null => null,
    num _ => dateMs(key),
    final String v when v.trim().isEmpty => null,
    final String v => parseLooseDate(v) ?? _drift(key, 'date'),
    _ => _drift(key, 'date'),
  };

  /// Seconds, possibly fractional, to a [Duration] with microsecond detail.
  Duration? durationSec(String key) => switch (double_(key)) {
    null => null,
    final s => Duration(
      microseconds: (s * Duration.microsecondsPerSecond).round(),
    ),
  };

  /// A nested object the client expects to be there. Missing or of the wrong
  /// type gives an empty map and a report, so its fields read as missing.
  JsonMap obj(String key) {
    if (this[key] case final Map<String, Object?> v) return _child(v, key);
    _drift<void>(key, 'object');
    return _child(<String, Object?>{}, key);
  }

  /// A nested object that may be absent.
  JsonMap? objOrNull(String key) => switch (this[key]) {
    null => null,
    final Map<String, Object?> v => _child(v, key),
    _ => _drift(key, 'object'),
  };

  JsonMap _child(JsonMap child, String key) {
    _paths[child] = _childPath(key);
    return child;
  }

  /// A list of objects, each read with [read]. Entries that are not objects,
  /// or whose [read] throws [AbsParseException], are reported and skipped.
  List<T> list<T>(String key, T Function(JsonMap json) read) {
    final value = this[key];
    if (value == null) return const [];
    if (value is! List) return _drift(key, 'list') ?? const [];
    final result = <T>[];
    for (final (i, entry) in value.indexed) {
      final entryKey = '$key[$i]';
      if (entry is! Map<String, Object?>) {
        _reportEntry(entryKey, 'object', entry);
        continue;
      }
      _paths[entry] = _childPath(entryKey);
      try {
        result.add(read(entry));
      } on AbsParseException catch (e) {
        JsonDrift.report(
          DriftEvent(
            path: jsonPath,
            key: entryKey,
            expected: e.message,
            actual: entry,
          ),
        );
      }
    }
    return result;
  }

  /// A list of strings; other entries are reported and skipped.
  List<String> strList(String key) {
    final value = this[key];
    if (value == null) return const [];
    if (value is! List) return _drift(key, 'list') ?? const [];
    final result = <String>[];
    for (final (i, entry) in value.indexed) {
      if (entry is String) {
        result.add(entry);
      } else {
        _reportEntry('$key[$i]', 'String', entry);
      }
    }
    return result;
  }

  void _reportEntry(String key, String expected, Object? actual) =>
      JsonDrift.report(
        DriftEvent(
          path: jsonPath,
          key: key,
          expected: expected,
          actual: actual,
        ),
      );

  /// The enum value whose `name` matches; [fallback] when missing, and also
  /// (with a report) for a value this client does not know.
  T enumOr<T extends Enum>(String key, List<T> values, T fallback) {
    final value = this[key];
    if (value == null) return fallback;
    if (value is String) {
      for (final v in values) {
        if (v.name == value) return v;
      }
    }
    return _drift(key, T.toString()) ?? fallback;
  }

  /// An identity field. Throws [AbsParseException] when it is missing, blank
  /// or not a string or number. A whole double reads like the int (`12`).
  String id(String key) => switch (this[key]) {
    final String v when v.trim().isNotEmpty => v,
    final int v => '$v',
    final double v when v.isFinite && v == v.truncateToDouble() =>
      '${v.toInt()}',
    final double v when v.isFinite => '$v',
    _ => throw AbsParseException(
      'missing id `$key`',
      location: _childPath(key),
    ),
  };
}
