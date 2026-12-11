import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/app/playback_client.dart';

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('install_id');
    addTearDown(() => dir.delete(recursive: true));
  });

  test('the install id is made once and then kept', () async {
    final file = File('${dir.path}/nested/device_id');

    final first = await installId(file);
    final second = await installId(file);

    expect(first, isNotEmpty);
    expect(second, first);
  });

  test('an empty id file gets a new id', () async {
    final file = File('${dir.path}/device_id')..writeAsStringSync('  ');

    expect(await installId(file), isNotEmpty);
  });
}
