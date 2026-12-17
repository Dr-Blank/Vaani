import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  group('serverRoot', () {
    test('adds the trailing slash once', () {
      expect(
        serverRoot(Uri.parse('https://h/abs')).toString(),
        'https://h/abs/',
      );
      expect(
        serverRoot(Uri.parse('https://h/abs/')).toString(),
        'https://h/abs/',
      );
      expect(serverRoot(Uri.parse('https://h')).toString(), 'https://h/');
    });

    test('keeps port and user info, drops query and fragment', () {
      expect(
        serverRoot(Uri.parse('https://u:p@h:8443/abs?x=1#f')).toString(),
        'https://u:p@h:8443/abs/',
      );
    });
  });

  group('resolveOnServer', () {
    test('resolves a path with or without a leading slash under a subpath', () {
      for (final path in [
        '/public/session/s/track/1',
        'public/session/s/track/1',
      ]) {
        expect(
          resolveOnServer(Uri.parse('https://h/abs'), path).toString(),
          'https://h/abs/public/session/s/track/1',
          reason: path,
        );
      }
    });

    test('adds a query, and none when it is empty', () {
      final server = Uri.parse('https://h');
      expect(
        resolveOnServer(server, 'api/x', {'width': '200'}).toString(),
        'https://h/api/x?width=200',
      );
      expect(
        resolveOnServer(server, 'api/x', {}).toString(),
        'https://h/api/x',
      );
    });
  });
}
