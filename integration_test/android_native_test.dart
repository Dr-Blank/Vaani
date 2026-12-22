import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:vaani/data/downloads/file_fetcher.dart';
import 'package:vaani/data/downloads/free_space.dart';

// Exercises the app's Android side on a device build: the manifest and the
// launched activity, where a missing channel handler or service declaration
// only fails at runtime.
//
// fvm flutter test integration_test/android_native_test.dart -d <android>
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reads free space on the downloads volume', (tester) async {
    final dir = await getApplicationSupportDirectory();

    expect(await freeBytes(dir.path), greaterThan(0));
  }, skip: !Platform.isAndroid);

  testWidgets('downloads a file as a foreground task', (tester) async {
    final body = List<int>.generate(64 * 1024, (i) => i % 251);
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    server.listen(
      (request) => request.response
        ..contentLength = body.length
        ..add(body)
        ..close(),
    );
    final dir = await getApplicationSupportDirectory();
    final path = p.join(dir.path, 'native-test', 'file.bin');
    addTearDown(() => File(path).parent.delete(recursive: true));

    await tester.runAsync(
      () => BackgroundFileFetcher()
          .fetch(
            uri: Uri.parse('http://127.0.0.1:${server.port}/file.bin'),
            headers: const {},
            path: path,
            group: 'native-test',
            label: 'native test',
          )
          .timeout(const Duration(seconds: 60)),
    );

    expect(File(path).readAsBytesSync(), body);
  }, skip: !Platform.isAndroid);
}
