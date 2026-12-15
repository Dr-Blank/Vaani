import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:logging_appenders/logging_appenders.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/core/logger.dart';
import 'package:vaani_domain/vaani_domain.dart';

const jwt = 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VySWQiOiJhYmMifQ.c2lnbmF0dXJlLXZhbHVl';

Account account(String host, String username, String userId) => Account(
  id: AccountId('id-$userId'),
  kind: BackendKind.audiobookshelf,
  serverUrl: Uri.parse('https://$host:13378/'),
  userId: userId,
  username: username,
);

void main() {
  group('in every build', () {
    final redactor = LogRedactor(hideIdentity: false)
      ..addAccounts([account('abs.example.org', 'alice', 'user-uuid-1')])
      ..addSecrets(['stored-access-token', 'stored-api-key']);

    test('hides stored tokens and keys', () {
      expect(
        redactor.redact('opened with stored-access-token, stored-api-key'),
        'opened with <token>, <token>',
      );
    });

    test('hides token-shaped values it was never told about', () {
      final text = redactor.redact(
        'reply {"accessToken": "a1", "refresh_token":"r1", "password": "pw"} '
        'url /cover?token=t1&w=200 '
        'form /login?password=p2&secret=s2 '
        'header Authorization: Bearer b1 '
        'jwt $jwt '
        'link https://bob:hunter2@abs.example.org/x '
        'callback vaani://login/callback?code=c1&state=s1',
      );

      for (final secret in [
        'a1', 'r1', 'pw', 't1', 'p2', 's2', 'b1', jwt, 'hunter2', //
      ]) {
        expect(text, isNot(contains(secret)), reason: secret);
      }
      expect(text, isNot(contains('code=c1')));
      expect(text, contains('"accessToken": "<token>"'));
      expect(text, contains('w=200'));
    });

    test('hides OpenID state and PKCE values', () {
      final text = redactor.redact(
        'callback vaani://login/callback?code=c1&state=st4te1 '
        'authorize /auth/openid?code_challenge=ch4llenge&state=st4te2 '
        'exchange ?code_verifier=ver1fier&state=st4te3',
      );

      for (final secret in [
        'st4te1', 'st4te2', 'st4te3', 'ch4llenge', 'ver1fier', //
      ]) {
        expect(text, isNot(contains(secret)), reason: secret);
      }
      expect(text, contains('state=<token>'));
    });

    test('hides cookies, basic auth and header keys', () {
      final text = redactor.redact(
        'set Set-Cookie: connect.sid=s%3Acookie1.sig; Path=/; HttpOnly\n'
        'sent Cookie: connect.sid=cookie2; theme=dark\n'
        'jar Cookie(connect.sid=cookie3; HttpOnly)\n'
        'header Authorization: Basic YWxpY2U6aHVudGVyMg==\n'
        'headers {x-api-key: key1, Accept: */*}\n'
        'body {"x-api-key": "key2", "api-key":"key3"}',
      );

      for (final secret in [
        'cookie1', 'cookie2', 'cookie3', 'YWxpY2U6aHVudGVyMg', 'key1', //
        'key2', 'key3',
      ]) {
        expect(text, isNot(contains(secret)), reason: secret);
      }
      expect(text, contains('Accept: */*'));
    });

    test('hides secrets in escaped and percent-encoded text', () {
      final text = redactor.redact(
        r'error {\"accessToken\":\"esc1\",\"name\":\"x\"} '
        'redirect /login?next=%2Fcover%3Ftoken%3Dpct1%26w%3D200 '
        'state %7B%22refreshToken%22%3A%22pct2%22%7D',
      );

      for (final secret in ['esc1', 'pct1', 'pct2']) {
        expect(text, isNot(contains(secret)), reason: secret);
      }
      expect(text, contains(r'\"name\":\"x\"'));
      expect(text, contains('%26w%3D200'));
    });

    test('hides session ids that open a stream without a token', () {
      final text = redactor.redact(
        'track https://abs.example.org/public/session/sess-1/track/2 '
        'hls /hls/sess-2/output.m3u8 '
        'sync /api/session/sess-3/sync',
      );

      expect(text, isNot(contains('sess-1')));
      expect(text, isNot(contains('sess-2')));
      expect(text, contains('/public/session/<session>/track/2'));
      expect(text, contains('/hls/<session>/output.m3u8'));
      // Needs a token to use, and tells syncs apart.
      expect(text, contains('/api/session/sess-3/sync'));
    });

    test('hides the token in a socket auth frame', () {
      expect(
        redactor.redact('emit 42["auth","opaque-socket-token"]'),
        'emit 42["auth","<token>"]',
      );
    });

    test('hides user info that holds an @ or a /', () {
      final text = redactor.redact(
        'a https://bob:p@ss@abs.example.org/x '
        'b https://bob:pa/ss@abs.example.org/y',
      );

      expect(text, isNot(contains('p@ss')));
      expect(text, isNot(contains('pa/ss')));
      expect(text, contains('https://<token>@abs.example.org/x'));
      expect(text, contains('https://<token>@abs.example.org/y'));
    });

    test('an @ in a path is not user info', () {
      const line = 'GET https://abs.example.org/api/users/@me';
      expect(redactor.redact(line), line);
    });

    test('keeps server, username and user id for debugging', () {
      const line = 'GET https://abs.example.org/api/me as alice (user-uuid-1)';
      expect(redactor.redact(line), line);
    });

    test('short values are not treated as secrets', () {
      redactor.addSecrets(['ab']);
      expect(redactor.redact('tab stop'), 'tab stop');
    });
  });

  group('in release builds', () {
    late LogRedactor redactor;

    setUp(() {
      redactor = LogRedactor(hideIdentity: true)
        ..addAccounts([
          account('abs.example.org', 'alice', 'user-uuid-1'),
          account('abs.example.org', 'Bob', 'user-uuid-2'),
          account('10.0.0.5', 'carol', 'user-uuid-3'),
        ]);
    });

    test('numbers servers and users per account', () {
      expect(
        redactor.redact(
          'ClientException: Connection failed, '
          'uri=https://abs.example.org:13378/api/me; '
          "SocketException: Failed host lookup: 'ABS.example.org'; "
          'bob signed in as user-uuid-2, alice is user-uuid-1, '
          'carol on http://10.0.0.5/',
        ),
        'ClientException: Connection failed, '
        'uri=https://<host-1>:13378/api/me; '
        "SocketException: Failed host lookup: '<host-1>'; "
        '<user-2> signed in as <user-2>, <user-1> is <user-1>, '
        '<user-3> on http://<host-2>/',
      );
    });

    test('a username inside a word or a tag is left alone', () {
      redactor.addAccounts([account('h.example', 'host', 'user-uuid-4')]);
      expect(
        redactor.redact('aliceblue at <host-1>, host left'),
        'aliceblue at <host-1>, <user-4> left',
      );
    });

    test('numbers stay with their value as accounts come and go', () {
      redactor
        ..addAccounts([])
        ..addAccounts([account('new.example.org', 'dave', 'user-uuid-5')]);
      expect(
        redactor.redact('alice, dave, new.example.org, abs.example.org'),
        '<user-1>, <user-4>, <host-3>, <host-1>',
      );
    });

    test('hides servers being signed into and any other address', () {
      redactor.addServer(Uri.parse('https://typed.example.net'));
      expect(
        redactor.redact(
          'probe typed.example.net failed; '
          'idp https://auth.example.com/authorize?x=1; '
          'v6 http://[2001:db8::7]:13378/api; '
          'local http://localhost:8080/, http://[::1]:80/ and vaani://login/callback',
        ),
        'probe <host-3> failed; '
        'idp https://<host>/authorize?x=1; '
        'v6 http://<host>:13378/api; '
        'local http://localhost:8080/, http://[::1]:80/ and vaani://login/callback',
      );
    });

    test('hides emails but not version numbers', () {
      expect(
        redactor.redact('mail jane.doe+abs@mail.example.com, flutter@3.38.1'),
        'mail <email>, flutter@3.38.1',
      );
    });
  });

  test('a logged error and stack trace come out redacted', () {
    final redactor = LogRedactor(hideIdentity: true)
      ..addAccounts([account('abs.example.org', 'alice', 'user-uuid-1')])
      ..addSecrets(['stored-access-token']);
    final formatter = RedactingFormatter(
      const DefaultLogRecordFormatter(),
      redactor,
    );

    final line = formatter.format(
      LogRecord(
        Level.WARNING,
        'request failed for alice',
        'test',
        Exception('https://abs.example.org/api/me: stored-access-token $jwt'),
        StackTrace.fromString('#0 open (https://abs.example.org/x)'),
      ),
    );

    for (final leak in [
      'abs.example.org',
      'alice',
      'stored-access-token',
      jwt,
    ]) {
      expect(line, isNot(contains(leak)), reason: leak);
    }
    expect(line, contains('request failed for <user-1>'));
    expect(line, contains('https://<host-1>/api/me: <token> <token>'));
    expect(line, contains('#0 open (https://<host-1>/x)'));
  });
}
