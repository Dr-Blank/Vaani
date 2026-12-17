import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

import '../support/fake_server.dart';

final _idp = Uri.parse('https://idp.test/authorize?client_id=abs&state=s1');
final _redirect = Uri.parse('vaani://callback');

ResponseBody _redirectTo(Uri location, List<String> cookies) =>
    ResponseBody.fromString(
      '',
      HttpStatus.found,
      headers: {
        HttpHeaders.locationHeader: ['$location'],
        HttpHeaders.setCookieHeader: cookies,
      },
    );

void main() {
  late FakeServer server;
  late AbsClient client;

  setUp(() {
    server = FakeServer(
      (r) => switch (r.uri.path) {
        '/abs/auth/openid' => _redirectTo(_idp, [
          'connect.sid=sess; Path=/; HttpOnly',
          'lang=en; Path=/',
        ]),
        '/abs/auth/openid/callback' => json(
          jsonDecode(
            File('test/fixtures/abs/2.38.0/login.json').readAsStringSync(),
          ) as Object,
        ),
        _ => status(404),
      },
    );
    client = AbsClient(
      AbsHttp(baseUrl: Uri.parse('https://host/abs'), adapter: server),
    );
  });

  RequestOptions sent(String path) =>
      server.requests.lastWhere((r) => r.uri.path == '/abs/$path');

  test('the challenge is the S256 of the verifier (RFC 7636 example)', () {
    expect(
      pkceChallenge('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk'),
      'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM',
    );
  });

  test('a verifier is 43 unreserved characters, new each time', () {
    final a = pkceVerifier();
    expect(a, matches(RegExp(r'^[A-Za-z0-9\-._~]{43}$')));
    expect(pkceVerifier(), isNot(a));
  });

  test('start asks for a code with the challenge and stops at the '
      'redirect', () async {
    final signIn = await client.auth.openIdStart(
      redirectUri: _redirect,
      clientId: 'Vaani',
    );

    expect(signIn.authorizeUrl, _idp);
    final start = sent('auth/openid');
    expect(start.followRedirects, isFalse);
    expect(start.headers, isNot(contains('Authorization')));
    expect(start.uri.queryParameters, {
      'code_challenge': isNotEmpty,
      'code_challenge_method': 'S256',
      'response_type': 'code',
      'redirect_uri': 'vaani://callback',
      'client_id': 'Vaani',
    });
  });

  test('the callback sends the verifier and cookies and keeps the '
      'tokens', () async {
    final signIn = await client.auth.openIdStart(
      redirectUri: _redirect,
      clientId: 'Vaani',
    );

    await client.auth.openIdCallback(signIn, code: 'c1', state: 's1');

    final callback = sent('auth/openid/callback');
    final query = callback.uri.queryParameters;
    expect(query['code'], 'c1');
    expect(query['state'], 's1');
    expect(
      pkceChallenge(query['code_verifier']!),
      sent('auth/openid').uri.queryParameters['code_challenge'],
    );
    expect(callback.headers['cookie'], 'connect.sid=sess; lang=en');
    expect(callback.headers['x-return-tokens'], 'true');
    expect(callback.headers, isNot(contains('Authorization')));
    expect(client.http.accessToken, isNotNull);
    expect(client.http.refreshToken, isNotNull);
  });

  test('a refused redirect URI keeps the reason', () async {
    server.reply = (_) =>
        ResponseBody.fromString('Invalid redirect_uri', HttpStatus.badRequest);

    await expectLater(
      client.auth.openIdStart(redirectUri: _redirect, clientId: 'Vaani'),
      throwsA(
        isA<AbsHttpException>()
            .having((e) => e.statusCode, 'status', 400)
            .having((e) => e.body, 'body', 'Invalid redirect_uri'),
      ),
    );
  });

  test('a redirect without a cookie is unreadable', () async {
    server.reply = (_) => _redirectTo(_idp, []);

    await expectLater(
      client.auth.openIdStart(redirectUri: _redirect, clientId: 'Vaani'),
      throwsA(isA<AbsParseException>()),
    );
  });

  test('a sign-in in progress prints no secret', () async {
    final signIn = await client.auth.openIdStart(
      redirectUri: _redirect,
      clientId: 'Vaani',
    );

    expect('$signIn', isNot(contains('sess')));
    expect('$signIn', contains('idp.test'));
  });
}
