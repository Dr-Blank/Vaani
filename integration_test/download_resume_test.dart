import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:vaani/data/downloads/file_fetcher.dart';

// Interrupts downloads with the real downloader, against a server that
// answers like Audiobookshelf: a weak ETag, and byte ranges.
//
// fvm flutter test integration_test/download_resume_test.dart -d linux
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const group = 'resume-test';
  // One for all tests, as in the app: the downloader has one listener.
  final fetcher = BackgroundFileFetcher();
  late _Server server;
  late String path;

  Future<void> fetch({void Function(FetchProgress)? onProgress}) =>
      fetcher.fetch(
        uri: server.uri,
        headers: const {},
        path: path,
        group: group,
        label: 'resume test',
        onProgress: onProgress,
      );

  Future<void> serve({required int megabytes, int? dropAfter}) async {
    server = await _Server.start(megabytes << 20, dropAfter: dropAfter);
    addTearDown(server.close);
    final dir = await getApplicationSupportDirectory();
    path = p.join(dir.path, group, 'book.m4b');
    final folder = File(path).parent;
    if (folder.existsSync()) folder.deleteSync(recursive: true);
    addTearDown(() {
      if (folder.existsSync()) folder.deleteSync(recursive: true);
    });
  }

  testWidgets(
    'a paused download carries on from its kept part',
    timeout: const Timeout(Duration(minutes: 1)),
    (tester) async {
      await tester.runAsync(() async {
        await serve(megabytes: 4);
        final partway = Completer<void>();
        final paused = expectLater(
          fetch(
            onProgress: (progress) {
              if (progress.fraction > 0.2 && !partway.isCompleted) {
                partway.complete();
              }
            },
          ),
          throwsA(isA<FetchPaused>()),
        );
        await partway.future;
        await fetcher.pause(group);
        await paused;
        await fetch();
      });

      expect(server.ranges, [isNull, matches(r'^bytes=[1-9]\d*-$')]);
      expect(File(path).readAsBytesSync(), server.body);
    },
  );

  testWidgets(
    'a download that keeps losing its connection finishes while it gets on',
    timeout: const Timeout(Duration(minutes: 2)),
    (tester) async {
      await tester.runAsync(() async {
        await serve(megabytes: 9, dropAfter: 3 << 19);
        await fetch();
      });

      expect(
        server.ranges.length - 1,
        greaterThan(BackgroundFileFetcher.retries),
        reason: 'lost the connection more often than it may without progress',
      );
      expect(
        server.ranges.skip(1),
        everyElement(matches(r'^bytes=[1-9]\d*-$')),
      );
      expect(File(path).readAsBytesSync(), server.body);
    },
  );
}

class _Server {
  _Server._(this._server, this.body, this._dropAfter) {
    _server.listen(_serve);
  }

  /// Serves [size] bytes; hangs up after [dropAfter] bytes of each answer.
  static Future<_Server> start(int size, {int? dropAfter}) async => _Server._(
    await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
    Uint8List.fromList(List.generate(size, (i) => (i * 31 + i ~/ 251) % 256)),
    dropAfter,
  );

  final HttpServer _server;
  final Uint8List body;
  final int? _dropAfter;

  /// The byte range each request asked for, in order.
  final ranges = <String?>[];

  Uri get uri => Uri.parse('http://127.0.0.1:${_server.port}/book.m4b');

  Future<void> close() => _server.close(force: true);

  Future<void> _serve(HttpRequest request) async {
    final range = request.headers.value(HttpHeaders.rangeHeader);
    ranges.add(range);
    final start = range == null
        ? 0
        : int.parse(RegExp(r'^bytes=(\d+)-').firstMatch(range)!.group(1)!);
    final response = request.response
      ..bufferOutput = false
      ..statusCode = range == null ? HttpStatus.ok : HttpStatus.partialContent
      ..contentLength = body.length - start;
    response.headers
      ..set(HttpHeaders.acceptRangesHeader, 'bytes')
      ..set(HttpHeaders.etagHeader, 'W/"400000-1a15904b57f"');
    if (range != null) {
      response.headers.set(
        HttpHeaders.contentRangeHeader,
        'bytes $start-${body.length - 1}/${body.length}',
      );
    }
    final end = switch (_dropAfter) {
      final drop? => (start + drop).clamp(0, body.length),
      null => body.length,
    };
    try {
      const chunk = 64 * 1024;
      for (var i = start; i < end; i += chunk) {
        response.add(Uint8List.sublistView(body, i, (i + chunk).clamp(0, end)));
        await response.flush();
        // Slow enough to pause partway.
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      // Hangs up when less was sent than announced.
      await response.close();
    } on Exception {
      // The client hung up, as it does on pause, or this end did.
    }
  }
}
