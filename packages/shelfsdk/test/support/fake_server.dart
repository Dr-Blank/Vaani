import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef Reply = FutureOr<ResponseBody> Function(RequestOptions request);

/// Answers requests with [reply] and records each one.
final class FakeServer implements HttpClientAdapter {
  FakeServer(this.reply);

  Reply reply;
  final requests = <RequestOptions>[];

  Iterable<String> get paths => requests.map((r) => r.uri.path);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return reply(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object body, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

ResponseBody status(int code) => json({'error': 'x'}, code);

DioException offline(RequestOptions r) =>
    DioException.connectionError(requestOptions: r, reason: 'offline');
