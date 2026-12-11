import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/view/explore_page.dart';
import 'package:vaani/features/explore/view/search_result_page.dart';
import 'package:vaani/features/explore/view/search_rows.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

import 'support/screenshot.dart';

class _Covers extends CoverImage {
  _Covers(this._covers);
  final Map<String, Uint8List> _covers;
  @override
  Stream<Uint8List> build(ItemId id) =>
      Stream.value(_covers[id.value] ?? Uint8List(0));
}

class _Settings extends AppSettings {
  _Settings(this._layout);
  final model.BrowseLayout _layout;
  @override
  model.AppSettings build() => model.AppSettings(browseLayout: _layout);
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
  final Stream<LibraryFilterValues?> Function() _values;
  @override
  Stream<LibraryFilterValues?> build() => _values();
}

class _Recents extends RecentSearches {
  _Recents(this._recents);
  final List<String> _recents;
  @override
  Stream<List<String>> build() => Stream.value(_recents);
}

class _Search extends SearchRepository {
  _Search(this._answer) : super(() => throw UnimplementedError());
  final Future<SearchResults> Function() _answer;
  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) async {
    final results = await _answer();
    return results.copyWith(books: results.books.take(limit).toList());
  }
}

const _lib = LibraryId('lib');
const _library = Library(id: _lib, name: 'Books', mediaKind: MediaKind.book);

BookSummary _book(
  String id,
  String title,
  String author, {
  String? narrator,
  int hours = 9,
}) => BookSummary(
  id: ItemId(id),
  libraryId: _lib,
  title: title,
  authors: [AuthorRef(name: author)],
  narrators: [?narrator],
  duration: Duration(hours: hours, minutes: 24),
);

final _books = [
  _book('b1', 'The Hobbit', 'J. R. R. Tolkien', narrator: 'Rob Inglis'),
  _book('b2', 'The Name of the Wind', 'Patrick Rothfuss', hours: 27),
  _book('b3', 'The Martian', 'Andy Weir', narrator: 'R. C. Bray', hours: 10),
  _book('b4', 'The Way of Kings', 'Brandon Sanderson', hours: 45),
  _book('b5', 'The Lies of Locke Lamora', 'Scott Lynch', hours: 21),
  _book('b6', 'The Fifth Season', 'N. K. Jemisin', hours: 15),
];

final _results = SearchResults(
  books: _books,
  authors: const [
    Author(
      id: AuthorId('a1'),
      libraryId: _lib,
      name: 'Theodore Sturgeon',
      numBooks: 4,
      image: ImageRef(path: 'photo/a1'),
    ),
    Author(
      id: AuthorId('a2'),
      libraryId: _lib,
      name: 'Thea Harrison',
      numBooks: 1,
    ),
  ],
  series: [
    SeriesDetail(
      series: const Series(
        id: SeriesId('s1'),
        libraryId: _lib,
        name: 'The Stormlight Archive',
        numBooks: 4,
      ),
      books: [_books[3], _books[1], _books[5]],
    ),
  ],
  narrators: const [Narrator(name: 'Rob Inglis', numBooks: 3)],
  tags: const ['The Best of 2024'],
  genres: const ['Theology', 'Thriller'],
);

const _values = LibraryFilterValues(
  genres: [
    'Biography',
    'Fantasy',
    'History',
    'Horror',
    'Mystery',
    'Romance',
    'Science Fiction',
    'Self-Help',
    'Thriller',
    'Young Adult',
    'Poetry',
  ],
  tags: [
    'Award winner',
    'Book club',
    'Cozy',
    'Dark',
    'Funny',
    'Long listen',
    'Short listen',
    'Series starter',
    'Standalone',
    'Classic',
    'Translated',
    'Full cast',
    'Dramatized',
    'Unabridged',
  ],
);

