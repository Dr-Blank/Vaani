import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';

void main() {
  const kb = 1024;
  const mb = 1024 * kb;
  const gb = 1024 * mb;

  test('picks the largest unit that keeps the number at least 1', () {
    expect(0.readableFileSize, '0 B');
    expect(1023.readableFileSize, '1023 B');
    expect(kb.readableFileSize, '1 KB');
    expect((12 * kb + 900).readableFileSize, '12 KB');
    expect((460 * mb + 700 * kb).readableFileSize, '460 MB');
    expect((1023 * mb).readableFileSize, '1023 MB');
  });

  test('gigabytes and up keep one decimal, dropped when zero', () {
    expect(gb.readableFileSize, '1 GB');
    expect((gb + 400 * mb).readableFileSize, '1.4 GB');
    expect((2 * gb + 10 * mb).readableFileSize, '2 GB');
    expect((3 * 1024 * gb).readableFileSize, '3 TB');
  });
}
