import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'abs_backend.dart';
import 'call.dart';
import 'capabilities.dart';

/// Starts an OpenID sign-in on the server at [baseUrl]: the server answers
/// with the identity provider's page and a cookie it needs back on the
/// callback. Throws [TooOldException] for servers below 2.26.0 and
/// [RedirectUriNotAllowedException] when the server refuses [redirectUri].
Future<BrowserSignIn> startAbsBrowserSignIn(
  Uri baseUrl, {
  required Uri redirectUri,
  required String clientId,
  http.Client? client,
}) async {
  final api = abs.AudiobookshelfApi(baseUrl: baseUrl, client: client);
  try {
    // Checks the version before the user goes to the identity provider.
    final status = await absCall(
      (onResponse) => api.server.status(responseErrorHandler: onResponse),
    );
    checkAbsVersion(status.serverVersion);
    final (verifier, challenge) = abs.generateVerifierAndChallenge();
    http.Response? response;
    final (
      authorizeUrl,
      cookie,
    ) = await absCall(
      (onResponse) => api.server.oauth2Request(
        clientId: clientId,
        codeChallenge: challenge,
        redirectUri: redirectUri.toString(),
        // The handler sees every response; the redirect is the success case.
        responseErrorHandler: (r, [e]) {
          response = r;
          if (r.statusCode != 302) onResponse(r, e);
        },
      ),
    ).onError<ServerException>((e, _) {
      if (e.status == 400 &&
          RegExp(
            r'redirect.?ur[il]',
            caseSensitive: false,
          ).hasMatch(e.body ?? '')) {
        throw RedirectUriNotAllowedException(redirectUri);
      }
      throw e;
    });
    final state = authorizeUrl?.queryParameters['state'];
    if (authorizeUrl == null || cookie == null || state == null) {
      throw ServerException(
        status: response?.statusCode ?? 0,
        message: 'no sign-in page, state or cookie from /auth/openid',
      );
    }
    // The app opens this address; only a web page may come back, not an
    // app link or a file the server picked.
    if (!authorizeUrl.isScheme('https') && !authorizeUrl.isScheme('http') ||
        authorizeUrl.host.isEmpty) {
      throw ServerException(
        status: response?.statusCode ?? 0,
        message: 'sign-in page is not a web address: ${authorizeUrl.scheme}',
      );
    }
    return _AbsBrowserSignIn(
      api,
      client,
      authorizeUrl,
      state,
      verifier,
      Cookie.fromSetCookieValue(cookie),
    );
  } catch (_) {
    if (client == null) api.dispose();
    rethrow;
  }
}

class _AbsBrowserSignIn implements BrowserSignIn {
  _AbsBrowserSignIn(
    this._api,
    this._client,
    this.authorizeUrl,
    this.state,
    this._verifier,
    this._cookie,
  );

  final abs.AudiobookshelfApi _api;
  final http.Client? _client;
  final String _verifier;
  final Cookie _cookie;

  @override
  final Uri authorizeUrl;

  @override
  final String state;

  @override
  Future<SignedIn> complete(Uri redirect) async {
    try {
      final query = redirect.queryParameters;
      if (query['error'] case final error?) {
        throw UnauthorizedException(
          'sign-in failed: ${query['error_description'] ?? error}',
        );
      }
      final code = query['code'];
      if (code == null || query['state'] != state) {
        throw const UnauthorizedException('sign-in redirect does not match');
      }
      await absCall(
        (onResponse) => _api.server.oauth2Callback(
          code: code,
          state: state,
          codeVerifier: _verifier,
          cookie: _cookie,
          returnTokens: true,
          responseErrorHandler: onResponse,
        ),
      );
      final backend = await AbsBackend.connect(_api);
      return (backend: backend, credentials: backend.credentials);
    } catch (_) {
      cancel();
      rethrow;
    }
  }

  @override
  void cancel() {
    if (_client == null) _api.dispose();
  }
}
