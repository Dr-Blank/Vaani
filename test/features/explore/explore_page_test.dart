import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/view/explore_page.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

const _lib = LibraryId('lib');
const _library = Library(id: _lib, name: 'Books', mediaKind: MediaKind.book);

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

class _Chosen extends ActiveLibrary {
  @override
  LibraryId? build() => _lib;
}

class _Libraries extends Libraries {
  @override
  Stream<List<Library>> build() => Stream.value(const [_library]);
}

class _Values extends ActiveFilterValues {
  _Values(this._values);
  final LibraryFilterValues _values;
  @override
  Stream<LibraryFilterValues?> build() => Stream.value(_values);
}

class _Recents extends RecentSearches {
  @override
  Stream<List<String>> build() => Stream.value(const []);
}

const _many = [
  'Biography', 'Fantasy', 'History', 'Horror', 'Mystery', 'Romance', //
  'Science Fiction', 'Self-Help', 'Thriller', 'Young Adult', 'Poetry',
];

void main() {
  Future<void> pump(
    WidgetTester tester,
    LibraryFilterValues values, {
    double textScale = 1,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          activeLibraryProvider.overrideWith(_Chosen.new),
          librariesProvider.overrideWith(_Libraries.new),
          currentLibraryProvider.overrideWith((ref) async => _library),
          activeFilterValuesProvider.overrideWith(() => _Values(values)),
          recentSearchesProvider.overrideWith(_Recents.new),
        ],
        child: MaterialApp(
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(textScale)),
              child: const ExplorePage(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  List<String> genreOrder(WidgetTester tester) => [
    for (final tile in tester.widgetList<GenreTile>(find.byType(GenreTile)))
      tile.label,
  ];

  testWidgets('every genre on show: no "See all"', (tester) async {
    await pump(
      tester,
      const LibraryFilterValues(genres: ['Fantasy', 'Horror', 'Mystery']),
    );

    expect(find.byType(GenreTile), findsNWidgets(3));
    expect(find.text('See all'), findsNothing);
    expect(find.text('All genres'), findsNothing);
  });

  testWidgets('more genres than fit: "See all" and an "All genres" tile', (
    tester,
  ) async {
    await pump(tester, const LibraryFilterValues(genres: _many));

    expect(find.text('See all'), findsOneWidget);
    expect(find.text('All genres'), findsOneWidget);
  });

  testWidgets('genres come shuffled, steady across rebuilds', (tester) async {
    await pump(tester, const LibraryFilterValues(genres: _many));
    final first = genreOrder(tester);

    await tester.pump();
    tester.element(find.byType(ExplorePage)).markNeedsBuild();
    await tester.pump();

    expect(genreOrder(tester), first);
    expect(_many, containsAll(first.where((g) => g != 'All genres')));
  });

  testWidgets('tags come shuffled, steady across rebuilds', (tester) async {
    List<String> tagOrder() => [
      for (final chip in tester.widgetList<ActionChip>(find.byType(ActionChip)))
        if (chip.label case final Text label)
          label.data ?? label.textSpan!.toPlainText(),
    ];
    final tags = [for (var i = 0; i < 20; i++) 'tag $i'];
    await pump(tester, LibraryFilterValues(tags: tags));
    final first = tagOrder();

    tester.element(find.byType(ExplorePage)).markNeedsBuild();
    await tester.pump();

    expect(tagOrder(), first);
    expect(first, hasLength(exploreTagCount + 1));
    expect(first.last, 'All 20 tags');
    expect(tags, containsAll(first.take(exploreTagCount)));
  });

  testWidgets('genre labels fit their tiles at twice the text size', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(412, 2000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pump(
      tester,
      const LibraryFilterValues(genres: ['Science Fiction', 'Young Adult']),
      textScale: 2,
    );

    for (final label in ['Science Fiction', 'Young Adult']) {
      // squeezed into a short tile, the paragraph is cut, not moved out
      final text = tester.renderObject<RenderBox>(find.text(label));
      final needed = text.getMinIntrinsicHeight(text.size.width);
      expect(needed, lessThanOrEqualTo(text.size.height), reason: label);
    }
  });
}
