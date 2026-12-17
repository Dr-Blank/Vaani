import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

void main() {
  test('reads ISO 8601', () {
    expect(
      parseLooseDate('2024-01-02T03:04:05Z'),
      DateTime.utc(2024, 1, 2, 3, 4, 5),
    );
  });

  test('reads RSS (RFC 822) dates, zone included', () {
    expect(
      parseLooseDate('Mon, 01 Jan 2024 00:00:00 GMT'),
      DateTime.utc(2024, 1, 1),
    );
    expect(
      parseLooseDate('Tue, 2 Jan 2024 10:30:00 +0530'),
      DateTime.utc(2024, 1, 2, 5),
    );
    expect(
      parseLooseDate('2 Jan 24 10:30 EST'),
      DateTime.utc(2024, 1, 2, 10, 30),
    );
  });

  test('reads a bare year', () {
    expect(parseLooseDate('2024'), DateTime(2024));
  });

  test('is null for blank or unreadable text', () {
    expect(parseLooseDate(''), isNull);
    expect(parseLooseDate('   '), isNull);
    expect(parseLooseDate('not a date'), isNull);
  });
}
