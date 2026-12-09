import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/view/library_item_metadata.dart';
import 'package:vaani/features/item_viewer/view/library_item_page.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../test/features/item_viewer/item_viewer_fixtures.dart';
import 'support/screenshot.dart';

Widget _page() => LibraryItemPage(
  itemId: itemId.value,
  extra: LibraryItemExtras(book: cachedBook(shortTexts)),
);

void main() {
  testWidgets('item page, loaded', (tester) async {
    final cover = await fakeCover(tester, Colors.deepOrange, label: 'Dune');
    await screenshot(
      tester,
      'item-loaded',
      _page(),
      overrides: ItemViewerHarness(
        detail: fullDetail(shortTexts),
        cover: cover,
      ).overrides,
    );
  });

  testWidgets('item page, loaded, with progress', (tester) async {
    final cover = await fakeCover(tester, Colors.deepOrange, label: 'Dune');
    await screenshot(
      tester,
      'item-progress',
      _page(),
      overrides: ItemViewerHarness(
        detail: fullDetail(shortTexts),
        cover: cover,
        progress: Progress(
          itemId: itemId,
          position: const Duration(hours: 3),
          duration: const Duration(hours: 10, minutes: 30),
          fraction: 3 / 10.5,
          lastUpdate: DateTime.utc(2026),
        ),
      ).overrides,
    );
  });

  testWidgets('item page, shelf data only', (tester) async {
    final cover = await fakeCover(tester, Colors.deepOrange, label: 'Dune');
    await screenshot(
      tester,
      'item-placeholder',
      _page(),
      overrides: ItemViewerHarness(cover: cover).overrides,
    );
  });

  testWidgets('item metadata, longest quips, small phone', (tester) async {
    final detail = fullDetail(shortTexts);
    await screenshot(
      tester,
      'item-quips',
      const Scaffold(
        body: Padding(
          padding: EdgeInsets.only(top: 40),
          child: LibraryItemMetadata(
            id: itemId,
            quips: (
              length: 'time is just a concept',
              size: 'no scale handy',
              format: 'some kind of audio',
              published: 'some year or other',
            ),
          ),
        ),
      ),
      size: const Size(320, 200),
      overrides: ItemViewerHarness(
        detail: detail.copyWith(
          book: detail.book.copyWith(duration: null),
          publishedYear: null,
          tracks: const [
            TrackInfo(
              index: 1,
              startOffset: Duration.zero,
              duration: Duration(hours: 1),
            ),
          ],
        ),
      ).overrides,
    );
  });

  testWidgets('item page, failed with nothing cached', (tester) async {
    await screenshot(
      tester,
      'item-error',
      LibraryItemPage(itemId: itemId.value),
      overrides: ItemViewerHarness(error: const NetworkException('offline'))
          .overrides,
    );
  });
}
