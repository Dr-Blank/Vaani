import 'dart:async';

import 'package:logging/logging.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../http/abs_http.dart';
import '../json/drift.dart';
import '../json/readers.dart';
import '../views/item.dart';
import '../views/library.dart';
import '../views/user.dart';

final _logger = Logger('shelfsdk.socket');

/// Where a server's socket.io endpoint is. The address is the server's
/// origin and [path] carries any reverse-proxy subpath: socket.io reads a
/// path in the address as a namespace, not as a location.
final class SocketTarget {
  SocketTarget(Uri baseUrl, {this.headers = const {}})
    : origin = Uri(
        scheme: baseUrl.scheme,
        userInfo: baseUrl.userInfo.isEmpty ? null : baseUrl.userInfo,
        host: baseUrl.host,
        port: baseUrl.hasPort ? baseUrl.port : null,
      ),
      path = '${serverRoot(baseUrl).path}socket.io';

  final Uri origin;

  /// `/socket.io`, or `/abs/socket.io` for a server at `https://host/abs`.
  final String path;
  final Map<String, String> headers;
}

/// What [AbsSocket] needs of a socket.io connection; tests pass a fake.
abstract interface class SocketTransport {
  void on(String event, void Function(Object? data) handler);
  void off(String event, void Function(Object? data) handler);
  void emit(String event, Object? data);
  void connect();
  void dispose();
}

typedef SocketConnector = SocketTransport Function(SocketTarget target);

/// Live events from the server. Connects when the first stream is listened
/// to and sends the current access token on every connect, reconnects
/// included, so a refreshed token is used from then on.
final class AbsSocket {
  AbsSocket(this._http, {SocketConnector? connector})
    : _connector = connector ?? _IoTransport.new;

  final AbsHttp _http;
  final SocketConnector _connector;
  SocketTransport? _socket;

  /// Object payloads of [event], each marked with its event name for drift
  /// reports. Other payloads are reported and dropped.
  Stream<JsonMap> on(String event) {
    late final StreamController<JsonMap> controller;
    void handle(Object? data) {
      if (data is Map<String, Object?>) {
        controller.add(data.at('socket $event'));
      } else {
        JsonDrift.report(
          DriftEvent(
            path: 'socket',
            key: event,
            expected: 'object',
            actual: data,
          ),
        );
      }
    }

    controller = StreamController(
      onListen: () => _open().on(event, handle),
      onCancel: () => _socket?.off(event, handle),
    );
    return controller.stream;
  }

  /// `user_item_progress_updated`: the signed-in user's progress changed,
  /// here or on another device.
  Stream<ProgressUpdated> get progressUpdated =>
      on('user_item_progress_updated').map(ProgressUpdated.new);

  Stream<User> get userUpdated => on('user_updated').map(User.new);

  Stream<LibraryItem> get itemUpdated =>
      on('item_updated').map(LibraryItem.new);
  Stream<LibraryItem> get itemRemoved =>
      on('item_removed').map(LibraryItem.new);

  Stream<Library> get libraryAdded => on('library_added').map(Library.new);
  Stream<Library> get libraryUpdated => on('library_updated').map(Library.new);
  Stream<Library> get libraryRemoved => on('library_removed').map(Library.new);

  /// Disconnects; listening again connects anew.
  void close() {
    _socket?.dispose();
    _socket = null;
  }

  SocketTransport _open() {
    if (_socket case final socket?) return socket;
    final socket = _connector(
      SocketTarget(_http.baseUrl, headers: _http.extraHeaders),
    );
    _socket = socket;
    socket
      ..on('connect', (_) => socket.emit('auth', _http.accessToken))
      ..connect();
    return socket;
  }
}

/// `user_item_progress_updated`.
extension type const ProgressUpdated(JsonMap _j) {
  /// The progress entry's id.
  String get id => _j.str('id') ?? '';
  MediaProgress get data => MediaProgress(_j.obj('data'));
  JsonMap get raw => _j;
}

final class _IoTransport implements SocketTransport {
  _IoTransport(SocketTarget target)
    : _socket = io.io(
        target.origin.toString(),
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setPath(target.path)
            .setExtraHeaders(target.headers)
            .disableAutoConnect()
            .enableForceNew()
            .build(),
      ) {
    _socket
      ..onConnectError((e) => _logger.fine('connect failed: $e'))
      ..onDisconnect((reason) => _logger.fine('disconnected: $reason'));
  }

  final io.Socket _socket;

  @override
  void on(String event, void Function(Object? data) handler) =>
      _socket.on(event, handler);

  @override
  void off(String event, void Function(Object? data) handler) =>
      _socket.off(event, handler);

  @override
  void emit(String event, Object? data) => _socket.emit(event, data);

  @override
  void connect() => _socket.connect();

  @override
  void dispose() => _socket.dispose();
}
