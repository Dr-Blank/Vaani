import 'package:shelfsdk/src/models/schemas/media_metadata.dart';
import 'package:shelfsdk/src/utils/json_converters.dart';
import 'package:test/test.dart';

void main() {
  const c = LenientDateTimeConverter();

  test('parses ISO 8601', () {
    expect(
      c.fromJson('2024-01-02T03:04:05Z'),
      DateTime.utc(2024, 1, 2, 3, 4, 5),
    );
  });

  test('parses RSS RFC 822 dates', () {
    expect(
      c.fromJson('Mon, 01 Jan 2024 00:00:00 GMT'),
      DateTime.utc(2024, 1, 1),
    );
    expect(
      c.fromJson('Tue, 2 Jan 2024 10:30:00 +0530'),
      DateTime.utc(2024, 1, 2, 5),
    );
    expect(c.fromJson('2 Jan 24 10:30 EST'), DateTime.utc(2024, 1, 2, 10, 30));
  });

  test('parses bare year', () {
    expect(c.fromJson('2024'), DateTime(2024));
  });

  test('returns null for empty, garbage or non-string', () {
    expect(c.fromJson(''), isNull);
    expect(c.fromJson('not a date'), isNull);
    expect(c.fromJson(null), isNull);
    expect(c.fromJson(true), isNull);
  });

  test('podcast metadata with RSS releaseDate no longer throws', () {
    final m = MediaMetadata.fromJson({
      'type': 'podcast',
      'title': 'x',
      'author': 'a',
      'releaseDate': 'Mon, 01 Jan 2024 00:00:00 GMT',
    });
    expect(m, isA<PodcastMetadata>());
    expect((m as PodcastMetadata).releaseDate, DateTime.utc(2024, 1, 1));
  });
}
