import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/widgets/section_header.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget header) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(width: 400, child: Column(children: [header])),
      ),
    ),
  );

  for (final title in ['Tags', 'Narrators and other long things']) {
    testWidgets('"See all" sits at the right edge after "$title"', (
      tester,
    ) async {
      await pump(
        tester,
        SectionHeader(title: title, count: '12', onSeeAll: () {}),
      );

      final chevron = tester.getRect(find.byIcon(Icons.chevron_right));
      expect(chevron.right, 400 - 16);
    });
  }

  testWidgets('the whole row opens the full list', (tester) async {
    var opened = 0;
    await pump(
      tester,
      SectionHeader(title: 'Books', count: '6', onSeeAll: () => opened++),
    );

    // left of centre: neither the title nor "See all"
    await tester.tapAt(tester.getCenter(find.byType(SectionHeader)));
    await tester.tap(find.text('Books'));
    await tester.tap(find.text('See all'));

    expect(opened, 3);
  });

  testWidgets('without its text it still opens the list', (tester) async {
    var opened = 0;
    await pump(
      tester,
      SectionHeader(
        title: 'Books',
        count: '9',
        onSeeAll: () => opened++,
        seeAllText: false,
      ),
    );

    expect(find.text('See all'), findsNothing);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    await tester.tap(find.text('Books'));
    expect(opened, 1);
  });

  testWidgets('with nothing more to see it is plain text', (tester) async {
    await pump(tester, const SectionHeader(title: 'Genres', count: '4'));

    expect(find.text('See all'), findsNothing);
    expect(find.byType(InkWell), findsNothing);
  });
}
