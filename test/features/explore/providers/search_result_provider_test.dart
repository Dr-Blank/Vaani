import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani/features/explore/providers/search_result_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/seed.dart';

class _Chosen extends ActiveLibrary {
  _Chosen(this._library);
  final LibraryId? _library;

  @override
  LibraryId? build() => _library;
}

void main() {
  late MemoryBackend backend;

  setUp(() => backend = MemoryBackend(librarySeed()));

  ProviderContainer containerWith(LibraryId? library) => ProviderContainer.test(
    overrides: [
      activeLibraryProvider.overrideWith(() => _Chosen(library)),
      searchRepositoryProvider.overrideWith(
        (ref) async => SearchRepository(() async => backend),
      ),
    ],
  );

  test('searches the active library', () async {
    final container = containerWith(books);

    final results = await container.read(searchResultProvider('alp').future);

    expect(results.books.map((b) => b.title), ['Alpha']);
  });

  test('with no library chosen, finds nothing instead of crashing', () async {
    final container = containerWith(null);

    final results = await container.read(searchResultProvider('alp').future);

    expect(results, const SearchResults());
  });

  test('a failed search is an error, not endless loading', () async {
    backend.offline = true;
    final container = containerWith(books);
    container.listen(searchResultProvider('alp'), (_, _) {});

    await expectLater(
      container.read(searchResultProvider('alp').future),
      throwsA(isA<NetworkException>()),
    );
    expect(container.read(searchResultProvider('alp')).isLoading, isFalse);
  });
}
