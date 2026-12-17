import 'dart:io';

import 'package:dio/dio.dart' show HttpClientAdapter;
import 'package:shelfsdk/shelfsdk.dart' as abs;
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
  HttpClientAdapter? adapter,
}) async {
  final api = absClient(baseUrl, adapter: adapter);
  try {
    // Checks the version before the user goes to the identity provider.
    final status = await absCall(api.auth.status);
    checkAbsVersion(status.serverVersion);
    final signIn =
        await absCall(
          () => api.auth.openIdStart(
            redirectUri: redirectUri,
            clientId: clientId,
          ),
        ).onError<ServerException>((e, _) {
          if (e.status == HttpStatus.badRequest &&
              RegExp(
                r'redirect.?ur[il]',
                caseSensitive: false,
              ).hasMatch(e.body ?? '')) {
            throw RedirectUriNotAllowedException(redirectUri);
          }
          throw e;
        });
    final authorizeUrl = signIn.authorizeUrl;
    final state = authorizeUrl.queryParameters['state'];
    if (state == null) {
      throw const ServerException(
        status: HttpStatus.found,
        message: 'no state in the sign-in page from /auth/openid',
      );
    }
    // The app opens this address; only a web page may come back, not an
    // app link or a file the server picked.
    if (!authorizeUrl.isScheme('https') && !authorizeUrl.isScheme('http') ||
        authorizeUrl.host.isEmpty) {
      throw ServerException(
        status: HttpStatus.found,
        message: 'sign-in page is not a web address: ${authorizeUrl.scheme}',
      );
    }
    return _AbsBrowserSignIn(api, signIn, state);
  } catch (_) {
    api.close();
    rethrow;
  }
}

class _AbsBrowserSignIn implements BrowserSignIn {
  _AbsBrowserSignIn(this._api, this._signIn, this.state);

  final abs.AbsClient _api;
  final abs.OpenIdSignIn _signIn;

  @override
  Uri get authorizeUrl => _signIn.authorizeUrl;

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
        () => _api.auth.openIdCallback(_signIn, code: code, state: state),
      );
      final backend = await AbsBackend.connect(_api);
      return (backend: backend, credentials: backend.credentials);
    } catch (_) {
      cancel();
      rethrow;
    }
  }

  @override
  void cancel() => _api.close();
}
