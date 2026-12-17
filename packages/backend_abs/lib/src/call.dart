import 'dart:io';

import 'package:dio/dio.dart' show HttpClientAdapter;
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

/// A client for the server at [baseUrl]. [adapter] replaces the HTTP
/// transport, for tests.
abs.AbsClient absClient(
  Uri baseUrl, {
  String? accessToken,
  String? refreshToken,
  HttpClientAdapter? adapter,
}) => abs.AbsClient(
  abs.AbsHttp(
    baseUrl: baseUrl,
    accessToken: accessToken,
    refreshToken: refreshToken,
    adapter: adapter,
  ),
);

/// Runs one shelfsdk call and turns its failure into a [BackendException].
Future<T> absCall<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on abs.AbsException catch (e) {
    throw backendException(e);
  }
}

/// Like [absCall], but a 404 gives null instead of [NotFoundException].
Future<T?> absCallOrNotFound<T>(Future<T> Function() request) async {
  try {
    return await absCall(request);
  } on NotFoundException {
    return null;
  }
}

BackendException backendException(abs.AbsException e) => switch (e) {
  abs.AbsAuthException() => UnauthorizedException(e.message),
  abs.AbsHttpException(statusCode: 403, :final path) => ForbiddenException(
    path,
  ),
  abs.AbsHttpException(statusCode: 404, :final path) => NotFoundException(path),
  abs.AbsHttpException(:final statusCode, :final body, :final path) =>
    ServerException(status: statusCode, body: body, message: path),
  abs.AbsNetworkException(:final cause) when _isRefused(cause) =>
    ConnectionRefusedException(e.message, cause),
  abs.AbsNetworkException(:final cause) => NetworkException(e.message, cause),
  abs.AbsCancelledException() => NetworkException(e.message),
  abs.AbsParseException() => ServerException(
    status: 200,
    message: 'unreadable reply: ${e.message}',
  ),
};

/// ECONNREFUSED on Linux and Android, macOS and iOS, and Windows.
const _refusedCodes = {111, 61, 10061};

bool _isRefused(Object? cause) =>
    cause is SocketException &&
    _refusedCodes.contains(cause.osError?.errorCode);
