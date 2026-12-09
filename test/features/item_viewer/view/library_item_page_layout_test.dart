import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/view/library_item_actions.dart';
import 'package:vaani/features/item_viewer/view/library_item_metadata.dart';
import 'package:vaani/features/item_viewer/view/library_item_page.dart';
import 'package:vaani/router/models/library_item_extras.dart';

import '../item_viewer_fixtures.dart';

/// Sections of the item page, top to bottom. The hero section is a sliver, so
/// its box is the [AnimatedSize] inside it.
final _sections = {
  'metadata': find.byType(LibraryItemMetadata, skipOffstage: false),
  'actions': find.byType(LibraryItemActions, skipOffstage: false),
  'description': find.byType(LibraryItemDescription, skipOffstage: false),
};

/// Where each section sits; null when it is far below the fold and not built.
Map<String, Rect?> _layout(WidgetTester tester) => {
  for (final MapEntry(:key, :value) in _sections.entries)
    key: value.evaluate().isEmpty ? null : tester.getRect(value),
};

String _describe(Rect? r) =>
    r == null ? 'not built' : 'top ${r.top}, height ${r.height}';

void main() {
  for (final MapEntry(key: screenName, value: screen)
      in itemViewerScreens.entries) {
    for (final (textName, texts) in bookTextVariants) {
      testWidgets(
        'page opened from a shelf on $screenName with $textName text does '
        'not move when the full item arrives',
        (tester) async {
          tester.view.physicalSize = screen;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          final harness = ItemViewerHarness();
          await tester.pumpWidget(
            ProviderScope(
              overrides: harness.overrides,
              child: MaterialApp(
                home: LibraryItemPage(
                  itemId: itemId.value,
                  extra: LibraryItemExtras(book: cachedBook(texts)),
                ),
              ),
            ),
          );
          await tester.pump();
          final errorBefore = tester.takeException();
          final before = _layout(tester);

          harness.deliver(fullDetail(texts));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          final errorAfter = tester.takeException();
          final after = _layout(tester);

          final report = [
            for (final name in _sections.keys)
              '$name: ${_describe(before[name])} -> ${_describe(after[name])}',
            if (errorBefore != null) 'error before: $errorBefore',
            if (errorAfter != null) 'error after: $errorAfter',
          ].join('\n');
          // ignore: avoid_print
          print('[$screenName/$textName]\n$report');

          expect(errorBefore, isNull, reason: report);
          expect(errorAfter, isNull, reason: report);

          // the play button lines up with the cover above it
          final coverWidth = min(screen.width * 0.4, screen.height * 0.25);
          expect(
            tester
                .getSize(find.byType(FilledButton, skipOffstage: false))
                .width,
            coverWidth,
          );

          for (final name in _sections.keys) {
            expect(
              after[name]?.top,
              before[name]?.top,
              reason: '$name moved\n$report',
            );
          }
          // the description is last, so only its own height may differ
          for (final name in ['metadata', 'actions']) {
            expect(
              after[name]?.height,
              before[name]?.height,
              reason: '$name resized\n$report',
            );
          }
        },
      );
    }
  }
}
