import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani/features/explore/providers/search_suggestions_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/seed.dart';

class _Chosen extends ActiveLibrary {
  @override
  LibraryId? build() => books;
}

/// Answers each query when the test completes its completer.
class _Search extends SearchRepository {
  _Search() : super(() => throw UnimplementedError());

  final asked = <String>[];
  final answers = <String, Completer<SearchResults>>{};

  @override
  Future<SearchResults> search(
    LibraryId library,
    String query, {
    int limit = 12,
  }) {
    asked.add(query);
    return (answers[query] = Completer()).future;
  }
}

SearchResults _titled(String title) => SearchResults(
  books: [BookSummary(id: ItemId(title), libraryId: books, title: title)],
);

void main() {
  late _Search search;

  ProviderContainer container() {
    final c = ProviderContainer.test(
      overrides: [
        activeLibraryProvider.overrideWith(_Chosen.new),
        searchRepositoryProvider.overrideWith((ref) async => search),
      ],
    );
    c.listen(searchSuggestionsProvider, (_, _) {});
    return c;
  }

  setUp(() => search = _Search());

  Suggestions read(ProviderContainer c) => c.read(searchSuggestionsProvider);
  SearchSuggestions notifier(ProviderContainer c) =>
      c.read(searchSuggestionsProvider.notifier);

  test('asks once typing pauses, not per keystroke', () {
    fakeAsync((async) {
      final c = container();
      notifier(c)
        ..type('d')
        ..type('du')
        ..type('dun');
      async.elapse(suggestionDebounce - const Duration(milliseconds: 1));
      expect(search.asked, isEmpty);

      async.elapse(const Duration(milliseconds: 1));
      async.flushMicrotasks();

      expect(search.asked, ['dun']);
      expect(read(c).loading, isTrue);
    });
  });

  test('keeps the last results on screen while the next query loads', () {
    fakeAsync((async) {
      final c = container();
      notifier(c).type('dune');
      async.elapse(suggestionDebounce);
      search.answers['dune']!.complete(_titled('Dune'));
      async.flushMicrotasks();

      notifier(c).type('dune m');

      expect(read(c).loading, isTrue);
      expect(read(c).results?.books.single.title, 'Dune');
    });
  });

  test('a late answer to an older query is dropped', () {
    fakeAsync((async) {
      final c = container();
      notifier(c).type('du');
      async.elapse(suggestionDebounce);
      notifier(c).type('dune');
      async.elapse(suggestionDebounce);

      search.answers['dune']!.complete(_titled('Dune'));
      async.flushMicrotasks();
      search.answers['du']!.complete(_titled('Duo'));
      async.flushMicrotasks();

      expect(read(c).query, 'dune');
      expect(read(c).results?.books.single.title, 'Dune');
    });
  });

  test('clearing the text asks nothing and shows nothing', () {
    fakeAsync((async) {
      final c = container();
      notifier(c)
        ..type('dune')
        ..type('  ');
      async.elapse(suggestionDebounce * 2);

      expect(search.asked, isEmpty);
      expect(read(c).query, isEmpty);
      expect(read(c).loading, isFalse);
    });
  });

  test('a search failing with an Error ends loading, not spins forever', () {
    fakeAsync((async) {
      final c = container();
      notifier(c).type('dune');
      async.elapse(suggestionDebounce);
      search.answers['dune']!.completeError(StateError('broken'));
      async.flushMicrotasks();

      expect(read(c).loading, isFalse);
      expect(read(c).error, isA<StateError>());
    });
  });

  test('a failed search is an error, and retry asks again', () {
    fakeAsync((async) {
      final c = container();
      notifier(c).type('dune');
      async.elapse(suggestionDebounce);
      search.answers['dune']!.completeError(const NetworkException('offline'));
      async.flushMicrotasks();

      expect(read(c).error, isA<NetworkException>());
      expect(read(c).loading, isFalse);

      notifier(c).retry();
      async.flushMicrotasks();

      expect(search.asked, ['dune', 'dune']);
      expect(read(c).loading, isTrue);
    });
  });
}
