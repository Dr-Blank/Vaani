import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:json_annotation/json_annotation.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

/// Runs one shelfsdk call and turns every failure into a [BackendException].
/// shelfsdk reports HTTP errors through the handler and returns null, so the
/// status is checked here.
Future<T> absCall<T>(
  Future<T?> Function(abs.ResponseErrorHandler onResponse) request,
) async {
  final result = await absCallOrNull(request);
  if (result == null && null is! T) {
    throw const ServerException(status: 200, message: 'empty response');
  }
  return result as T;
}

/// Like [absCall], but a 404 gives null instead of [NotFoundException].
Future<T?> absCallOrNotFound<T>(
  Future<T?> Function(abs.ResponseErrorHandler onResponse) request,
) async {
  try {
    return await absCallOrNull(request);
  } on NotFoundException {
    return null;
  }
}

Future<T?> absCallOrNull<T>(
  Future<T?> Function(abs.ResponseErrorHandler onResponse) request,
) async {
  http.Response? failed;
  Object? parseError;
  void onResponse(http.Response response, [Object? error]) {
    if (error != null) {
      failed = response;
      parseError = error;
    } else if (response.statusCode >= 300) {
      failed = response;
    }
  }

  final T? result;
  try {
    result = await request(onResponse);
  } on BackendException {
    rethrow;
  } on CheckedFromJsonException catch (e) {
    throw ServerException(
      status: 200,
      message: 'unreadable ${e.className}.${e.key}: ${e.message}',
    );
  } on FormatException catch (e) {
    throw ServerException(status: 200, message: 'not JSON: ${e.message}');
  } on http.ClientException catch (e) {
    if (_isRefused(e)) throw ConnectionRefusedException(e.message, e);
    throw NetworkException(e.message, e);
  } on TlsException catch (e) {
    throw NetworkException('secure connection failed: ${e.message}', e);
  } on TimeoutException catch (e) {
    throw NetworkException('timed out', e);
  }

  if (failed case final response?) {
    throw exceptionForResponse(response, parseError);
  }
  return result;
}

/// ECONNREFUSED on Linux and Android, macOS and iOS, and Windows.
const _refusedCodes = {111, 61, 10061};

bool _isRefused(http.ClientException e) =>
    e is SocketException &&
    _refusedCodes.contains((e as SocketException).osError?.errorCode);

BackendException exceptionForResponse(http.Response response, [Object? error]) {
  final path = response.request?.url.path;
  if (error != null) {
    return ServerException(
      status: response.statusCode,
      message: 'unreadable response from $path: $error',
    );
  }
  return switch (response.statusCode) {
    401 => UnauthorizedException(path),
    403 => ForbiddenException(path),
    404 => NotFoundException(path),
    final status => ServerException(
      status: status,
      body: response.body,
      message: path,
    ),
  };
}