Future<void> main() async {
  Future<List<Override>> overrides(
    WidgetTester tester,
    Future<SearchResults> Function() answer, {
    Stream<LibraryFilterValues?> Function()? values,
    List<String> recents = const ['sanderson', 'cozy mystery', 'the expanse'],
    model.BrowseLayout layout = model.BrowseLayout.list,
  }) async {
    final covers = {
      'b1': await fakeCover(tester, Colors.green, label: 'Hobbit'),
      'b2': await fakeCover(tester, Colors.indigo, label: 'Wind'),
      'b3': await fakeCover(tester, Colors.deepOrange, label: 'Martian'),
      'b4': await fakeCover(tester, Colors.blueGrey, label: 'Kings'),
      'b5': await fakeCover(tester, Colors.brown, label: 'Locke'),
      'b6': await fakeCover(tester, Colors.teal, label: 'Fifth'),
    };
    final face = await fakeCover(tester, Colors.amber, label: 'TS');
    return [
      appSettingsProvider.overrideWith(() => _Settings(layout)),
      activeLibraryProvider.overrideWith(_Chosen.new),
      librariesProvider.overrideWith(_Libraries.new),
      currentLibraryProvider.overrideWith((ref) async => _library),
      activeFilterValuesProvider.overrideWith(
        () => _Values(values ?? () => Stream.value(_values)),
      ),
      recentSearchesProvider.overrideWith(() => _Recents(recents)),
      searchRepositoryProvider.overrideWith((ref) async => _Search(answer)),
      coverImageProvider.overrideWith2((_) => _Covers(covers)),
      photoProvider.overrideWith((ref, _) async => face),
    ];
  }

  Future<void> openSearch(WidgetTester tester, [String? query]) async {
    await tester.tap(find.byType(SearchBar));
    await tester.pump();
    if (query != null) {
      await tester.enterText(find.byType(TextField).last, query);
    }
    await tester.pump(const Duration(milliseconds: 600));
  }

  Widget scaled(Widget child) => Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: const TextScaler.linear(2)),
      child: child,
    ),
  );

  testWidgets('explore-idle', (tester) async {
    await screenshot(
      tester,
      'explore-idle',
      const ExplorePage(),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('explore-idle-dark', (tester) async {
    await screenshot(
      tester,
      'explore-idle-dark',
      const ExplorePage(),
      brightness: Brightness.dark,
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('explore-idle-wide', (tester) async {
    await screenshot(
      tester,
      'explore-idle-wide',
      const ExplorePage(),
      size: const Size(900, 700),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('explore-idle-text2x', (tester) async {
    await screenshot(
      tester,
      'explore-idle-text2x',
      scaled(const ExplorePage()),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('explore-loading', (tester) async {
    await screenshot(
      tester,
      'explore-loading',
      const ExplorePage(),
      overrides: await overrides(
        tester,
        () async => _results,
        values: () => const Stream.empty(),
        recents: const [],
      ),
    );
  });

  testWidgets('explore-nothing-to-browse', (tester) async {
    await screenshot(
      tester,
      'explore-nothing-to-browse',
      const ExplorePage(),
      overrides: await overrides(
        tester,
        () async => _results,
        values: () => Stream.value(const LibraryFilterValues()),
        recents: const [],
      ),
    );
  });

  testWidgets('explore-recents', (tester) async {
    await screenshot(
      tester,
      'explore-recents',
      const ExplorePage(),
      overrides: await overrides(tester, () async => _results),
      act: () => openSearch(tester),
    );
  });

  testWidgets('explore-suggestions', (tester) async {
    await screenshot(
      tester,
      'explore-suggestions',
      const ExplorePage(),
      overrides: await overrides(tester, () async => _results),
      act: () => openSearch(tester, 'the'),
    );
  });

  testWidgets('explore-suggestions-books', (tester) async {
    await screenshot(
      tester,
      'explore-suggestions-books',
      const ExplorePage(),
      overrides: await overrides(tester, () async => _results),
      act: () async {
        await openSearch(tester, 'the');
        await tester.tap(find.widgetWithText(ChoiceChip, 'Books'));
        await tester.pump();
      },
    );
  });

  testWidgets('explore-suggestions-offline', (tester) async {
    await screenshot(
      tester,
      'explore-suggestions-offline',
      const ExplorePage(),
      overrides: await overrides(
        tester,
        () => Future.error(const NetworkException('offline')),
      ),
      act: () => openSearch(tester, 'fan'),
    );
  });

  testWidgets('search-results', (tester) async {
    await screenshot(
      tester,
      'search-results',
      const SearchResultPage(query: 'the'),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('search-results-books', (tester) async {
    await screenshot(
      tester,
      'search-results-books',
      const SearchResultPage(query: 'the', tab: SearchKind.books),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('search-results-books-grid', (tester) async {
    await screenshot(
      tester,
      'search-results-books-grid',
      const SearchResultPage(query: 'the', tab: SearchKind.books),
      overrides: await overrides(
        tester,
        () async => _results,
        layout: model.BrowseLayout.grid,
      ),
    );
  });

  testWidgets('search-results-wide', (tester) async {
    await screenshot(
      tester,
      'search-results-wide',
      const SearchResultPage(query: 'the'),
      size: const Size(900, 700),
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('search-results-dark', (tester) async {
    await screenshot(
      tester,
      'search-results-dark',
      const SearchResultPage(query: 'the'),
      brightness: Brightness.dark,
      overrides: await overrides(tester, () async => _results),
    );
  });

  testWidgets('search-results-none', (tester) async {
    await screenshot(
      tester,
      'search-results-none',
      const SearchResultPage(query: 'zzz'),
      overrides: await overrides(tester, () async => const SearchResults()),
    );
  });

  testWidgets('search-results-offline', (tester) async {
    await screenshot(
      tester,
      'search-results-offline',
      const SearchResultPage(query: 'the'),
      overrides: await overrides(
        tester,
        () => Future.error(const NetworkException('offline')),
      ),
    );
  });
}
