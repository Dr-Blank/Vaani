import 'dart:io';

import 'package:flutter/services.dart';

/// Loads Roboto from the Flutter SDK, so text has its real width instead of
/// the test font's square glyphs. Call from `setUpAll`.
Future<void> loadRoboto() async {
  final loader = FontLoader('Roboto');
  for (final weight in ['Regular', 'Medium', 'Bold', 'Light']) {
    final bytes = File('${_materialFonts()}/Roboto-$weight.ttf');
    loader.addFont(Future.value(ByteData.sublistView(bytes.readAsBytesSync())));
  }
  await loader.load();
}

/// `<sdk>/bin/cache/artifacts/material_fonts`, found from FLUTTER_ROOT or,
/// failing that, from the test runner, which lives in the same cache.
String _materialFonts() {
  if (Platform.environment['FLUTTER_ROOT'] case final root?) {
    return '$root/bin/cache/artifacts/material_fonts';
  }
  var dir = File(Platform.resolvedExecutable).parent;
  while (dir.path != dir.parent.path) {
    final fonts = Directory('${dir.path}/material_fonts');
    if (fonts.existsSync()) return fonts.path;
    dir = dir.parent;
  }
  throw StateError('Flutter SDK fonts not found');
}
