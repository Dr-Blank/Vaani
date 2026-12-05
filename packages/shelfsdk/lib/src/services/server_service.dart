import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/responses/login_response.dart';
import '../models/responses/server_status_response.dart';
import '../models/schemas/user.dart';
import '../utils/from_json.dart';
import '../utils/typedefs.dart';
import 'service.dart';

class ServerService extends Service {
  const ServerService(super.api);

  /// See [Login](https://api.audiobookshelf.org/#login)
  ///
  /// With [returnTokens], asks ABS (2.26+) for an access and refresh token
  /// pair and sets both on [api]. Without, sets the legacy token, which does
  /// not expire, for callers that can't renew tokens; ABS 3 has none and gives
  /// the access token instead.
  Future<LoginResponse?> login({
    required String username,
    required String password,
    bool returnTokens = false,
    ResponseErrorHandler? responseErrorHandler,
  }) async {
    final response = await api.request(
      method: 'POST',
      path: 'login',
      jsonObject: {'username': username, 'password': password},
      headers: returnTokens ? const {'x-return-tokens': 'true'} : null,
      responseErrorHandler: responseErrorHandler,
    );
    return _signedIn(response, returnTokens, responseErrorHandler);
  }

  LoginResponse? _signedIn(
    http.Response response,
    bool returnTokens,
    ResponseErrorHandler? responseErrorHandler,
  ) {
    if (response.statusCode >= 300) return null;
    final LoginResponse loginResponse;
    try {
      loginResponse = fromJson(
        json.decode(response.body),
        LoginResponse.fromJson,
      );
    } on TypeError catch (e) {
      responseErrorHandler?.call(response, e);
      return null;
    }
    loginResponse.user.mapOrNull((user) {
      if (returnTokens) {
        api.token = user.accessToken ?? user.token;
        api.refreshToken = user.refreshToken;
      } else {
        api.token = user.token ?? user.accessToken;
        api.refreshToken = null;
      }
    });
    api.userId = loginResponse.user.id;
    return loginResponse;
  }

  /// See [Logout](https://api.audiobookshelf.org/#logout)
  ///
  /// If [api.socket] is initialized, provides [socketId] or the socket's id to
  /// the API endpoint. Sends the refresh token, so the server ends that
  /// session.
  ///
  /// Nullifies the tokens and `userId` of [api] if successful.
  Future<void> logout({
    String? socketId,
    ResponseErrorHandler? responseErrorHandler,
  }) async {
    if (api.socket.initialized) {
      socketId ??= api.socket.socket.id;
    }
    final response = await api.request(
      method: 'POST',
      path: 'logout',
      jsonObject: api.socket.initialized && socketId != null
          ? {'socketId': socketId}
          : null,
      headers: {'x-refresh-token': ?api.refreshToken},
      requiresAuth: true,
      responseErrorHandler: responseErrorHandler,
    );

    if (response.statusCode == 200) {
      api.token = null;
      api.refreshToken = null;
      api.userId = null;
    }
  }

  /// See [Oauth2 Request](https://api.audiobookshelf.org/#oauth2-authorization-request)
  ///
  /// Returns a tuple of the [Uri] to redirect to and the `set-cookie` header.
  Future<(Uri?, String?)> oauth2Request({
    required String codeChallenge,
    String codeChallengeMethod = 'S256',
    String responseType = 'code',
    required String redirectUri,
    required String clientId,
    String? state,
    ResponseErrorHandler? responseErrorHandler,
  }) async {
    final response = await api.get(
      path: 'auth/openid',
      queryParameters: {
        'code_challenge': codeChallenge,
        'code_challenge_method': codeChallengeMethod,
        'response_type': responseType,
        'redirect_uri': redirectUri,
        'client_id': clientId,
        'state': ?state,
      },
      responseErrorHandler: responseErrorHandler,
      followRedirects: false,
    );
    if (response.statusCode == 302) {
      if (!response.headers.containsKey('location')) return (null, null);
      final authUri = Uri.parse(response.headers['location']!);
      return (authUri, response.headers['set-cookie']);
    }
    return (null, null);
  }

  /// See [OAuth2 Callback](https://api.audiobookshelf.org/#oauth2-callback)
  ///
  /// [returnTokens] as in [login].
  Future<LoginResponse?> oauth2Callback({
    required String code,
    required String state,
    required String codeVerifier,
    required Cookie cookie,
    bool returnTokens = false,
    ResponseErrorHandler? responseErrorHandler,
  }) async {
    final response = await api.request(
      method: 'GET',
      path: 'auth/openid/callback',
      queryParameters: {
        'code': code,
        'state': state,
        'code_verifier': codeVerifier,
      },
      headers: returnTokens ? const {'x-return-tokens': 'true'} : null,
      responseErrorHandler: responseErrorHandler,
      cookie: cookie,
    );
    return _signedIn(response, returnTokens, responseErrorHandler);
  }

  /// See [Initialize the Server](https://api.audiobookshelf.org/#initialize-the-server)
  Future<void> init({
    required String newRootUsername,
    required String newRootPassword,
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return api.post(
      path: 'init',
      jsonObject: {
        'newRoot': {'username': newRootUsername, 'password': newRootPassword},
      },
      responseErrorHandler: responseErrorHandler,
    );
  }

  /// See [Check the Server's Status](https://api.audiobookshelf.org/#check-the-server-39-s-status)
  Future<ServerStatusResponse?> status({
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return api.getJson(
      path: 'status',
      responseErrorHandler: responseErrorHandler,
      fromJson: (json) => fromJson(json, ServerStatusResponse.fromJson),
    );
  }

  /// See [Ping the Server](https://api.audiobookshelf.org/#ping-the-server)
  Future<bool?> ping({ResponseErrorHandler? responseErrorHandler}) {
    return api.getJson(
      path: 'ping',
      responseErrorHandler: responseErrorHandler,
      fromJson: (json) => fromJsonKey(json, 'success'),
    );
  }

  /// See [Healthcheck](https://api.audiobookshelf.org/#healthcheck)
  Future<void> healthcheck({ResponseErrorHandler? responseErrorHandler}) {
    return api.get(
      path: '/healthcheck',
      responseErrorHandler: responseErrorHandler,
    );
  }
}
