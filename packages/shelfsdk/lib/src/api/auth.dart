import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';

import '../errors.dart';
import '../json/readers.dart';
import '../views/server.dart';
import 'client.dart';

/// Server status, sign-in and sign-out.
///
/// Tokens in sign-in replies go to [AbsClient.http] and are taken out of the
/// reply, so a view printed to a log never carries them.
final class AuthArea extends Area {
  const AuthArea(super.client);

  /// `GET /status`: needs no sign-in.
  Future<ServerStatus> status() async => ServerStatus(
    await client.object('GET', 'status', label: 'status', auth: false),
  );

  /// Signs in and keeps the returned tokens for every later call.
  Future<LoginResponse> login(String username, String password) async =>
      _signedIn(
        await client.object(
          'POST',
          'login',
          label: 'login',
          body: {'username': username, 'password': password},
          headers: {'x-return-tokens': 'true'},
          auth: false,
        ),
      );

  /// `POST /api/authorize`: the signed-in user, by token.
  Future<LoginResponse> authorize() async => LoginResponse(
    _withoutTokens(
      await client.object('POST', 'api/authorize', label: 'authorize'),
    ).$1,
  );

  /// Ends the session on the server; the refresh token is revoked.
  Future<void> logout() => client.send(
    'POST',
    'logout',
    headers: {'x-refresh-token': ?client.http.refreshToken},
  );

  /// Starts an OpenID sign-in with PKCE. The server answers with a redirect
  /// to the identity provider and a session cookie; open
  /// [OpenIdSignIn.authorizeUrl] in a browser, then pass what comes back to
  /// [openIdCallback].
  Future<OpenIdSignIn> openIdStart({
    required Uri redirectUri,
    required String clientId,
  }) async {
    final verifier = pkceVerifier();
    final response = await client.http.send(
      'GET',
      'auth/openid',
      query: {
        'code_challenge': pkceChallenge(verifier),
        'code_challenge_method': 'S256',
        'response_type': 'code',
        'redirect_uri': '$redirectUri',
        'client_id': clientId,
      },
      auth: false,
      followRedirects: false,
      validateStatus: (status) => status == HttpStatus.found,
      responseType: ResponseType.plain,
    );
    final location = response.headers.value(HttpHeaders.locationHeader);
    final cookie = _cookieHeader(
      response.headers[HttpHeaders.setCookieHeader] ?? const [],
    );
    if (location == null || cookie == null) {
      throw const AbsParseException(
        'GET auth/openid: no sign-in page or cookie in the redirect',
        location: 'auth/openid',
      );
    }
    return OpenIdSignIn._(client.baseUrl.resolve(location), cookie, verifier);
  }

  /// Finishes an OpenID sign-in with the [code] and [state] the identity
  /// provider redirected back with, and keeps the returned tokens.
  Future<LoginResponse> openIdCallback(
    OpenIdSignIn signIn, {
    required String code,
    required String state,
  }) async => _signedIn(
    await client.object(
      'GET',
      'auth/openid/callback',
      label: 'login',
      query: {'code': code, 'state': state, 'code_verifier': signIn._verifier},
      headers: {'cookie': signIn._cookie, 'x-return-tokens': 'true'},
      auth: false,
    ),
  );

  LoginResponse _signedIn(JsonMap json) {
    final (reply, (access, refresh)) = _withoutTokens(json);
    if (access != null) client.http.setTokens(access, refresh);
    return LoginResponse(reply);
  }

  /// [json] with the user's tokens moved out: the access token (or the
  /// non-expiring token old servers send) and the refresh token.
  static (JsonMap, (String?, String?)) _withoutTokens(JsonMap json) {
    final user = json.objOrNull('user');
    if (user == null) return (json, (null, null));
    final access = user.str('accessToken') ?? user.str('token');
    final refresh = user.str('refreshToken');
    user
      ..remove('accessToken')
      ..remove('refreshToken')
      ..remove('token');
    return (json, (access, refresh));
  }

  /// `name=value` of every cookie set, as a `Cookie` request header.
  static String? _cookieHeader(List<String> setCookies) {
    final pairs = [
      for (final value in setCookies)
        if (_parseCookie(value) case final c?) '${c.name}=${c.value}',
    ];
    return pairs.isEmpty ? null : pairs.join('; ');
  }

  static Cookie? _parseCookie(String value) {
    try {
      return Cookie.fromSetCookieValue(value);
      // dart:io reports a malformed cookie as HttpException or
      // FormatException, depending on the fault.
    } on Exception {
      return null;
    }
  }
}

/// An OpenID sign-in between [AuthArea.openIdStart] and
/// [AuthArea.openIdCallback]. Holds the PKCE verifier and the server's
/// session cookie, so it must not be logged.
final class OpenIdSignIn {
  OpenIdSignIn._(this.authorizeUrl, this._cookie, this._verifier);

  /// The identity provider's sign-in page.
  final Uri authorizeUrl;
  final String _cookie;
  final String _verifier;

  @override
  String toString() => 'OpenIdSignIn($authorizeUrl)';
}

/// A PKCE code verifier: 32 random bytes, base64url without padding
/// (RFC 7636 §4.1).
String pkceVerifier([Random? random]) {
  final source = random ?? Random.secure();
  return _base64Url([for (var i = 0; i < 32; i++) source.nextInt(256)]);
}

/// The S256 challenge for [verifier] (RFC 7636 §4.2).
String pkceChallenge(String verifier) =>
    _base64Url(sha256.convert(ascii.encode(verifier)).bytes);

String _base64Url(List<int> bytes) =>
    base64Url.encode(bytes).replaceAll('=', '');
