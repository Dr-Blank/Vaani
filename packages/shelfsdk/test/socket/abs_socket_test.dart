import 'dart:convert';
import 'dart:io';

import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

/// A fixture of the newest stable corpus version. Event payloads are built
/// from these: ABS sends the same object shapes over the socket.
Map<String, Object?> _fixture(String name) =>
    jsonDecode(File('test/fixtures/abs/2.38.0/$name.json').readAsStringSync())
        as Map<String, Object?>;

final class _FakeSocket implements SocketTransport {
  _FakeSocket(this.target);

  final SocketTarget target;
  final handlers = <String, List<void Function(Object?)>>{};
  final emitted = <(String, Object?)>[];
  var connects = 0;
  var disposed = false;

  /// The server sends [event].
  void send(String event, Object? data) {
    for (final handler in [...?handlers[event]]) {
      handler(data);
    }
  }

  @override
  void on(String event, void Function(Object? data) handler) =>
      (handlers[event] ??= []).add(handler);

  @override
  void off(String event, void Function(Object? data) handler) =>
      handlers[event]?.remove(handler);

  @override
  void emit(String event, Object? data) => emitted.add((event, data));

  @override
  void connect() => connects++;

  @override
  void dispose() => disposed = true;
}

void main() {
  late AbsHttp http;
  late List<_FakeSocket> sockets;
  late AbsSocket socket;
  final drift = <DriftEvent>[];

  setUp(() {
    drift.clear();
    JsonDrift.reporter = drift.add;
    http = AbsHttp(
      baseUrl: Uri.parse('http://nas.local:8080/abs'),
      extraHeaders: {'X-Proxy-Key': 'k'},
      accessToken: 'a1',
      refreshToken: 'r1',
    );
    sockets = [];
    socket = AbsSocket(
      http,
      connector: (target) {
        final fake = _FakeSocket(target);
        sockets.add(fake);
        return fake;
      },
    );
  });
  tearDown(() => JsonDrift.reporter = JsonDrift.logDrift);

  group('target', () {
    test('a reverse-proxy subpath goes in the path, not the address', () {
      final target = SocketTarget(Uri.parse('http://nas.local:8080/abs/'));
      expect(target.origin.toString(), 'http://nas.local:8080');
      expect(target.path, '/abs/socket.io');
    });

    test('a server at the root', () {
      final target = SocketTarget(Uri.parse('https://abs.example'));
      expect(target.origin.toString(), 'https://abs.example');
      expect(target.path, '/socket.io');
    });
  });

  test('connects on first listen, with the extra headers', () async {
    expect(sockets, isEmpty);

    final a = socket.libraryAdded.listen((_) {});
    final b = socket.itemUpdated.listen((_) {});

    expect(sockets, hasLength(1));
    expect(sockets.single.connects, 1);
    expect(sockets.single.target.path, '/abs/socket.io');
    expect(sockets.single.target.headers, {'X-Proxy-Key': 'k'});
    await a.cancel();
    await b.cancel();
  });

  test('signs in with the current token on every connect', () async {
    final sub = socket.libraryAdded.listen((_) {});
    final fake = sockets.single;

    fake.send('connect', null);
    http.setTokens('a2', 'r2');
    fake.send('connect', null);

    expect(fake.emitted, [('auth', 'a1'), ('auth', 'a2')]);
    await sub.cancel();
  });

  test('events arrive as views of their payload', () async {
    final progress = <ProgressUpdated>[];
    final users = <User>[];
    final items = <LibraryItem>[];
    final removed = <LibraryItem>[];
    final libraries = <Library>[];
    final subs = [
      socket.progressUpdated.listen(progress.add),
      socket.userUpdated.listen(users.add),
      socket.itemUpdated.listen(items.add),
      socket.itemRemoved.listen(removed.add),
      socket.libraryAdded.listen(libraries.add),
      socket.libraryUpdated.listen(libraries.add),
      socket.libraryRemoved.listen(libraries.add),
    ];
    final fake = sockets.single;
    final book = _fixture('item__book_chapters');
    final library =
        (_fixture('libraries')['libraries']! as List).first
            as Map<String, Object?>;

    fake
      ..send('user_item_progress_updated', {
        'id': 'p1',
        'sessionId': 's1',
        'deviceDescription': 'Phone',
        'data': _fixture('progress__book'),
      })
      ..send('user_updated', _fixture('me'))
      ..send('item_updated', book)
      ..send('item_removed', {'id': book['id'], 'libraryId': book['libraryId']})
      ..send('library_added', library)
      ..send('library_updated', library)
      ..send('library_removed', library);
    await pumpEventQueue();

    expect(progress.single.id, 'p1');
    expect(progress.single.data.libraryItemId, isNotEmpty);
    expect(users.single.username, isNotEmpty);
    expect(items.single.id, book['id']);
    expect(removed.single.libraryId, book['libraryId']);
    expect(libraries.map((l) => l.id), everyElement(library['id']));
    expect(libraries, hasLength(3));
    expect(drift, isEmpty);
    for (final sub in subs) {
      await sub.cancel();
    }
  });

  test('a payload that is no object is reported and dropped', () async {
    final received = <Library>[];
    final sub = socket.libraryAdded.listen(received.add);

    sockets.single.send('library_added', 'oops');
    await pumpEventQueue();

    expect(received, isEmpty);
    expect(drift.single.key, 'library_added');
    await sub.cancel();
  });

  test('a cancelled stream stops listening', () async {
    final received = <Library>[];
    final sub = socket.libraryAdded.listen(received.add);
    await sub.cancel();

    sockets.single.send('library_added', {'id': 'l1'});
    await pumpEventQueue();

    expect(received, isEmpty);
    expect(sockets.single.handlers['library_added'], isEmpty);
  });

  test('the real client asks for socket.io under the subpath', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final firstRequest = server.first;
    final live = AbsSocket(
      AbsHttp(
        baseUrl: Uri.parse('http://127.0.0.1:${server.port}/abs/'),
        extraHeaders: {'X-Proxy-Key': 'k'},
        accessToken: 'a1',
      ),
    );
    final sub = live.libraryAdded.listen((_) {});

    final request = await firstRequest.timeout(const Duration(seconds: 5));
    request.response.statusCode = HttpStatus.notFound;
    await request.response.close();
    live.close();
    await sub.cancel();

    expect(request.uri.path, '/abs/socket.io/');
    expect(request.uri.queryParameters['transport'], 'websocket');
    expect(request.headers.value('x-proxy-key'), 'k');
  });

  test('close disconnects; listening again connects anew', () async {
    final first = socket.libraryAdded.listen((_) {});
    socket.close();
    expect(sockets.single.disposed, isTrue);
    await first.cancel();

    final second = socket.libraryAdded.listen((_) {});

    expect(sockets, hasLength(2));
    expect(sockets.last.connects, 1);
    await second.cancel();
  });
}
