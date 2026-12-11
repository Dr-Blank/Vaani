import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';

/// Where screenshots land; `SCREENSHOT_DIR` overrides it.
final screenshotDir =
    Platform.environment['SCREENSHOT_DIR'] ?? 'build/screenshots';

/// Phone-sized surface, in logical pixels.
const phone = Size(412, 915);

/// Renders [child] in a themed app with [overrides] and writes
/// `<screenshotDir>/<name>.png`. [act] runs once the screen has settled,
/// e.g. to type a query. Images are decoded before the capture, so covers
/// show.
Future<void> screenshot(
  WidgetTester tester,
  String name,
  Widget child, {
  List<Override> overrides = const [],
  Future<void> Function()? act,
  Size size = phone,
  Brightness brightness = Brightness.light,
  double pixelRatio = 2,
}) async {
  tester.view
    ..physicalSize = size * pixelRatio
    ..devicePixelRatio = pixelRatio;
  addTearDown(tester.view.reset);
  final boundary = GlobalKey();
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: RepaintBoundary(
        key: boundary,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6750A4),
              brightness: brightness,
            ),
          ),
          home: child,
        ),
      ),
    ),
  );
  // Let providers emit, then decode images for real (fake async can't).
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
  }
  if (act != null) {
    await act();
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
  await tester.runAsync(() async {
    for (final element in find.byType(Image).evaluate()) {
      await precacheImage((element.widget as Image).image, element);
    }
  });
  await tester.pump(const Duration(seconds: 1));
  final render =
      boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await render.toImage(pixelRatio: pixelRatio);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$screenshotDir/$name.png')..createSync(recursive: true);
    file.writeAsBytesSync(png!.buffer.asUint8List());
  });
}

/// A plain cover of [color] with [label] on it, as PNG bytes.
Future<Uint8List> fakeCover(
  WidgetTester tester,
  Color color, {
  String label = '',
}) async => (await tester.runAsync(() async {
  const side = 300.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)
    ..drawRect(const Rect.fromLTWH(0, 0, side, side), Paint()..color = color);
  final text = TextPainter(
    text: TextSpan(
      text: label,
      style: const TextStyle(
        fontFamily: 'Roboto',
        fontSize: 40,
        color: Color(0xFFFFFFFF),
        fontWeight: FontWeight.bold,
      ),
    ),
    textDirection: TextDirection.ltr,
    textAlign: TextAlign.center,
  )..layout(maxWidth: side - 40);
  text.paint(canvas, Offset(20, (side - text.height) / 2));
  final image = await recorder.endRecording().toImage(
    side.toInt(),
    side.toInt(),
  );
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  return png!.buffer.asUint8List();
}))!;
