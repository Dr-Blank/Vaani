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
import 'package:vaani/shared/widgets/item_actions_menu.dart';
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

  group('a book the server knows little about', () {
    final detail = fullDetail(shortTexts);
    final unknownDetail = detail.copyWith(
      book: detail.book.copyWith(duration: null),
      publishedYear: null,
      tracks: const [
        TrackInfo(
          index: 1,
          startOffset: Duration.zero,
          duration: Duration(hours: 1),
        ),
      ],
    );

    /// Pumps the row for [detail] and returns its height.
    Future<double> pumpRow(
      WidgetTester tester,
      BookDetail detail, {
      double width = 320,
      Random? random,
      MetadataQuips? quips,
    }) async {
      tester.view.physicalSize = Size(width, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final row = quips == null
          ? LibraryItemMetadata(id: itemId, random: random)
          : LibraryItemMetadata(id: itemId, random: random, quips: quips);
      await tester.pumpWidget(
        ProviderScope(
          // a fresh scope, so the new detail is the one shown
          key: UniqueKey(),
          overrides: ItemViewerHarness(detail: detail).overrides,
          child: MaterialApp(home: Scaffold(body: row)),
        ),
      );
      await _settle(tester);
      expect(tester.takeException(), isNull);
      return tester.getSize(find.byType(LibraryItemMetadata)).height;
    }

    /// Each quip shown: its text, how far it shrinks to fit, and its style.
    List<({String quip, double scale, bool italic})> shownQuips(
      WidgetTester tester,
      Iterable<String> quips,
    ) => [
      for (final quip in quips.toSet())
        if (find.text(quip).evaluate().isNotEmpty)
          (
            quip: quip,
            scale:
                tester
                    .renderObject<RenderBox>(
                      find.ancestor(
                        of: find.text(quip),
                        matching: find.byType(FittedBox),
                      ),
                    )
                    .size
                    .width /
                tester.renderObject<RenderBox>(find.text(quip)).size.width,
            italic:
                tester.widget<Text>(find.text(quip)).style?.fontStyle ==
                FontStyle.italic,
          ),
    ];

    final allQuips = [
      ...Quips.unknownLength,
      ...Quips.unknownSize,
      ...Quips.unknownFormat,
      ...Quips.unknownPublished,
    ];

    testWidgets('shows quips on a small phone in italic, whole, at the height '
        'of known values, whichever are picked', (tester) async {
      final known = await pumpRow(tester, detail);
      for (var seed = 0; seed < 30; seed++) {
        final unknown = await pumpRow(
          tester,
          unknownDetail,
          random: Random(seed),
        );
        final shown = shownQuips(tester, allQuips);
        expect(shown, hasLength(4), reason: 'seed $seed');
        for (final (:quip, :scale, :italic) in shown) {
          expect(scale, greaterThanOrEqualTo(1), reason: '"$quip" shrinks');
          expect(italic, isTrue, reason: '"$quip" is not italic');
        }
        expect(unknown, known, reason: 'seed $seed');
      }
    });

    testWidgets('shows a long quip whole where it fits', (tester) async {
      const long = 'time is just a concept';
      await pumpRow(
        tester,
        unknownDetail,
        width: 800,
        quips: (
          length: [long],
          size: Quips.unknownSize,
          format: Quips.unknownFormat,
          published: Quips.unknownPublished,
        ),
      );
      expect(shownQuips(tester, [long]).single.scale, greaterThanOrEqualTo(1));
    });

    testWidgets('known values are not in italic', (tester) async {
      await pumpRow(tester, detail);
      for (final text in ['1965', 'AAC']) {
        expect(
          tester.widget<Text>(find.text(text)).style?.fontStyle,
          isNot(FontStyle.italic),
        );
      }
    });
  });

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

  testWidgets('More opens the item menu', (tester) async {
    final harness = ItemViewerHarness();
    await _pump(tester, harness);
    harness.deliver(fullDetail(shortTexts));
    await _settle(tester);

    await tester.tap(find.byTooltip('More options'));
    await _settle(tester);

    expect(find.byType(ItemActionsSheet), findsOneWidget);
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
