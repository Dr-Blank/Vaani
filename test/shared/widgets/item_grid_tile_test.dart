import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/shared/widgets/item_grid_tile.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _Covers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => const Stream.empty();
}

const _book = BookSummary(
  id: ItemId('b1'),
  libraryId: LibraryId('lib'),
  title: 'Reasons to Stay Alive, and Other Very Long Titles',
  authors: [AuthorRef(name: 'Matt Haig')],
);

void main() {
  for (final (width, scale) in [
    (320.0, 1.0),
    (412.0, 1.0),
    (700.0, 1.0),
    (412.0, 1.3),
    (412.0, 2.0),
  ]) {
    testWidgets('a grid tile fits its cell at $width wide, text ×$scale', (
      tester,
    ) async {
      tester.view
        ..physicalSize = Size(width, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            coverImageProvider.overrideWith2((_) => _Covers()),
            itemProgressProvider.overrideWith((ref, id) => Stream.value(null)),
          ],
          child: MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(
                size: Size(width, 900),
                textScaler: TextScaler.linear(scale),
              ),
              child: Scaffold(
                body: Builder(
                  builder: (context) => GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: itemGridDelegate(context),
                    itemCount: 4,
                    itemBuilder: (_, _) => const ItemGridTile(item: _book),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  }
}
