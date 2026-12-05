import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

import 'models/responses/login_response.dart';
import 'models/utils/file_upload.dart';
import 'services/authors_service.dart';
import 'services/backups_service.dart';
import 'services/cache_service.dart';
import 'services/collections_service.dart';
import 'services/filesystem_service.dart';
import 'services/libraries_service.dart';
import 'services/library_items_service.dart';
import 'services/me_service.dart';
import 'services/misc_service.dart';
import 'services/notifications_service.dart';
import 'services/playlists_service.dart';
import 'services/podcasts_service.dart';
import 'services/rss_feeds_service.dart';
import 'services/search_service.dart';
import 'services/series_service.dart';
import 'services/server_service.dart';
import 'services/sessions_service.dart';
import 'services/socket_service.dart';
import 'services/tools_service.dart';
import 'services/users_service.dart';
import 'utils/error_with_message.dart';
import 'utils/exception_with_message.dart';
import 'utils/typedefs.dart';

class AudiobookshelfApi {
  /// A header identifying the request data as JSON.
  static const jsonHeader = {'Content-Type': 'application/json'};

  static final mimeTypeResolver = MimeTypeResolver()
    ..addExtension('m4b', 'audio/mp4')
    ..addExtension('opus', 'audio/opus')
    ..addExtension('aac', 'audio/aac')
    ..addExtension('wav', 'audio/wav')
    ..addExtension('webma', 'audio/webm')
    ..addExtension('azw3', 'application/vnd.amazon.mobi8-ebook')
    ..addExtension('abs', 'text/plain')
    ..addExtension('audiobookshelf', 'application/zip');

  late final server = ServerService(this);
  late final libraries = LibrariesService(this);
  late final items = LibraryItemsService(this);
  late final users = UsersService(this);
  late final collections = CollectionsService(this);
  late final playlists = PlaylistsService(this);
  late final me = MeService(this);
  late final backups = BackupsService(this);
  late final filesystem = FilesystemService(this);
  late final authors = AuthorsService(this);
  late final series = SeriesService(this);
  late final sessions = SessionsService(this);
  late final podcasts = PodcastsService(this);
  late final notifications = NotificationsService(this);
  late final search = SearchService(this);
  late final cache = CacheService(this);
  late final tools = ToolsService(this);
  late final feeds = RssFeedsService(this);
  late final misc = MiscService(this);
  late final socket = SocketService(this);

  final Uri baseUrl;
  final http.Client client;

  /// Sent as the bearer token: an access token, an API key or a legacy token.
  String? token;

  /// Renews [token] on a 401. Null for API keys and legacy tokens.
  String? refreshToken;

  /// Called after [refresh] rotated [token] and [refreshToken], so they can be
  /// stored.
  void Function(String accessToken, String refreshToken)? onTokensChanged;

  String? userId;

  Future<bool>? _refreshing;

  /// [baseUrl] must have scheme `HTTP` or `HTTPS`.
  AudiobookshelfApi({
    required Uri baseUrl,
    String? token,
    this.refreshToken,
    this.onTokensChanged,
    http.Client? client,
  }) : baseUrl = baseUrl.queryParameters.containsKey('token')
           ? baseUrl.replace(
               queryParameters: {...baseUrl.queryParameters}..remove('token'),
             )
           : baseUrl,
       token = token ?? baseUrl.queryParameters['token'],
       client = client ?? http.Client() {
    if (!baseUrl.isScheme('HTTPS') && !baseUrl.isScheme('HTTP')) {
      throw UnsupportedSchemeError('Unsupported scheme from URL: $baseUrl');
    }
  }

  /// A header for authenticating the logged in user.
  /// [token] must be non-null when authenticating.
  Map<String, String> get authHeader {
    if (token == null) throw AuthError('token must be set for authentication');
    return {'Authorization': 'Bearer $token'};
  }

