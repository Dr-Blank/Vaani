import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/view/library_item_hero_section.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';

import '../item_viewer_fixtures.dart';

Future<void> _pump(
  WidgetTester tester,
  ItemViewerHarness harness,
  BookTexts texts,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: harness.overrides,
      child: MaterialApp(
        home: Builder(
          builder: (context) => ThemeProvider(
            initTheme: Theme.of(context),
            child: ThemeSwitchingArea(
              child: Scaffold(
                body: CustomScrollView(
                  slivers: [
                    LibraryItemHeroSection(
                      itemId: itemId,
                      extraMap: LibraryItemExtras(book: cachedBook(texts)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

final _heroBox = find.descendant(
  of: find.byType(LibraryItemHeroSection),
  matching: find.byType(AnimatedSize),
);

void main() {
  for (final MapEntry(key: screenName, value: screen)
      in itemViewerScreens.entries) {
    for (final (textName, texts) in bookTextVariants) {
      testWidgets(
        'cached series book on $screenName with $textName text: no error, '
        'no height change when the full item arrives',
        (tester) async {
          tester.view.physicalSize = screen;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final harness = ItemViewerHarness();

          await _pump(tester, harness, texts);

          expect(tester.takeException(), isNull);
          final seriesLabel = '#${texts.sequence} of ${texts.series}';
          expect(find.text(seriesLabel), findsOneWidget);
          expect(find.text(texts.narrator), findsOneWidget);
          expect(find.text(texts.subtitle), findsOneWidget);
          final cachedHeight = tester.getSize(_heroBox).height;

          harness.deliver(fullDetail(texts));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));

          expect(tester.takeException(), isNull);
          expect(find.text(seriesLabel), findsOneWidget);
          expect(find.text(texts.narrator), findsOneWidget);
          expect(tester.getSize(_heroBox).height, cachedHeight);
        },
      );
    }
  }
}
