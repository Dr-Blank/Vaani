import 'dart:convert';

import 'package:backend_abs/backend_abs.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

const _version = '2.38.0';
final _base = Uri.parse('https://abs.test');
final _redirect = Uri.parse('vaani://callback');
final _idp = Uri.parse('https://idp.test/authorize?client_id=abs&state=s1');

Map<String, dynamic> _json(String name) =>
    jsonDecode(fixture(_version, name).readAsStringSync())
        as Map<String, dynamic>;

/// An ABS server with OpenID sign-in that allows only [_redirect].
class _Server {
  _Server({this.version = _version, Uri? signInPage})
    : signInPage = signInPage ?? _idp;

  final String version;
  final Uri signInPage;
  final requests = <http.Request>[];

  int count(String path) => requests.where((r) => r.url.path == path).length;

  http.Request last(String path) =>
      requests.lastWhere((r) => r.url.path == path);

  late final client = MockClient((request) async {
    requests.add(request);
    final query = request.url.queryParameters;
    switch (request.url.path) {
      case '/status':
        return http.Response(
          jsonEncode(_json('status')..['serverVersion'] = version),
          200,
        );
      case '/auth/openid':
        if (query['redirect_uri'] != '$_redirect') {
          return http.Response('Invalid redirect_uri', 400);
        }
        return http.Response(
          '',
          302,
          headers: {
            'location': '$signInPage',
            'set-cookie': 'connect.sid=sess; Path=/; HttpOnly',
          },
        );
      case '/auth/openid/callback':
        if (request.headers['cookie'] != 'connect.sid=sess' ||
            query['code'] != 'c1' ||
            query['code_verifier'] == null) {
          return http.Response('bad callback', 400);
        }
        final login = _json('login');
        (login['user'] as Map)
          ..['accessToken'] = 'access'
          ..['refreshToken'] = 'refresh';
        return http.Response(jsonEncode(login), 200);
      case '/api/me':
        if (request.headers['authorization'] != 'Bearer access') {
          return http.Response('Unauthorized', 401);
        }
        return http.Response(jsonEncode(_json('me')), 200);
    }
    return http.Response('not found', 404);
  });

  Future<BrowserSignIn> start() => startAbsBrowserSignIn(
    _base,
    redirectUri: _redirect,
    clientId: 'Vaani',
    client: client,
  );

  /// Starts as the app does, with a client the sign-in owns; [closed] tells
  /// whether the sign-in closed it.
  Future<BrowserSignIn> startOwning() => http.runWithClient(
    () =>
        startAbsBrowserSignIn(_base, redirectUri: _redirect, clientId: 'Vaani'),
    () => owned,
  );

  late final owned = _ClosingClient(client);
  bool get closed => owned.closed;
}

class _ClosingClient extends http.BaseClient {
  _ClosingClient(this._inner);

  final http.Client _inner;
  bool closed = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _inner.send(request);

  @override
  void close() => closed = true;
}

void main() {
  test('the redirect back signs in and keeps the token pair', () async {
    final server = _Server();

    final signIn = await server.start();
    expect(signIn.authorizeUrl, _idp);
    expect(signIn.state, 's1');
    final signedIn = await signIn.complete(
      _redirect.replace(queryParameters: {'code': 'c1', 'state': 's1'}),
    );

    expect(
      signedIn.credentials,
      const Credentials.tokens(accessToken: 'access', refreshToken: 'refresh'),
    );
    expect(signedIn.backend.auth.currentUser.id, isNotEmpty);
    final openid = server.last('/auth/openid').url.queryParameters;
    final callback = server.last('/auth/openid/callback');
    expect(callback.headers['x-return-tokens'], 'true');
    // PKCE: the verifier sent at the end matches the challenge sent first.
    expect(
      openid['code_challenge'],
      abs.base64URLEncode(
        abs.toSha256(callback.url.queryParameters['code_verifier']!),
      ),
    );
  });

  test('a redirect URI the server refuses is named in the error', () async {
    final server = _Server();

    await expectLater(
      startAbsBrowserSignIn(
        _base,
        redirectUri: Uri.parse('other://callback'),
        clientId: 'Vaani',
        client: server.client,
      ),
      throwsA(
        isA<RedirectUriNotAllowedException>().having(
          (e) => e.redirectUri,
          'redirectUri',
          Uri.parse('other://callback'),
        ),
      ),
    );
  });

  test('a server below 2.26.0 fails before the browser opens', () async {
    final server = _Server(version: '2.25.1');

    await expectLater(server.start(), throwsA(isA<TooOldException>()));
    expect(server.count('/auth/openid'), 0);
  });

  test('a redirect with another state is refused unsent', () async {
    final server = _Server();
    final signIn = await server.start();

    await expectLater(
      signIn.complete(
        _redirect.replace(queryParameters: {'code': 'c1', 'state': 'other'}),
      ),
      throwsA(isA<UnauthorizedException>()),
    );
    expect(server.count('/auth/openid/callback'), 0);
  });

  group('the client is closed', () {
    test('after a redirect carrying an error', () async {
      final server = _Server();
      final signIn = await server.startOwning();

      await expectLater(
        signIn.complete(
          _redirect.replace(queryParameters: {'error': 'access_denied'}),
        ),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(server.closed, true);
    });

    test('after a redirect with another state', () async {
      final server = _Server();
      final signIn = await server.startOwning();

      await expectLater(
        signIn.complete(
          _redirect.replace(queryParameters: {'code': 'c1', 'state': 'x'}),
        ),
        throwsA(isA<UnauthorizedException>()),
      );
      expect(server.closed, true);
    });

    test('when cancelled', () async {
      final server = _Server();
      final signIn = await server.startOwning();

      signIn.cancel();

      expect(server.closed, true);
    });
  });

  for (final page in [
    'intent://x?state=s1#Intent;end',
    'file:///etc/passwd?state=s1',
    'https:///no-host?state=s1',
  ]) {
    test('a sign-in page that is no web address ($page) is refused', () async {
      final server = _Server(signInPage: Uri.parse(page));

      await expectLater(server.startOwning(), throwsA(isA<ServerException>()));
      expect(server.closed, true);
    });
  }

  test('a redirect carrying an error is Unauthorized', () async {
    final server = _Server();
    final signIn = await server.start();

    await expectLater(
      signIn.complete(
        _redirect.replace(
          queryParameters: {'error': 'access_denied', 'state': 's1'},
        ),
      ),
      throwsA(
        isA<UnauthorizedException>().having(
          (e) => e.message,
          'message',
          contains('access_denied'),
        ),
      ),
    );
  });
}
