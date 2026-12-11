import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/providers/search_suggestions_provider.dart';
import 'package:vaani/features/explore/view/search_suggestions_view.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _Suggestions extends SearchSuggestions {
  _Suggestions(this._state);
  final Suggestions _state;
  @override
  Suggestions build() => _state;
}

class _Recents extends RecentSearches {
  @override
  Stream<List<String>> build() => Stream.value(const []);
}

class _Values extends ActiveFilterValues {
  @override
  Stream<LibraryFilterValues?> build() => Stream.value(null);
}

void main() {
  /// Returns how many results were opened so far.
  Future<int Function()> pump(
    WidgetTester tester,
    SearchResults results,
  ) async {
    var opened = 0;
    final controller = SearchController()..text = 'the';
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          searchSuggestionsProvider.overrideWith(
            () => _Suggestions(Suggestions(query: 'the', results: results)),
          ),
          recentSearchesProvider.overrideWith(_Recents.new),
          activeFilterValuesProvider.overrideWith(_Values.new),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: SearchSuggestionsView(
              controller: controller,
              submit: (_) {},
              open: (_) => opened++,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return () => opened;
  }

  testWidgets('more tags and genres than chips: the header leads to them', (
    tester,
  ) async {
    final opened = await pump(
      tester,
      SearchResults(
        tags: [for (var i = 0; i < 6; i++) 'the tag $i'],
        genres: [for (var i = 0; i < 6; i++) 'the genre $i'],
      ),
    );

    expect(find.byType(ActionChip), findsNWidgets(namesShown));
    await tester.tap(find.text('Tags and genres'));
    expect(opened(), 1);
  });

  testWidgets('every tag and genre on show: the header is plain', (
    tester,
  ) async {
    await pump(
      tester,
      const SearchResults(tags: ['the tag'], genres: ['the genre']),
    );

    expect(find.byType(ActionChip), findsNWidgets(2));
    expect(find.text('See all'), findsNothing);
  });
}
