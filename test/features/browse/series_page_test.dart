import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/browse/view/series_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Opens a page showing its fan value; returns a reader of it.
Future<double Function()> _openFanPage(
  WidgetTester tester, {
  bool still = false,
}) async {
  final navigator = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: still),
      child: MaterialApp(navigatorKey: navigator, home: const SizedBox()),
    ),
  );
  navigator.currentState!.push(
    MaterialPageRoute<void>(
      builder: (_) => HookBuilder(
        builder: (context) => Text('fan ${useFanOnArrival(context)}'),
      ),
    ),
  );
  await tester.pump();
  return () {
    final text = tester.widget<Text>(find.textContaining('fan ')).data!;
    return double.parse(text.substring(4));
  };
}

BookSummary _book(String id, [List<String> authors = const []]) => BookSummary(
  id: ItemId(id),
  libraryId: const LibraryId('lib'),
  title: id,
  authors: [for (final a in authors) AuthorRef(name: a)],
);

void main() {
  test('one author across the series is its author', () {
    final author = soleAuthor([
      _book('a', ['X']),
      _book('b', ['X', 'Y']),
    ]);
    expect(author?.name, 'X');
  });

  test('a first book naming no author does not hide the one others name', () {
    expect(
      soleAuthor([
        _book('a'),
        _book('b', ['X']),
      ])?.name,
      'X',
    );
  });

  testWidgets('the covers stay stacked while the page slides in, then fan', (
    tester,
  ) async {
    final fan = await _openFanPage(tester);

    await tester.pump(const Duration(milliseconds: 100));
    expect(fan(), 0);

    await tester.pumpAndSettle();
    expect(fan(), closeTo(1, 0.001));
  });

  testWidgets('with animations off they are fanned at once', (tester) async {
    final fan = await _openFanPage(tester, still: true);
    await tester.pump();

    expect(fan(), 1);
  });

  test('different authors, or none, give no author', () {
    expect(
      soleAuthor([
        _book('a', ['X']),
        _book('b', ['Y']),
      ]),
      isNull,
    );
    expect(soleAuthor([_book('a'), _book('b')]), isNull);
    expect(soleAuthor(const []), isNull);
  });
}
