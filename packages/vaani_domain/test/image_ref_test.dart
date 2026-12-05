import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  final server = Uri.parse('https://abs.example');
  const path = 'api/items/li_1/cover';

  test('adds width and format under the server parameter names', () {
    const ref = ImageRef(
      path: path,
      widthParam: 'width',
      formatParam: 'format',
    );
    expect(
      ref.resolve(server, width: 400, format: ImageFormat.webp).toString(),
      'https://abs.example/api/items/li_1/cover?width=400&format=webp',
    );
  });

  test('ignores a size the server cannot apply', () {
    const ref = ImageRef(path: path);
    expect(
      ref.resolve(server, width: 400, format: ImageFormat.webp).toString(),
      'https://abs.example/api/items/li_1/cover',
    );
  });

  test('keeps a reverse-proxy subpath, with or without a trailing slash', () {
    const ref = ImageRef(path: path, widthParam: 'width');
    for (final base in ['https://host:8443/abs', 'https://host:8443/abs/']) {
      expect(
        ref.resolve(Uri.parse(base), width: 200).toString(),
        'https://host:8443/abs/api/items/li_1/cover?width=200',
        reason: base,
      );
    }
  });

  test('keeps percent escapes in the subpath', () {
    const ref = ImageRef(path: path);
    expect(
      ref.resolve(Uri.parse('https://host/my%20library/')).toString(),
      'https://host/my%20library/api/items/li_1/cover',
    );
  });

  test('follows a change of server URL', () {
    const ref = ImageRef(path: path);
    expect(
      ref.resolve(Uri.parse('http://192.168.1.5:13378')).toString(),
      'http://192.168.1.5:13378/api/items/li_1/cover',
    );
    expect(
      ref.resolve(Uri.parse('https://books.example.org')).toString(),
      'https://books.example.org/api/items/li_1/cover',
    );
  });

  test('drops the query and fragment of the base', () {
    const ref = ImageRef(path: path);
    expect(
      ref.resolve(Uri.parse('https://abs.example/?x=1#top')).toString(),
      'https://abs.example/api/items/li_1/cover',
    );
  });
}
