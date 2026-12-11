import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/extensions/date_format.dart';

void main() {
  final now = DateTime(2026, 12, 11);

  test('a date this year shows day and month', () {
    expect(DateTime(2026, 3, 1).shortDate(now: now), '1 Mar');
  });

  test('a date in another year adds the year', () {
    expect(DateTime(2025, 12, 31).shortDate(now: now), '31 Dec 2025');
  });
}
