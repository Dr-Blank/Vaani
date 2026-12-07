import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/server_url.dart';

void main() {
  group('parseServerUrl', () {
    test('adds https when no scheme is typed', () {
      expect(
        parseServerUrl(' abs.example.com:8443/abs/ '),
        Uri.parse('https://abs.example.com:8443/abs/'),
      );
    });

    test('keeps a typed http scheme', () {
      expect(
        parseServerUrl('http://192.168.1.5:13378'),
        Uri.parse('http://192.168.1.5:13378'),
      );
    });

    test('refuses what is not a web server address', () {
      expect(parseServerUrl(''), isNull);
      expect(parseServerUrl('https://'), isNull);
      expect(parseServerUrl('ftp://abs.example.com'), isNull);
    });
  });

  group('isPlainHttpOffLan', () {
    test('https is never flagged', () {
      expect(isPlainHttpOffLan(Uri.parse('https://abs.example.com')), false);
    });

    test('plain http on the LAN is not flagged', () {
      for (final host in [
        'localhost',
        'nas',
        'nas.local',
        'abs.home.arpa',
        '10.0.0.4',
        '172.20.1.1',
        '192.168.1.5',
        '100.101.102.103',
        '[fd12:3456::1]',
        '[::1]',
      ]) {
        expect(
          isPlainHttpOffLan(Uri.parse('http://$host:13378')),
          false,
          reason: host,
        );
      }
    });

    test('plain http to a public host is flagged', () {
      for (final host in ['abs.example.com', '8.8.8.8', '172.32.0.1']) {
        expect(
          isPlainHttpOffLan(Uri.parse('http://$host')),
          true,
          reason: host,
        );
      }
    });
  });
}
