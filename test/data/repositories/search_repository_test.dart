import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/repositories/search_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../seed.dart';

void main() {
  late MemoryBackend backend;
  var opened = 0;

  setUp(() {
    backend = MemoryBackend(librarySeed());
    opened = 0;
  });

  Future<MediaBackend> source() async {
    opened++;
    return backend;
  }

  test('finds books by title', () async {
    final results = await SearchRepository(source).search(books, 'alp');

    expect(results.books.map((b) => b.title), ['Alpha']);
  });

  test('a blank query matches nothing and asks no server', () async {
    final results = await SearchRepository(source).search(books, '  ');

    expect(results, const SearchResults());
    expect(opened, 0);
  });

  test('offline, says why', () {
    backend.offline = true;

    expect(
      SearchRepository(source).search(books, 'alp'),
      throwsA(isA<NetworkException>()),
    );
  });
}
