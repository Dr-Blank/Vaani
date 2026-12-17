import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:logging/logging.dart';

import '../errors.dart';
import '../json/readers.dart';

final _logger = Logger('shelfsdk.http');

/// Called with a new access and refresh token pair after a refresh, so the
/// caller can store it.
typedef TokensChanged = void Function(String access, String refresh);

/// Paths that must never carry the bearer token or trigger a refresh.
const _noAuthPaths = {
  'login',
  'auth/refresh',
  'auth/openid',
  'auth/openid/callback',
};

const _extraAuth = 'abs.auth';
const _extraStart = 'abs.start';
const _extraRetried = 'abs.retried';
const _extraAttempt = 'abs.attempt';

/// The HTTP layer every API call goes through: base address, extra headers,
/// bearer token, one shared refresh on 401, GET retry on network errors,
/// timing logs without secrets, and errors mapped to [AbsException].
final class AbsHttp {
  AbsHttp({
    required Uri baseUrl,
    this.extraHeaders = const {},
    this._accessToken,
    this._refreshToken,
    this.onTokensChanged,
    HttpClientAdapter? adapter,
    Duration connectTimeout = const Duration(seconds: 15),
    Duration receiveTimeout = const Duration(seconds: 30),
    this.getRetries = 2,
    this.retryDelay = const Duration(milliseconds: 500),
  }) : baseUrl = serverRoot(baseUrl) {
    final options = BaseOptions(
      baseUrl: this.baseUrl.toString(),
      headers: {'Accept': 'application/json', ...extraHeaders},
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
    );
    final transport = adapter ?? IOHttpClientAdapter();
    final logging = _LoggingInterceptor();
    _refreshDio = Dio(options)
      ..httpClientAdapter = transport
      ..interceptors.add(logging);
    dio = Dio(options)
      ..httpClientAdapter = transport
      ..interceptors.addAll([
        logging,
        _AuthInterceptor(this),
        _RetryInterceptor(this),
      ]);
  }

  /// Server address ending in `/`, so request paths (no leading `/`) resolve
  /// under a reverse-proxy subpath such as `https://host/abs/`.
  final Uri baseUrl;

  /// Sent on every request and on the socket, e.g. for an auth proxy.
  final Map<String, String> extraHeaders;
  TokensChanged? onTokensChanged;
  final int getRetries;
  final Duration retryDelay;

  late final Dio dio;
  late final Dio _refreshDio;

  String? _accessToken;
  String? _refreshToken;
  Future<void>? _refreshing;

  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;

  /// Replaces the token pair, e.g. after a sign-in. A `null` [refresh] means
  /// the session cannot be renewed (API keys, old-style tokens).
  void setTokens(String? access, String? refresh) {
    _accessToken = access;
    _refreshToken = refresh;
  }

