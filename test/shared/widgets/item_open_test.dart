import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/widgets/item_grid_tile.dart';
import 'package:vaani/shared/widgets/item_list_tile.dart';
import 'package:vaani_domain/vaani_domain.dart';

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

const _book = BookSummary(
  id: ItemId('b1'),
  libraryId: LibraryId('lib'),
  title: 'The Hobbit',
  authors: [AuthorRef(name: 'J. R. R. Tolkien')],
);

void main() {
  for (final (name, tile) in [
    ('list', const ItemListTile(item: _book) as Widget),
    ('grid', const SizedBox(width: 160, child: ItemGridTile(item: _book))),
  ]) {
    testWidgets('a $name tile has the item page cover ready before it opens '
        'the page, so the hero lands on a sized image', (tester) async {
      late BuildContext pageContext;
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, _) => Scaffold(body: Center(child: tile)),
          ),
          GoRoute(
            path: '/item/:${Routes.libraryItem.pathParamName}',
            name: Routes.libraryItem.name,
            builder: (context, _) {
              pageContext = context;
              return const Scaffold(body: Text('ITEM'));
            },
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            coverImageProvider.overrideWith2((_) => _Covers()),
            itemProgressProvider.overrideWith((ref, id) => Stream.value(null)),
          ],
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pump();

      await tester.runAsync(() async {
        await tester.tap(find.text('The Hobbit'));
        // decoding happens off the fake clock
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      await tester.pumpAndSettle();

      expect(find.text('ITEM'), findsOneWidget);
      final key = await tester.runAsync(
        () => itemCoverImage(
          pageContext,
          _png,
        ).obtainKey(createLocalImageConfiguration(pageContext)),
      );
      expect(PaintingBinding.instance.imageCache.containsKey(key!), isTrue);
    });
  }
}
