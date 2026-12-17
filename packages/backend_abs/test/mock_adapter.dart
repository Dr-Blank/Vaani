import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

typedef Handler = FutureOr<http.Response> Function(http.Request request);

/// A dio transport answered by [handler], written against package:http's
/// request and response types. Anything [handler] throws reaches the client
/// as a transport failure, as a socket error would.
final class MockAdapter implements HttpClientAdapter {
  MockAdapter(this.handler);

  final Handler handler;

  /// Whether the client let go of this transport.
  bool closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final request = http.Request(options.method, options.uri);
    options.headers.forEach((key, value) {
      if (value != null) request.headers[key] = '$value';
    });
    if (requestStream != null) {
      final body = BytesBuilder(copy: false);
      await requestStream.forEach(body.add);
      request.bodyBytes = body.takeBytes();
    }
    final response = await handler(request);
    return ResponseBody.fromBytes(
      response.bodyBytes,
      response.statusCode,
      headers: {
        for (final MapEntry(:key, :value) in response.headers.entries)
          key: [value],
      },
    );
  }

  @override
  void close({bool force = false}) => closed = true;
}
