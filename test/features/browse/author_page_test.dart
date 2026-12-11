import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/browse/view/author_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _Covers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => const Stream.empty();
}

const _lib = LibraryId('lib');

final _series = SeriesDetail(
  series: const Series(
    id: SeriesId('s1'),
    libraryId: _lib,
    name: 'The Stormlight Archive',
  ),
  books: [
    for (final id in ['a', 'b', 'c'])
      BookSummary(id: ItemId(id), libraryId: _lib, title: id),
  ],
);

void main() {
  for (final scale in [1.0, 1.3, 2.0]) {
    testWidgets('a series in the author row fits at text ×$scale', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [coverImageProvider.overrideWith2((_) => _Covers())],
          child: MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale)),
              child: Scaffold(
                body: Builder(
                  builder: (context) => Align(
                    alignment: Alignment.topLeft,
                    child: SizedBox(
                      height: seriesShelfHeight(context),
                      child: SeriesShelfTile(series: _series),
                    ),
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
