import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/item_viewer/view/actions/download_button.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _id = ItemId('a');
const _book = BookDetail(
  book: BookSummary(id: _id, libraryId: LibraryId('l'), title: 'A'),
);

class _Details extends ItemDetails {
  @override
  Stream<ItemDetail> build(ItemId id) => Stream.value(_book);
}

class _Repository implements DownloadRepository {
  final removed = <ItemId>[];

  @override
  Future<void> remove(ItemId item, {EpisodeId? episode}) async =>
      removed.add(item);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Repository repository;

  setUp(() => repository = _Repository());

  Future<void> pump(WidgetTester tester, Stream<Download?> download) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            itemDetailsProvider.overrideWith2((_) => _Details()),
            itemDownloadProvider(_id).overrideWith((ref) => download),
            itemDownloadFractionProvider(_id)
                .overrideWith((ref) => Stream.value(0.5)),
            downloadRepositoryProvider.overrideWith((ref) async => repository),
          ],
          child: const MaterialApp(
            home: Scaffold(body: ItemDownloadButton(id: _id)),
          ),
        ),
      );

  testWidgets('offers nothing until it knows whether the item is downloaded', (
    tester,
  ) async {
    await pump(tester, const Stream.empty());
    await tester.pump();

    final button = tester.widget<IconButton>(find.byType(IconButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('tapping a download under way offers to cancel it', (
    tester,
  ) async {
    await pump(
      tester,
      Stream.value(
        Download(
          item: _book,
          state: DownloadState.running,
          filesDone: 1,
          filesTotal: 2,
          addedAt: DateTime(2026),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byTooltip('Cancel download'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Cancel download?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel download'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repository.removed, [_id]);
  });
}
