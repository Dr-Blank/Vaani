import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/shared/widgets/item_cover.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// A 1×1 transparent PNG.
final _png = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

class _Covers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => Stream.value(_png);
}

void main() {
  test('near-square covers fill the frame, others show whole', () {
    expect(coverFit(null), BoxFit.cover);
    expect(coverFit(1), BoxFit.cover);
    expect(coverFit(0.95), BoxFit.cover);
    expect(coverFit(0.66), BoxFit.contain);
    expect(coverFit(1.5), BoxFit.contain);
  });

  testWidgets('a cover already decoded shows again without an error', (
    tester,
  ) async {
    Widget covers(int count) => ProviderScope(
      overrides: [coverImageProvider.overrideWith2((_) => _Covers())],
      child: MaterialApp(
        home: Column(
          children: [
            for (var i = 0; i < count; i++)
              const ItemCover(id: ItemId('b1'), size: 56),
          ],
        ),
      ),
    );
    await tester.pumpWidget(covers(1));
    await tester.pump();
    // decode for real, so the image cache holds it
    await tester.runAsync(() async {
      final element = find.byType(Image).evaluate().single;
      await precacheImage((element.widget as Image).image, element);
    });
    await tester.pump();

    // the second cover finds it in the cache and hears back at once
    await tester.pumpWidget(covers(2));
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byType(Image), findsNWidgets(2));
  });
}
