import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/recent_searches_repository.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late RecentSearchesRepository repo;

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    repo = RecentSearchesRepository(SnapshotStore(db, await addAccount(db)));
  });

  Future<List<String>> recent() => repo.watch(books).first;

  test('newest first', () async {
    await repo.add(books, 'dune');
    await repo.add(books, 'hobbit');

    expect(await recent(), ['hobbit', 'dune']);
  });

  test('searching again moves the query to the front, once', () async {
    await repo.add(books, 'dune');
    await repo.add(books, 'hobbit');
    await repo.add(books, '  Dune ');

    expect(await recent(), ['Dune', 'hobbit']);
  });

  test('two searches at once are both kept', () async {
    await Future.wait([repo.add(books, 'dune'), repo.add(books, 'hobbit')]);

    expect(await recent(), unorderedEquals(['dune', 'hobbit']));
  });

  test('a blank query is not kept', () async {
    await repo.add(books, '   ');

    expect(await recent(), isEmpty);
  });

  test('keeps only the newest ten', () async {
    for (var i = 0; i < 12; i++) {
      await repo.add(books, 'q$i');
    }

    expect(await recent(), [for (var i = 11; i >= 2; i--) 'q$i']);
  });

  test('each library has its own', () async {
    await repo.add(books, 'dune');

    expect(await repo.watch(pods).first, isEmpty);
  });

  test('remove forgets one query', () async {
    await repo.add(books, 'dune');
    await repo.add(books, 'hobbit');
    await repo.remove(books, 'dune');

    expect(await recent(), ['hobbit']);
  });

  test('clear can be undone', () async {
    await repo.add(books, 'dune');
    await repo.add(books, 'hobbit');

    final cleared = await repo.clear(books);
    expect(await recent(), isEmpty);

    await repo.restore(books, cleared);
    expect(await recent(), ['hobbit', 'dune']);
  });

  test('undo keeps a search made after the clear, first', () async {
    await repo.add(books, 'dune');
    await repo.add(books, 'hobbit');
    final cleared = await repo.clear(books);

    await repo.add(books, 'Dune');
    await repo.restore(books, cleared);

    expect(await recent(), ['Dune', 'hobbit']);
  });
}
