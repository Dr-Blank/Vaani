import 'package:http_parser/http_parser.dart';
import 'package:json_annotation/json_annotation.dart';

import '../models/utils/cron_expression.dart';
import 'precise_duration.dart';

const _converters = <JsonConverter<dynamic, dynamic>>[
  DateTimeEpochConverter(),
  DurationPreciseSecondsConverter(),
  CronExpressionConverter(),
];

const jsonConverters = JsonSerializable(converters: _converters);

const requestToJson = JsonSerializable(
  createFactory: false,
  explicitToJson: true,
  converters: _converters,
);

const requestToJsonRemoveNull = JsonSerializable(
  createFactory: false,
  explicitToJson: true,
  includeIfNull: false,
  converters: _converters,
);

class BoolBinaryConverter implements JsonConverter<bool, int> {
  const BoolBinaryConverter();

  @override
  bool fromJson(int json) => json == 1;

  @override
  int toJson(bool object) => object ? 1 : 0;
}

class DateTimeEpochConverter implements JsonConverter<DateTime, int> {
  const DateTimeEpochConverter();

  @override
  DateTime fromJson(int json) => DateTime.fromMillisecondsSinceEpoch(json);

  @override
  int toJson(DateTime object) => object.millisecondsSinceEpoch;
}

/// Parses free-form date strings, such as podcast release dates copied
/// verbatim from an RSS feed (`Mon, 01 Jan 2024 00:00:00 GMT`), a bare year,
/// or an empty string. Returns null instead of throwing when the value cannot
/// be parsed.
class LenientDateTimeConverter implements JsonConverter<DateTime?, Object?> {
  const LenientDateTimeConverter();

  @override
  DateTime? fromJson(Object? json) {
    if (json is int) return DateTime.fromMillisecondsSinceEpoch(json);
    if (json is! String) return null;
    final value = json.trim();
    if (value.isEmpty) return null;

    final iso = DateTime.tryParse(value);
    if (iso != null) return iso;

    final year = int.tryParse(value);
    if (year != null && value.length == 4) return DateTime(year);

    try {
      return parseHttpDate(value);
    } on FormatException {
      return _parseRfc822(value);
    }
  }

  @override
  Object? toJson(DateTime? object) => object?.toIso8601String();
}

const _months = {
  'jan': 1,
  'feb': 2,
  'mar': 3,
  'apr': 4,
  'may': 5,
  'jun': 6,
  'jul': 7,
  'aug': 8,
  'sep': 9,
  'oct': 10,
  'nov': 11,
  'dec': 12,
};

final _rfc822 = RegExp(
  r'^(?:[A-Za-z]{3},?\s+)?(\d{1,2})\s+([A-Za-z]{3})[a-z]*\s+(\d{2,4})'
  r'(?:\s+(\d{1,2}):(\d{2})(?::(\d{2}))?)?'
  r'(?:\s+([+-]\d{4}|[A-Za-z]+))?$',
);

/// RSS dates are RFC 822, which [parseHttpDate] only accepts in its strict
/// RFC 1123 GMT form. Handles numeric offsets, two digit years and
/// single digit days; named zones other than GMT/UTC/Z are treated as UTC.
DateTime? _parseRfc822(String value) {
  final m = _rfc822.firstMatch(value);
  if (m == null) return null;
  final month = _months[m[2]!.toLowerCase()];
  if (month == null) return null;
  var year = int.parse(m[3]!);
  if (year < 100) year += year < 70 ? 2000 : 1900;
  final utc = DateTime.utc(
    year,
    month,
    int.parse(m[1]!),
    int.parse(m[4] ?? '0'),
    int.parse(m[5] ?? '0'),
    int.parse(m[6] ?? '0'),
  );
  final zone = m[7];
  if (zone == null || !(zone.startsWith('+') || zone.startsWith('-'))) {
    return utc;
  }
  final sign = zone.startsWith('-') ? -1 : 1;
  final offset = Duration(
    hours: int.parse(zone.substring(1, 3)),
    minutes: int.parse(zone.substring(3, 5)),
  );
  return utc.subtract(offset * sign);
}

class DurationPreciseSecondsConverter implements JsonConverter<Duration, num> {
  const DurationPreciseSecondsConverter();

  @override
  Duration fromJson(num json) =>
      PreciseDuration.fromPreciseSeconds(json.toDouble());

  @override
  num toJson(Duration object) => object.inPreciseSeconds;
}

class DurationMsConverter implements JsonConverter<Duration, int> {
  const DurationMsConverter();

  @override
  Duration fromJson(int json) => Duration(milliseconds: json);

  @override
  int toJson(Duration object) => object.inMilliseconds;
}

class DurationSecConverter implements JsonConverter<Duration, int> {
  const DurationSecConverter();

  @override
  Duration fromJson(int json) => Duration(seconds: json);

  @override
  int toJson(Duration object) => object.inSeconds;
}

class DurationMinConverter implements JsonConverter<Duration, int> {
  const DurationMinConverter();

  @override
  Duration fromJson(int json) => Duration(minutes: json);

  @override
  int toJson(Duration object) => object.inMinutes;
}

class CronExpressionConverter implements JsonConverter<CronExpression, String> {
  const CronExpressionConverter();

  @override
  CronExpression fromJson(String json) => CronExpression.parse(json);

  @override
  String toJson(CronExpression object) => object.toString();
}