  /// Sends one request and returns the decoded reply body.
  ///
  /// [path] is relative to [baseUrl] (`api/me`, not `/api/me`). [auth]
  /// adds the bearer token; it is never sent to sign-in or refresh paths.
  /// [timeout] replaces the default receive timeout for this call.
  /// Throws an [AbsException] subtype, never a dio type.
  Future<Response<Object?>> send(
    String method,
    String path, {
    Map<String, Object?>? query,
    Object? body,
    Map<String, String>? headers,
    bool auth = true,
    Duration? timeout,
    ResponseType responseType = ResponseType.json,
    CancelToken? cancelToken,
    bool followRedirects = true,
    ValidateStatus? validateStatus,
  }) async {
    final relative = path.startsWith('/') ? path.substring(1) : path;
    try {
      return await dio.request<Object?>(
        relative,
        data: body,
        queryParameters: query,
        cancelToken: cancelToken,
        options: Options(
          method: method,
          headers: headers,
          receiveTimeout: timeout,
          responseType: responseType,
          followRedirects: followRedirects,
          validateStatus: validateStatus,
          extra: {_extraAuth: auth && !_noAuthPaths.contains(relative)},
        ),
      );
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  void close() {
    dio.close(force: true);
    _refreshDio.close(force: true);
  }

  /// Renews the token pair now, e.g. before handing the access token to a
  /// player. Throws [AbsAuthException] when the server refuses.
  Future<void> refresh() => _refresh();

  /// One refresh at a time: callers arriving while one runs wait for it.
  Future<void> _refresh() =>
      _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<void> _doRefresh() async {
    final current = _refreshToken;
    if (current == null) {
      throw const AbsAuthException('session expired and cannot be renewed');
    }
    final Response<Object?> response;
    try {
      response = await _refreshDio.post<Object?>(
        'auth/refresh',
        options: Options(headers: {'x-refresh-token': current}),
      );
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) {
        // Dead tokens: later 401s fail at once instead of retrying them.
        if (_refreshToken == current) setTokens(null, null);
        throw const AbsAuthException('refresh refused');
      }
      throw _map(e);
    }
    // A sign-in while this ran set a newer pair; keep it.
    if (_refreshToken != current) return;
    final data = jsonBody(response.data);
    final user = data is JsonMap ? data.objOrNull('user') : null;
    final access = user?.str('accessToken');
    final refresh = user?.str('refreshToken');
    if (access == null || refresh == null) {
      throw AbsHttpException(
        method: 'POST',
        path: 'auth/refresh',
        statusCode: response.statusCode ?? 0,
      );
    }
    setTokens(access, refresh);
    onTokensChanged?.call(access, refresh);
  }
}

/// A reply body as JSON: dio decodes only replies labelled JSON, and some
/// proxies relabel them. Text that is not JSON passes through as text.
Object? jsonBody(Object? data) {
  if (data is! String) return data;
  try {
    return jsonDecode(data);
  } on FormatException {
    return data;
  }
}

/// Normalizes a server address to its root with a trailing `/`, dropping
/// query and fragment. User info stays: dart:io sends it as basic auth.
Uri serverRoot(Uri url) {
  final path = url.path.endsWith('/') ? url.path : '${url.path}/';
  return Uri(
    scheme: url.scheme,
    userInfo: url.userInfo.isEmpty ? null : url.userInfo,
    host: url.host,
    port: url.hasPort ? url.port : null,
    path: path,
  );
}

AbsException _map(DioException e) {
  if (e.error case final AbsException abs) return abs;
  final o = e.requestOptions;
  final path = o.uri.path;
  if (e.error is FormatException) {
    return AbsParseException(
      '${o.method} $path: reply is not JSON',
      location: path,
    );
  }
  return switch (e.type) {
    DioExceptionType.badResponse =>
      e.response?.statusCode == 401
          ? AbsAuthException('${o.method} $path: unauthorized')
          : AbsHttpException(
              method: o.method,
              path: path,
              statusCode: e.response?.statusCode ?? 0,
              body: _bodyText(e.response?.data),
            ),
    DioExceptionType.cancel => AbsCancelledException('${o.method} $path'),
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => AbsNetworkException(
      '${o.method} $path: timed out',
      cause: e.type,
    ),
    _ => AbsNetworkException(
      '${o.method} $path: ${e.type.name}',
      cause: e.error,
    ),
  };
}

String? _bodyText(Object? data) => switch (data) {
  null => null,
  final String s => s,
  final List<int> bytes => utf8.decode(bytes, allowMalformed: true),
  final other => other.toString(),
};

/// Adds the bearer token, and on a 401 refreshes once (shared with any other
/// request that hit 401 meanwhile) and retries. Not a `QueuedInterceptor`:
/// the retry's own error would queue behind the handler waiting for it.
final class _AuthInterceptor extends Interceptor {
  _AuthInterceptor(this._http);

  final AbsHttp _http;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _http.accessToken;
    if (options.extra[_extraAuth] == true && token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        options.extra[_extraAuth] != true ||
        options.extra[_extraRetried] == true) {
      return handler.next(err);
    }
    try {
      // Another request may have refreshed while this one was in flight.
      final sent = options.headers['Authorization'];
      if (sent == null || sent == 'Bearer ${_http.accessToken}') {
        await _http._refresh();
      }
      options.extra[_extraRetried] = true;
      options.headers['Authorization'] = 'Bearer ${_http.accessToken}';
      // Logout names the refresh token, which was just renewed.
      if (options.headers.containsKey('x-refresh-token')) {
        options.headers['x-refresh-token'] = _http.refreshToken;
      }
      handler.resolve(await _http.dio.fetch<Object?>(options));
    } on AbsException catch (e) {
      handler.reject(err.copyWith(error: e));
    } on DioException catch (e) {
      handler.reject(e);
    }
  }
}

/// Retries GETs that failed before any reply came back.
final class _RetryInterceptor extends Interceptor {
  _RetryInterceptor(this._http);

  final AbsHttp _http;

  static const _retryable = {
    DioExceptionType.connectionError,
    DioExceptionType.connectionTimeout,
  };

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = (options.extra[_extraAttempt] as int?) ?? 0;
    if (options.method != 'GET' ||
        !_retryable.contains(err.type) ||
        attempt >= _http.getRetries) {
      return handler.next(err);
    }
    await Future<void>.delayed(_http.retryDelay * (attempt + 1));
    options.extra[_extraAttempt] = attempt + 1;
    try {
      handler.resolve(await _http.dio.fetch<Object?>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}

/// Logs method, path, status and time. Never headers, query strings or
/// bodies: they carry tokens and user data.
final class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_extraStart] = DateTime.now();
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(Level.FINE, response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode;
    _log(
      Level.INFO,
      err.requestOptions,
      status != null ? '$status' : err.type.name,
    );
    handler.next(err);
  }

  void _log(Level level, RequestOptions o, String outcome) {
    final start = o.extra[_extraStart];
    final ms = start is DateTime
        ? DateTime.now().difference(start).inMilliseconds
        : null;
    _logger.log(level, '${o.method} ${o.uri.path} $outcome ${ms ?? '?'}ms');
  }
}
