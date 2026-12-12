import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/extensions/duration_format.dart';

void main() {
  group('clockFormat', () {
    test('hours, minutes and seconds', () {
      expect(
        const Duration(hours: 2, minutes: 10, seconds: 5).clockFormat,
        '2:10:05',
      );
    });

    test('under an hour leaves out the hours', () {
      expect(const Duration(minutes: 45, seconds: 12).clockFormat, '45:12');
      expect(const Duration(seconds: 7).clockFormat, '0:07');
    });

    test('long books keep counting hours', () {
      expect(const Duration(hours: 31, minutes: 2).clockFormat, '31:02:00');
    });
  });
}