  /// Combines [authHeader] and [jsonHeader].
  Map<String, String> get authJsonHeader => authHeader..addAll(jsonHeader);

  /// Alias for [ServerService.login]
  Future<LoginResponse?> login({
    required String username,
    required String password,
    bool returnTokens = false,
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return server.login(
      username: username,
      password: password,
      returnTokens: returnTokens,
      responseErrorHandler: responseErrorHandler,
    );
  }

  /// Makes a GET HTTP request. See [request] for details.
  Future<http.Response> get({
    required String path,
    Map<String, dynamic>? queryParameters,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
    bool followRedirects = true,
  }) {
    return request(
      method: 'GET',
      path: path,
      queryParameters: queryParameters,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
      followRedirects: followRedirects,
    );
  }

  /// Makes a GET HTTP request and handles returned JSON.
  /// See [requestJson] for details.
  Future<T?> getJson<T>({
    required String path,
    Map<String, dynamic>? queryParameters,
    bool requiresAuth = false,
    Cookie? cookie,
    ResponseErrorHandler? responseErrorHandler,
    required FromJson<T> fromJson,
  }) {
    return requestJson(
      method: 'GET',
      path: path,
      queryParameters: queryParameters,
      requiresAuth: requiresAuth,
      cookie: cookie,
      responseErrorHandler: responseErrorHandler,
      fromJson: fromJson,
    );
  }

  /// Makes a POST HTTP request. See [request] for details.
  Future<http.Response> post({
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return request(
      method: 'POST',
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
    );
  }

  /// Makes a POST HTTP request and handles returned JSON.
  /// See [requestJson] for details.
  Future<T?> postJson<T>({
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
    required FromJson<T> fromJson,
  }) {
    return requestJson(
      method: 'POST',
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
      fromJson: fromJson,
    );
  }

  /// Makes a PATCH HTTP request. See [request] for details.
  Future<http.Response> patch({
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return request(
      method: 'PATCH',
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
    );
  }

  /// Makes a PATCH HTTP request and handles returned JSON.
  /// See [requestJson] for details.
  Future<T?> patchJson<T>({
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
    required FromJson<T> fromJson,
  }) {
    return requestJson(
      method: 'PATCH',
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
      fromJson: fromJson,
    );
  }

  /// Makes a DELETE HTTP request. See [request] for details.
  Future<http.Response> delete({
    required String path,
    Map<String, dynamic>? queryParameters,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
  }) {
    return request(
      method: 'DELETE',
      path: path,
      queryParameters: queryParameters,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
    );
  }

  /// Makes a DELETE HTTP request and handles returned JSON.
  /// See [requestJson] for details.
  Future<T?> deleteJson<T>({
    required String path,
    Map<String, dynamic>? queryParameters,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
    required FromJson<T> fromJson,
  }) {
    return requestJson(
      method: 'DELETE',
      path: path,
      queryParameters: queryParameters,
      requiresAuth: requiresAuth,
      responseErrorHandler: responseErrorHandler,
      fromJson: fromJson,
    );
  }

  /// Makes an HTTP request and handles returned JSON.
  ///
  /// [responseErrorHandler] is called if a non-successful response status code
  /// or [TypeError] (such as when converting JSON) occurs.
  /// `null` is returned in those cases.
  /// No other types of errors or exceptions are caught.
  ///
  /// [fromJson] converts the returned JSON
  /// (which may be [Map<String, dynamic>] or [List<dynamic>],
  /// see [JsonCodec.decode]) to [T].
  ///
  /// See [request] for other parameters and more details.
  Future<T?> requestJson<T>({
    required String method,
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    bool requiresAuth = false,
    Cookie? cookie,
    ResponseErrorHandler? responseErrorHandler,
    required FromJson<T> fromJson,
  }) async {
    final response = await request(
      method: method,
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      requiresAuth: requiresAuth,
      cookie: cookie,
      responseErrorHandler: responseErrorHandler,
    );

    if (response.statusCode >= 300) {
      return null;
    }

    try {
      return fromJson(json.decode(response.body));
    } on TypeError catch (e) {
      if (responseErrorHandler != null) responseErrorHandler(response, e);
    }

    return null;
  }

  /// Makes an HTTP request to the [baseUrl] and returns the response.
  ///
  /// [method] is the HTTP method to use for the request.
  ///
  /// [path] is the URL path (after the [baseUrl]) to request from.
  ///
  /// [queryParameters] are the **unencoded** URL query parameters. Values will
  /// be coerced to a [String] or an [Iterable] of [String] by calling
  /// `toString()`.
  ///
  /// See the [Uri] constructor for details.
  ///
  /// [jsonObject] will be JSON encoded (see [JsonCodec.encode])
  /// for the request body.
  ///
  /// [formData] will be encoded as form fields (see [http.Request.bodyFields])
  /// for the request body.
  ///
  /// Each key in [files] will be the form field name, with the value as the
  /// file to upload.
  ///
  /// If [formData] or [files] is non-null, [jsonObject] must be null.
  ///
  /// [requiresAuth] is whether the request requires the authorization header.
  /// [token] must be non-null if [requiresAuth] is `true`.
  ///
  /// [responseErrorHandler] is called when a non-successful status code occurs.
  ///
  /// A 401 on a request with [requiresAuth] runs [refresh] once and retries,
  /// unless there is no [refreshToken] or the request uploads [files].
  Future<http.Response> request({
    required String method,
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    Map<String, String>? headers,
    bool requiresAuth = false,
    ResponseErrorHandler? responseErrorHandler,
    bool followRedirects = true,
    Cookie? cookie,
  }) async {
    final sentToken = token;
    final response = await _send(
      method: method,
      path: path,
      queryParameters: queryParameters,
      jsonObject: jsonObject,
      formData: formData,
      files: files,
      headers: headers,
      requiresAuth: requiresAuth,
      followRedirects: followRedirects,
      cookie: cookie,
    );

    final http.Response result;
    if (response.statusCode == 401 &&
        requiresAuth &&
        files == null &&
        refreshToken != null &&
        // Another request may have refreshed while this one was in flight.
        (token != sentToken || await refresh())) {
      result = await _send(
        method: method,
        path: path,
        queryParameters: queryParameters,
        jsonObject: jsonObject,
        formData: formData,
        // Logout names the refresh token; it was just renewed.
        headers: headers != null && headers.containsKey('x-refresh-token')
            ? {...headers, 'x-refresh-token': refreshToken!}
            : headers,
        requiresAuth: requiresAuth,
        followRedirects: followRedirects,
        cookie: cookie,
      );
    } else {
      result = response;
    }

    if (responseErrorHandler != null) {
      responseErrorHandler(result);
    }

    return result;
  }

  /// Swaps [refreshToken] for a new access and refresh token pair. Concurrent
  /// calls share one request. Returns false when the server refuses the
  /// refresh token; the tokens are then left as they were.
  Future<bool> refresh() {
    return _refreshing ??= _refresh().whenComplete(() => _refreshing = null);
  }

  Future<bool> _refresh() async {
    final current = refreshToken;
    if (current == null) return false;
    final response = await _send(
      method: 'POST',
      path: 'auth/refresh',
      headers: {'x-refresh-token': current},
    );
    if (response.statusCode != 200) return false;
    // A sign-in while this ran replaced the pair; keep the newer one.
    if (refreshToken != current) return true;
    final user = (json.decode(response.body) as Map<String, dynamic>)['user'];
    if (user case {
      'accessToken': final String access,
      'refreshToken': final String refresh,
    }) {
      token = access;
      refreshToken = refresh;
      onTokensChanged?.call(access, refresh);
      return true;
    }
    return false;
  }

  Future<http.Response> _send({
    required String method,
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? jsonObject,
    Map<String, String>? formData,
    Map<String, FileUpload>? files,
    Map<String, String>? headers,
    bool requiresAuth = false,
    bool followRedirects = true,
    Cookie? cookie,
  }) async {
    if (jsonObject != null && (formData != null || files != null)) {
      throw RequestError(
        'Cannot put jsonData and formData/files in the same request.',
      );
    }

    if (path.startsWith('/')) path = path.substring(1);
    // Coerce queryParameters' values to `String` or `Iterable<String>` as is
    // required by `Uri`.
    if (queryParameters != null &&
        queryParameters.isNotEmpty &&
        queryParameters is! Map<String, String> &&
        queryParameters is! Map<String, Iterable<String>>) {
      queryParameters = queryParameters.map((key, value) {
        if (value is String || value is Iterable<String>) {
          return MapEntry(key, value);
        }
        if (value is Iterable<dynamic>) {
          return MapEntry(key, value.map((e) => e.toString()));
        }
        return MapEntry(key, value.toString());
      });
    }
    // A server URL typed with a trailing slash must not become `//path`.
    final root = baseUrl.path.endsWith('/')
        ? baseUrl.path.substring(0, baseUrl.path.length - 1)
        : baseUrl.path;
    final url = baseUrl.replace(
      path: '$root/$path',
      queryParameters: queryParameters != null
          ? {...baseUrl.queryParameters, ...queryParameters}
          : null,
    );

    final http.BaseRequest baseRequest;

    if (formData != null || files != null) {
      final multiRequest = http.MultipartRequest(method, url);

      if (formData != null && formData.isNotEmpty) {
        multiRequest.fields.addAll(formData);
      }

      if (files != null && files.isNotEmpty) {
        await Future.wait(
          files.entries.map((entry) async {
            final field = entry.key;
            final file = entry.value;

            final mimeType = mimeTypeResolver.lookup(file.filename);
            if (mimeType == null) {
              throw RequestException(
                'Invalid MIME type for file: ${file.filename}',
              );
            }
            final mediaType = MediaType.parse(mimeType);

            multiRequest.files.add(
              await file.map(
                (file) {
                  return http.MultipartFile(
                    field,
                    file.byteStream,
                    file.length,
                    filename: file.filename,
                    contentType: mediaType,
                  );
                },
                fromBytes: (file) {
                  return http.MultipartFile.fromBytes(
                    field,
                    file.bytes,
                    filename: file.filename,
                    contentType: mediaType,
                  );
                },
                fromPath: (file) {
                  return http.MultipartFile.fromPath(
                    field,
                    file.filePath,
                    filename: file.filename,
                    contentType: mediaType,
                  );
                },
              ),
            );
          }),
          eagerError: true,
        );
      }

      baseRequest = multiRequest;
    } else {
      final request = http.Request(method, url);

      if (jsonObject != null) {
        request.headers.addAll(jsonHeader);
        request.body = json.encode(jsonObject);
      }

      baseRequest = request;
    }

    if (requiresAuth) {
      baseRequest.headers.addAll(authHeader);
    }

    if (cookie != null) {
      baseRequest.headers['cookie'] = "${cookie.name}=${cookie.value}";
    }

    if (headers != null) baseRequest.headers.addAll(headers);

    baseRequest.followRedirects = followRedirects;

    return http.Response.fromStream(await client.send(baseRequest));
  }

  /// Cleans up this AudiobookshelfAPI instance.
  /// No methods of this instance should be called after disposing.
  void dispose() {
    token = null;
    refreshToken = null;
    client.close();
    socket.dispose();
  }
}

class AuthError extends ErrorWithMessage {
  AuthError(super.message);
}

class UnsupportedSchemeError extends ErrorWithMessage {
  UnsupportedSchemeError(super.message);
}

class RequestError extends ErrorWithMessage {
  RequestError(super.message);
}

class RequestException extends ExceptionWithMessage {
  RequestException(super.message);
}
