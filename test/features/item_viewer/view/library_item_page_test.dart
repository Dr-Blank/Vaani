import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/view/library_item_metadata.dart';
import 'package:vaani/features/item_viewer/view/library_item_page.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/shared/extensions/byte_size_format.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../support/real_fonts.dart';
import '../item_viewer_fixtures.dart';

Future<void> _pump(
  WidgetTester tester,
  ItemViewerHarness harness, {
  BookSummary? cached,
}) async {
  tester.view.physicalSize = const Size(430, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: harness.overrides,
      child: MaterialApp(
        home: LibraryItemPage(
          itemId: itemId.value,
          extra: LibraryItemExtras(book: cached),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

Progress _progress({bool finished = false}) => Progress(
  itemId: itemId,
  position: const Duration(hours: 1),
  duration: const Duration(hours: 10, minutes: 30),
  fraction: 0.1,
  isFinished: finished,
  lastUpdate: DateTime.utc(2026),
);

final _playButton = find.byType(FilledButton);

/// How far a metadata quip may shrink to fit its column on the narrowest
/// phone before it is too small to read comfortably.
const _minQuipScale = 0.8;

bool _enabled(WidgetTester tester) =>
    tester.widget<FilledButton>(_playButton).onPressed != null;

void main() {
  // Real glyph widths, so the quip length check below means something.
  setUpAll(loadRoboto);

  testWidgets('the metadata row shows length, published and codec with size', (
    tester,
  ) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness);
    harness.deliver(fullDetail(shortTexts));
    await _settle(tester);

    expect(find.text('Unabridged'), findsOneWidget);
    expect(
      find.text(const Duration(hours: 10, minutes: 30).smartBinaryFormat),
      findsOneWidget,
    );
    expect(find.text('1965'), findsOneWidget);
    expect(find.text('AAC'), findsOneWidget);
    expect(find.text((512 * 1024 * 1024).readableFileSize), findsOneWidget);
    expect(find.text(shortTexts.description), findsOneWidget);
  });

  // Every quip of the metadata row at least once, on the narrowest phone.
  final rounds = [
    Quips.unknownLength,
    Quips.unknownSize,
    Quips.unknownFormat,
    Quips.unknownPublished,
  ].map((l) => l.length).reduce(max);
  for (var i = 0; i < rounds; i++) {
    String at(List<String> quips) => quips[i % quips.length];
    final quips = (
      length: at(Quips.unknownLength),
      size: at(Quips.unknownSize),
      format: at(Quips.unknownFormat),
      published: at(Quips.unknownPublished),
    );
    testWidgets('a book the server knows little about shows $quips on a '
        'small phone, whole, at the height of known values', (tester) async {
      Future<double> rowHeight(BookDetail detail) async {
        await tester.pumpWidget(
          ProviderScope(
            // a fresh scope, so the new detail is the one shown
            key: UniqueKey(),
            overrides: ItemViewerHarness(detail: detail).overrides,
            child: MaterialApp(
              home: Scaffold(
                body: LibraryItemMetadata(id: itemId, quips: quips),
              ),
            ),
          ),
        );
        await _settle(tester);
        expect(tester.takeException(), isNull);
        return tester.getSize(find.byType(LibraryItemMetadata)).height;
      }

      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final detail = fullDetail(shortTexts);

      final known = await rowHeight(detail);
      final unknown = await rowHeight(
        detail.copyWith(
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
      );

      final tooLong = <String>[];
      for (final quip in [
        quips.length,
        quips.size,
        quips.format,
        quips.published,
      ]) {
        expect(find.text(quip), findsOneWidget);
        final text = tester.renderObject<RenderBox>(find.text(quip)).size;
        final box = tester
            .renderObject<RenderBox>(
              find.ancestor(
                of: find.text(quip),
                matching: find.byType(FittedBox),
              ),
            )
            .size;
        final scale = box.width / text.width;
        if (scale < _minQuipScale) {
          tooLong.add(
            '"$quip" shrinks to ${(scale * 100).round()}% '
            '(${text.width.round()} px into ${box.width.round()} px)',
          );
        }
      }
      expect(tooLong, isEmpty, reason: 'pick shorter quips');
      expect(unknown, known);
    });
  }

  testWidgets('an abridged book shows so, with its full published date', (
    tester,
  ) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness);
    harness.deliver(
      fullDetail(shortTexts)
          .copyWith(abridged: true, publishedDate: DateTime.utc(2021, 3, 2)),
    );
    await _settle(tester);

    expect(find.text('Abridged'), findsOneWidget);
    expect(find.text('2021-03-02'), findsOneWidget);
  });

  testWidgets('a failed load with nothing cached says why, and Try again '
      'loads the item', (tester) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness);
    harness.fail(const NetworkException('offline'));
    await _settle(tester);

    expect(find.byType(LoadError), findsOneWidget);
    expect(find.text("Can't reach your server"), findsOneWidget);
    expect(find.text('Accounts'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();
    harness.deliver(fullDetail(shortTexts));
    await _settle(tester);

    expect(find.byType(LoadError), findsNothing);
    expect(find.text(shortTexts.title), findsOneWidget);
  });

  testWidgets('the play button is disabled until the item arrives', (
    tester,
  ) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness, cached: cachedBook(shortTexts));
    expect(find.text('Play'), findsOneWidget);
    expect(_enabled(tester), isFalse);

    harness.deliver(fullDetail(shortTexts));
    await _settle(tester);

    expect(find.text('Play'), findsOneWidget);
    expect(_enabled(tester), isTrue);
  });

  testWidgets('with progress on the device, the button says Continue and '
      'the bar shows the time left before the item arrives', (tester) async {
    final harness = ItemViewerHarness(progress: _progress());
    await _pump(tester, harness, cached: cachedBook(shortTexts));
    await tester.pump();

    expect(find.text('Continue'), findsOneWidget);
    expect(
      find.text(
        '${const Duration(hours: 9, minutes: 30).smartBinaryFormat} left',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a podcast shows, with play disabled: the player plays books '
      'only', (tester) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness);
    harness.deliver(
      const PodcastDetail(
        podcast: PodcastSummary(
          id: itemId,
          libraryId: LibraryId('pods'),
          title: 'Quiet Cast',
        ),
      ),
    );
    await _settle(tester);

    expect(tester.takeException(), isNull);
    expect(find.text('Quiet Cast'), findsOneWidget);
    expect(_enabled(tester), isFalse);
  });

  testWidgets('a finished book offers to listen again', (tester) async {
    final harness = ItemViewerHarness(progress: _progress(finished: true));
    await _pump(tester, harness);
    await tester.pump();

    expect(find.text('Listen again'), findsOneWidget);
    expect(find.byIcon(Icons.replay_rounded), findsOneWidget);
  });
}
