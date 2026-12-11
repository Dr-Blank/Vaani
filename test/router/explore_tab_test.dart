import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/providers/search_controller.dart';
import 'package:vaani/features/explore/view/explore_page.dart';
import 'package:vaani/features/explore/view/search_result_page.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/features/player/providers/currently_playing_provider.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/router/router.dart';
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
  @override
  Stream<LibraryFilterValues?> build() =>
      Stream.value(const LibraryFilterValues(genres: ['Fantasy']));
}

class _Recents extends RecentSearches {
  @override
  Stream<List<String>> build() => Stream.value(const []);

  @override
  Future<void> add(String query) async {}
}

class _Search extends SearchRepository {
  _Search() : super(() => throw UnimplementedError());
  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) async => const SearchResults();
}

void main() {
  late GoRouter router;
  late ProviderContainer container;
  SearchController search() => container.read(globalSearchControllerProvider);

  Future<void> boot(WidgetTester tester) async {
    router = const MyAppRouter(initialLocation: '/explore').config;
    container = ProviderContainer(
      overrides: [
        appSettingsProvider.overrideWith(_Settings.new),
        activeLibraryProvider.overrideWith(_Chosen.new),
        librariesProvider.overrideWith(_Libraries.new),
        currentLibraryProvider.overrideWith((ref) async => _library),
        activeFilterValuesProvider.overrideWith(_Values.new),
        recentSearchesProvider.overrideWith(_Recents.new),
        searchRepositoryProvider.overrideWith((ref) async => _Search()),
        currentlyPlayingBookProvider.overrideWithValue(null),
        isPlayerActiveProvider.overrideWithValue(false),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
    search().text = 'hobbit';
  }

  Future<void> tapExplore(WidgetTester tester) async {
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Explore'),
      ),
    );
    await tester.pumpAndSettle();
  }

  bool fieldFocused(WidgetTester tester) => tester
      .widgetList<EditableText>(find.byType(EditableText))
      .any((field) => field.focusNode.hasFocus);

  void expectFocusedWithTextSelected(WidgetTester tester) {
    expect(search().isOpen, isTrue);
    expect(fieldFocused(tester), isTrue);
    expect(
      search().selection,
      const TextSelection(baseOffset: 0, extentOffset: 6),
    );
  }

  testWidgets('tapping Explore on Explore focuses search with its text '
      'selected', (tester) async {
    await boot(tester);
    expect(search().isOpen, isFalse);

    await tapExplore(tester);

    expectFocusedWithTextSelected(tester);
  });

  testWidgets('tapping Explore again closes search and unfocuses it', (
    tester,
  ) async {
    await boot(tester);
    await tapExplore(tester);

    await tapExplore(tester);

    expect(search().isOpen, isFalse);
    expect(fieldFocused(tester), isFalse);
    expect(find.byType(ExplorePage), findsOneWidget);
    expect(search().text, 'hobbit');
  });

  testWidgets('tapping Explore deep in its pages goes back to Explore and '
      'focuses search', (tester) async {
    await boot(tester);
    router.pushNamed(Routes.search.name, queryParameters: {'q': 'a'});
    await tester.pumpAndSettle();
    router.pushNamed(Routes.search.name, queryParameters: {'q': 'b'});
    await tester.pumpAndSettle();
    expect(find.byType(SearchResultPage), findsOneWidget);

    await tapExplore(tester);

    expect(find.byType(SearchResultPage), findsNothing);
    expect(find.byType(ExplorePage), findsOneWidget);
    expectFocusedWithTextSelected(tester);
  });
}
