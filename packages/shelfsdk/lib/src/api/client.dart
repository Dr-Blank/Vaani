import 'package:dio/dio.dart';

import '../errors.dart';
import '../http/abs_http.dart';
import '../json/readers.dart';
import '../socket/abs_socket.dart';
import 'auth.dart';
import 'items.dart';
import 'libraries.dart';
import 'lists.dart';
import 'me.dart';

/// An Audiobookshelf server, by area: `client.libraries.items(...)`.
/// Calls return views over the reply or throw an [AbsException].
final class AbsClient {
  /// [socketConnector] replaces the socket.io connection, for tests.
  AbsClient(this.http, {SocketConnector? socketConnector})
    : socket = AbsSocket(http, connector: socketConnector);

  final AbsHttp http;

  /// Live events; connects on first listen.
  final AbsSocket socket;

  late final auth = AuthArea(this);
  late final me = MeArea(this);
  late final libraries = LibrariesArea(this);
  late final items = ItemsArea(this);
  late final sessions = SessionsArea(this);
  late final authors = AuthorsArea(this);
  late final series = SeriesArea(this);
  late final collections = CollectionsArea(this);
  late final playlists = PlaylistsArea(this);
  late final podcasts = PodcastsArea(this);

  Uri get baseUrl => http.baseUrl;

  void close() {
    socket.close();
    http.close();
  }

  /// A request whose reply is one JSON object; [label] names it in drift
  /// reports (`item`, `library items`).
  Future<JsonMap> object(
    String method,
    String path, {
    required String label,
    Map<String, Object?>? query,
    Object? body,
    Map<String, String>? headers,
    bool auth = true,
    CancelToken? cancelToken,
  }) async {
    final response = await http.send(
      method,
      path,
      query: query,
      body: body,
      headers: headers,
      auth: auth,
      cancelToken: cancelToken,
    );
    if (jsonBody(response.data) case final Map<String, Object?> json) {
      return json.at(label);
    }
    throw AbsParseException(
      '$method $path: expected a JSON object',
      location: label,
    );
  }

  /// A GET whose reply is a JSON array of objects, each read with [read];
  /// bad entries are reported and skipped.
  Future<List<T>> array<T>(
    String path, {
    required String label,
    required T Function(JsonMap json) read,
  }) async {
    final response = await http.send('GET', path);
    final data = jsonBody(response.data);
    if (data is! List) {
      throw AbsParseException(
        'GET $path: expected a JSON list',
        location: label,
      );
    }
    return <String, Object?>{label: data}.list(label, read);
  }

  /// A request whose reply body does not matter (`OK`, or ignored).
  Future<void> send(
    String method,
    String path, {
    Map<String, Object?>? query,
    Object? body,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => http.send(
    method,
    path,
    query: query,
    body: body,
    headers: headers,
    responseType: ResponseType.plain,
    cancelToken: cancelToken,
  );
}

/// Base of every area: the client it calls through.
abstract base class Area {
  const Area(this.client);

  final AbsClient client;
}
