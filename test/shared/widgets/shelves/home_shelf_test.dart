import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/api/image_provider.dart';
import 'package:vaani/shared/widgets/shelves/home_shelf.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _NoCover extends CoverImage {
  @override
  Stream<Uint8List> build(String itemId) =>
      StreamController<Uint8List>().stream;
}

Future<void> _pump(WidgetTester tester, Shelf shelf) => tester.pumpWidget(
  ProviderScope(
    overrides: [coverImageProvider.overrideWith2((_) => _NoCover())],
    child: MaterialApp(
      home: Scaffold(
        body: HomeShelf(title: shelf.label, shelf: shelf),
      ),
    ),
  ),
);

void main() {
  const lib = LibraryId('lib');

  testWidgets('a shelf of items shows each book with its authors and leaves '
      'podcasts out', (tester) async {
    await _pump(
      tester,
      const Shelf.items(
        id: 'recently-added',
        label: 'Recently Added',
        entries: [
          BookSummary(
            id: ItemId('b1'),
            libraryId: lib,
            title: 'Dune',
            authors: [
              AuthorRef(name: 'Frank Herbert'),
              AuthorRef(name: 'Brian Herbert'),
            ],
          ),
          PodcastSummary(id: ItemId('p1'), libraryId: lib, title: 'A Show'),
        ],
      ),
    );

    expect(find.text('Recently Added'), findsOneWidget);
    expect(find.text('Dune'), findsOneWidget);
    expect(find.text('Frank Herbert, Brian Herbert'), findsOneWidget);
    expect(find.text('A Show'), findsNothing);
  });

  testWidgets('a shelf of authors shows their names', (tester) async {
    await _pump(
      tester,
      const Shelf.authors(
        id: 'newest-authors',
        label: 'Newest Authors',
        entries: [
          Author(id: AuthorId('a1'), libraryId: lib, name: 'Aesop'),
          Author(id: AuthorId('a2'), libraryId: lib, name: 'Ursula K. Le Guin'),
        ],
      ),
    );

    expect(find.text('Aesop'), findsOneWidget);
    expect(find.text('Ursula K. Le Guin'), findsOneWidget);
  });
}
