import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/people_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late SnapshotStore store;
  late MemoryBackend backend;

  const ada = AuthorId('Ada Writer');

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
    backend = MemoryBackend(librarySeed());
  });

  Future<MediaBackend> source() async => backend;

  test("shows an author's books", () async {
    final detail = await PeopleRepository(store, source).watchAuthor(ada).first;

    expect(detail.author.name, 'Ada Writer');
    expect(detail.books, isNotEmpty);
  });

  test('offline, shows the author fetched before', () async {
    await PeopleRepository(store, source).refreshAuthor(ada);
    backend.offline = true;

    final detail = await PeopleRepository(store, source).watchAuthor(ada).first;

    expect(detail.author.name, 'Ada Writer');
  });

  test('offline with nothing cached, says why', () {
    backend.offline = true;

    expect(
      PeopleRepository(store, source).watchAuthor(ada),
      emitsError(isA<NetworkException>()),
    );
  });

  test('a series the server does not have is an error', () {
    expect(
      PeopleRepository(store, source).watchSeries(const SeriesId('nope')),
      emitsError(isA<NotFoundException>()),
    );
  });
}
