import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  final base = Uri.parse('https://abs.example/api/items/li_1/cover?ts=1');

  test('adds width and format under the server parameter names', () {
    final ref = ImageRef(url: base, widthParam: 'width', formatParam: 'format');
    expect(
      ref.uri(width: 400, format: ImageFormat.webp).toString(),
      'https://abs.example/api/items/li_1/cover?ts=1&width=400&format=webp',
    );
  });

  test('ignores a size the server cannot apply', () {
    final ref = ImageRef(url: base);
    expect(ref.uri(width: 400, format: ImageFormat.webp), base);
  });

  test('without arguments returns the url as is', () {
    final ref = ImageRef(url: base, widthParam: 'width');
    expect(ref.uri(), base);
  });
}
