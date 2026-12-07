import 'dart:convert';

import 'package:backend_memory/backend_memory.dart';
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'seed.dart';

const _client = PlaybackClient(
  clientName: 'test',
  clientVersion: '1',
  deviceId: 'd1',
);

void main() {
  var now = t0;
  MemoryBackend backend0({
    MemorySeed? from,
    Set<OptionalApi>? optionalApis,
    Set<Capability>? capabilities,
  }) => MemoryBackend(
    from ?? seed(),
    optionalApis: optionalApis,
    capabilities: capabilities,
    clock: () => now,
  );

  setUp(() => now = t0);

  ItemQuery query({
    ItemFilter? filter,
    SortField sort = SortField.title,
    bool descending = false,
    int page = 0,
    int limit = 50,
    bool collapse = false,
  }) => ItemQuery(
    libraryId: books,
    filter: filter,
    sort: ItemSort(field: sort, descending: descending),
    page: page,
    limit: limit,
    collapseSeries: collapse,
  );

  Future<List<String>> titles(MemoryBackend b, ItemQuery q) async => [
    for (final item in (await b.libraries.browse(q)).items) item.title,
  ];

  group('seed', () {
    test('round-trips through JSON', () {
      final original = goldenSeed();
      final decoded = MemorySeed.fromJson(
        jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, original);
    });

    test('serves every golden item as backend_abs mapped it', () async {
      final golden = goldenSeed();
      final backend = MemoryBackend(golden);

      for (final item in golden.items) {
        final got = await backend.items.get(item.summary.id);
        expect(got, item, reason: item.summary.title);
      }
    });

    test('serves golden libraries, progress and bookmarks', () async {
      final golden = goldenSeed();
      final backend = MemoryBackend(golden);

      expect(
        (await backend.libraries.list()).map((l) => l.id).toSet(),
        golden.libraries.map((l) => l.id).toSet(),
      );
      expect(await backend.progress.all(), unorderedEquals(golden.progress));
      expect(await backend.bookmarks!.all(), golden.bookmarks);
    });
  });

  group('libraries', () {
    test('lists only libraries the user may open, in display order', () async {
      final libraries = await backend0().libraries.list();
      expect(libraries.map((l) => l.id), [books, pods]);
    });

    test('a library the user may not open is not found', () async {
      final backend = backend0();
      await expectLater(
        backend.libraries.get(hidden),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        backend.items.get(secret),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('filter values come from the items', () async {
      final values = await backend0().libraries.filterValues(books);
      expect(values.authors, ['Ada Writer', 'Bo Smith']);
      expect(values.series, ['The Saga']);
      expect(values.narrators, ['Nora Reader']);
      expect(values.languages, ['English', 'German']);
      expect(values.publishers, ['Small Press']);
    });
  });

  group('browse', () {
    test('sorts by title, either way', () async {
      final b = backend0();
      expect(await titles(b, query()), ['Alpha', 'Beta', 'Gamma']);
      expect(await titles(b, query(descending: true)), [
        'Gamma',
        'Beta',
        'Alpha',
      ]);
    });

    test('sorts by added date and duration', () async {
      final b = backend0();
      expect(
        await titles(b, query(sort: SortField.addedAt, descending: true)),
        ['Gamma', 'Beta', 'Alpha'],
      );
      expect(await titles(b, query(sort: SortField.duration)), [
        'Gamma',
        'Alpha',
        'Beta',
      ]);
    });

    test('filters by author, series, narrator, genre, tag, language, '
        'publisher', () async {
      final b = backend0();
      Future<List<String>> by(ItemFilter f) => titles(b, query(filter: f));

      expect(await by(const ItemFilter.author(ada)), ['Alpha', 'Beta']);
      expect(await by(const ItemFilter.author(AuthorRef(name: 'bo smith'))), [
        'Gamma',
      ]);
      expect(await by(const ItemFilter.series(SeriesRef(id: saga, name: ''))), [
        'Alpha',
        'Beta',
      ]);
      expect(await by(const ItemFilter.narrator('Nora Reader')), [
        'Alpha',
        'Gamma',
      ]);
      expect(await by(const ItemFilter.genre('fantasy')), ['Alpha']);
      expect(await by(const ItemFilter.tag('award')), ['Beta']);
      expect(await by(const ItemFilter.language('German')), ['Gamma']);
      expect(await by(const ItemFilter.publisher('Small Press')), ['Gamma']);
      expect(await by(const ItemFilter.issues()), isEmpty);
    });

    test('filters by progress state', () async {
      final b = backend0(
        from: seed(
          progress: [
            progressAt(alpha, const Duration(minutes: 10), t0),
            progressAt(
              beta,
              const Duration(hours: 2),
              t0,
              duration: const Duration(hours: 2),
            ).copyWith(isFinished: true),
          ],
        ),
      );
      Future<List<String>> by(ProgressState s) =>
          titles(b, query(filter: ItemFilter.progress(s)));

      expect(await by(ProgressState.inProgress), ['Alpha']);
      expect(await by(ProgressState.finished), ['Beta']);
      expect(await by(ProgressState.notStarted), ['Gamma']);
      expect(await by(ProgressState.notFinished), ['Alpha', 'Gamma']);
    });

    test('pages with a total', () async {
      final b = backend0();
      final first = await b.libraries.browse(query(limit: 2));
      final second = await b.libraries.browse(query(limit: 2, page: 1));

      expect(first.items.map((i) => i.title), ['Alpha', 'Beta']);
      expect(first.total, 3);
      expect(first.hasMore, true);
      expect(second.items.map((i) => i.title), ['Gamma']);
      expect(second.hasMore, false);
    });

    test('collapses a series into one entry', () async {
      final page = await backend0().libraries.browse(query(collapse: true));

      expect(page.items.map((i) => i.title), ['Alpha', 'Gamma']);
      final collapsed = (page.items.first as BookSummary).collapsedSeries!;
      expect(collapsed.id, saga);
      expect(collapsed.numBooks, 2);
      expect(page.total, 2);
    });

    test('collapsing without the capability is unsupported', () {
      final b = backend0(capabilities: {});
      expect(
        b.libraries.browse(query(collapse: true)),
        throwsA(isA<UnsupportedException>()),
      );
    });

    test('summaries carry the current progress', () async {
      final b = backend0();
      final p = progressAt(alpha, const Duration(minutes: 5), t0);
      await b.progress.update(p);

      final page = await b.libraries.browse(query());
      expect((page.items.first as BookSummary).progress, p);
      expect(((await b.items.get(alpha)) as BookDetail).book.progress, p);
    });
  });

  test('search matches title, author, series and narrator', () async {
    final b = backend0();

    final saga0 = await b.search.search(books, 'saga');
    expect(saga0.books.map((x) => x.title), ['Alpha', 'Beta']);
    expect(saga0.series.single.series.name, 'The Saga');

    final nora = await b.search.search(books, 'nora');
    expect(nora.books.map((x) => x.title), ['Alpha', 'Gamma']);
    expect(nora.narrators.single.name, 'Nora Reader');

    final ada0 = await b.search.search(books, 'ADA');
    expect(ada0.authors.single.name, 'Ada Writer');
    expect(ada0.books, hasLength(2));
  });

  group('people', () {
    test('authors, series and narrators are derived from items', () async {
      final b = backend0();

      final authors = await b.authors!.list(books);
      expect(authors.items.map((a) => (a.name, a.numBooks)), [
        ('Ada Writer', 2),
        ('Bo Smith', 1),
      ]);

      final series = await b.series!.get(saga);
      expect(series.series.numBooks, 2);
      expect(series.books.map((x) => x.title), ['Beta', 'Alpha']);

      final narrators = await b.narrators!.list(books);
      expect(narrators.single.numBooks, 2);
    });

    test('author page lists their books and series', () async {
      final detail = await backend0().authors!.get(ada.id!);
      expect(detail.books.map((x) => x.title), ['Alpha', 'Beta']);
      expect(detail.series.single.series.id, saga);
    });

    test('a seeded author record wins over the derived one', () async {
      final b = backend0(
        from: seed().copyWith(
          authors: const [
            Author(
              id: AuthorId('a_ada'),
              libraryId: books,
              name: 'Ada Writer',
              description: 'Writes sagas.',
            ),
          ],
        ),
      );
      final ada0 = (await b.authors!.get(ada.id!)).author;
      expect(ada0.description, 'Writes sagas.');
      expect(ada0.numBooks, 2);
    });
  });

  group('home', () {
    test('without seeded shelves: continue listening, then recently '
        'added', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(gamma, const Duration(minutes: 1), t0),
      );

      final shelves = await b.home!.shelves(books);
      expect(shelves.map((s) => s.id), [
        'continue-listening',
        'recently-added',
      ]);
      final listening = shelves.first as ItemShelf;
      expect(listening.entries.map((e) => e.title), ['Gamma']);
      final recent = shelves.last as ItemShelf;
      expect(recent.entries.map((e) => e.title), ['Gamma', 'Beta', 'Alpha']);
    });

    test('hidden from continue listening leaves the shelf', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(gamma, const Duration(minutes: 1), t0),
      );
      await b.progress.hideFromContinueListening(gamma);

      final shelves = await b.home!.shelves(books);
      expect(shelves.map((s) => s.id), ['recently-added']);
      expect(
        (await b.progress.get(gamma))!.position,
        const Duration(minutes: 1),
      );
    });

    test('seeded shelves are served as they are', () async {
      const shelf = Shelf.items(id: 'staff-picks', label: 'Staff Picks');
      final b = backend0(
        from: seed().copyWith(
          shelves: {
            books.value: [shelf],
          },
        ),
      );
      expect(await b.home!.shelves(books), [shelf]);
    });
  });

  group('playback', () {
    test('starts where the user left off, with seeded audio', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(alpha, const Duration(minutes: 40), t0),
      );

      final session = await b.playback.start(alpha, client: _client);
      expect(session.startPosition, const Duration(minutes: 40));
      expect(session.tracks.map((t) => t.uri.toString()), [
        'file:///demo/alpha1.mp3',
        'file:///demo/alpha2.mp3',
      ]);
    });

    test('a finished book starts from the beginning', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(
          alpha,
          const Duration(hours: 1),
          t0,
        ).copyWith(isFinished: true),
      );
      final session = await b.playback.start(alpha, client: _client);
      expect(session.startPosition, Duration.zero);
    });

    test('sync and close save progress and listening time', () async {
      final b = backend0();
      final session = await b.playback.start(beta, client: _client);

      now = t0.add(const Duration(minutes: 5));
      await b.playback.sync(
        session.id,
        position: const Duration(minutes: 5),
        timeListened: const Duration(minutes: 5),
      );
      expect(
        (await b.progress.get(beta))!.position,
        const Duration(minutes: 5),
      );

      now = t0.add(const Duration(minutes: 8));
      await b.playback.close(
        session.id,
        position: const Duration(minutes: 8),
        timeListened: const Duration(minutes: 3),
      );

      final progress = (await b.progress.get(beta))!;
      expect(progress.position, const Duration(minutes: 8));
      expect(progress.lastUpdate, now);
      final stats = await b.stats!.stats();
      expect(stats.totalTime, const Duration(minutes: 8));
      expect(stats.items.single.itemId, beta);
      await expectLater(
        b.playback.sync(
          session.id,
          position: Duration.zero,
          timeListened: Duration.zero,
        ),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('a podcast plays one episode', () async {
      final b = backend0();
      final session = await b.playback.start(
        cast,
        episode: pilot,
        client: _client,
      );
      expect(session.episodeId, pilot);
      expect(session.tracks.single.uri.scheme, 'memory');
      await expectLater(
        b.playback.start(cast, client: _client),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('download files follow the track list', () async {
      final files = await backend0().playback.downloadFiles(alpha);
      expect(files.map((f) => f.relativePath), ['part1.mp3', 'part2.mp3']);
      expect(files.first.uri.toString(), 'file:///demo/alpha1.mp3');
    });

    test('downloads need the download permission', () {
      final b = backend0(from: seed(download: false));
      expect(
        b.playback.downloadFiles(alpha),
        throwsA(isA<ForbiddenException>()),
      );
    });
  });

  group('offline sessions', () {
    ListeningSession offline(DateTime updatedAt, Duration position) =>
        ListeningSession(
          id: SessionId('local_${updatedAt.millisecondsSinceEpoch}'),
          itemId: alpha,
          displayTitle: 'Alpha',
          duration: const Duration(hours: 1),
          startPosition: Duration.zero,
          currentPosition: position,
          timeListening: const Duration(minutes: 20),
          startedAt: updatedAt.subtract(const Duration(minutes: 20)),
          updatedAt: updatedAt,
          playMethod: PlayMethod.local,
        );

    test('a newer offline session moves the position and adds time', () async {
      final b = backend0(
        from: seed(
          progress: [progressAt(alpha, const Duration(minutes: 5), t0)],
        ),
      );
      final later = t0.add(const Duration(hours: 1));

      await b.playback.syncOffline([
        offline(later, const Duration(minutes: 25)),
      ]);

      final progress = (await b.progress.get(alpha))!;
      expect(progress.position, const Duration(minutes: 25));
      expect(progress.lastUpdate, later);
      expect((await b.stats!.stats()).totalTime, const Duration(minutes: 20));
    });

    test('server progress updated later wins; listening time still '
        'counts', () async {
      final serverUpdate = t0.add(const Duration(hours: 2));
      final b = backend0(
        from: seed(
          progress: [
            progressAt(alpha, const Duration(minutes: 50), serverUpdate),
          ],
        ),
      );

      await b.playback.syncOffline([
        offline(t0.add(const Duration(hours: 1)), const Duration(minutes: 25)),
      ]);

      final progress = (await b.progress.get(alpha))!;
      expect(progress.position, const Duration(minutes: 50));
      expect(progress.lastUpdate, serverUpdate);
      expect((await b.stats!.stats()).totalTime, const Duration(minutes: 20));
    });

    test('on a tie the session wins, as on ABS', () async {
      final at = t0.add(const Duration(hours: 1));
      final b = backend0(
        from: seed(
          progress: [progressAt(alpha, const Duration(minutes: 50), at)],
        ),
      );

      await b.playback.syncOffline([offline(at, const Duration(minutes: 25))]);

      expect(
        (await b.progress.get(alpha))!.position,
        const Duration(minutes: 25),
      );
    });

    test('uploading the same session twice counts its time once', () async {
      final b = backend0();
      final session = offline(t0, const Duration(minutes: 20));
      await b.playback.syncOffline([session]);
      await b.playback.syncOffline([session]);
      expect((await b.stats!.stats()).totalTime, const Duration(minutes: 20));
    });

    test('needs the offline sync capability', () {
      final b = backend0(capabilities: {});
      expect(
        b.playback.syncOffline([offline(t0, Duration.zero)]),
        throwsA(isA<UnsupportedException>()),
      );
    });
  });

  group('changes', () {
    test('bookmarks: create, rename, delete', () async {
      final b = backend0();
      final mark = await b.bookmarks!.create(
        alpha,
        const Duration(minutes: 3),
        'Dragon',
      );
      await b.bookmarks!.rename(mark, 'Big dragon');
      expect((await b.bookmarks!.all()).single.title, 'Big dragon');

      await b.bookmarks!.delete(mark);
      expect(await b.bookmarks!.all(), isEmpty);
      await expectLater(
        b.bookmarks!.delete(mark),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('collections: create, add, remove, delete', () async {
      final b = backend0();
      final c = await b.collections!.create(books, 'Faves', items: [alpha]);
      await b.collections!.addItem(c.id, gamma);
      await b.collections!.addItem(c.id, gamma);
      await b.collections!.removeItem(c.id, alpha);

      final got = await b.collections!.get(c.id);
      expect(got.items.map((i) => i.title), ['Gamma']);
      expect(await b.collections!.list(books), [got]);

      await b.collections!.delete(c.id);
      expect(await b.collections!.list(books), isEmpty);
    });

    test('playlists hold single episodes', () async {
      final b = backend0();
      final p = await b.playlists!.create(pods, 'Queue');
      await b.playlists!.addItem(p.id, cast, episode: pilot);

      final got = await b.playlists!.get(p.id);
      expect(got.entries.single.episode!.title, 'Pilot');

      await b.playlists!.removeItem(p.id, cast, episode: pilot);
      expect((await b.playlists!.get(p.id)).entries, isEmpty);
    });

    test('progress updates reach event listeners', () async {
      final b = backend0();
      final events = <BackendEvent>[];
      final sub = b.events!.events.listen(events.add);

      final p = progressAt(alpha, const Duration(minutes: 1), t0);
      await b.progress.update(p);
      await Future<void>.delayed(Duration.zero);

      expect(events.whereType<ProgressChanged>().single.progress, p);
      await sub.cancel();
    });
  });

  group('access', () {
    test('offline: every call fails with NetworkException until back '
        'online', () async {
      final b = backend0()..offline = true;
      await expectLater(b.libraries.list(), throwsA(isA<NetworkException>()));
      await expectLater(
        b.progress.update(progressAt(alpha, Duration.zero, t0)),
        throwsA(isA<NetworkException>()),
      );

      b.offline = false;
      expect(await b.libraries.list(), hasLength(2));
      expect(await b.progress.all(), isEmpty);
    });

    test('after logout every call is unauthorized', () async {
      final b = backend0();
      await b.auth.logout();
      await expectLater(
        b.libraries.list(),
        throwsA(isA<UnauthorizedException>()),
      );
    });

    test('admin calls are forbidden for a plain user', () async {
      await expectLater(
        backend0().admin!.scanLibrary(books),
        throwsA(isA<ForbiddenException>()),
      );
      await backend0(from: seed(type: UserType.admin)).admin!
          .scanLibrary(books);
    });

    test('optional APIs left out are null', () {
      final b = backend0(optionalApis: {OptionalApi.bookmarks});
      expect(b.home, isNull);
      expect(b.authors, isNull);
      expect(b.events, isNull);
      expect(b.bookmarks, isNotNull);
    });

    test('every optional API is there by default', () {
      final b = backend0();
      for (final api in [
        b.home,
        b.authors,
        b.series,
        b.narrators,
        b.bookmarks,
        b.collections,
        b.playlists,
        b.podcasts,
        b.ebooks,
        b.stats,
        b.events,
        b.admin,
      ]) {
        expect(api, isNotNull);
      }
    });

    test('unknown ids are not found', () async {
      final b = backend0();
      await expectLater(
        b.items.get(const ItemId('nope')),
        throwsA(isA<NotFoundException>()),
      );
      await expectLater(
        b.progress.update(progressAt(const ItemId('nope'), Duration.zero, t0)),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('edge cases', () {
    test('a batch with an unknown item writes nothing', () async {
      final b = backend0();
      await expectLater(
        b.progress.updateAll([
          progressAt(alpha, const Duration(minutes: 1), t0),
          progressAt(const ItemId('nope'), Duration.zero, t0),
        ]),
        throwsA(isA<NotFoundException>()),
      );
      expect(await b.progress.all(), isEmpty);
    });

    test('offline sessions with an unknown episode write nothing', () async {
      final b = backend0();
      ListeningSession session(SessionId id, EpisodeId? episode) =>
          ListeningSession(
            id: id,
            itemId: episode == null ? alpha : cast,
            episodeId: episode,
            displayTitle: 'x',
            duration: const Duration(hours: 1),
            startPosition: Duration.zero,
            currentPosition: const Duration(minutes: 1),
            timeListening: const Duration(minutes: 1),
            startedAt: t0,
            updatedAt: t0,
          );
      await expectLater(
        b.playback.syncOffline([
          session(const SessionId('s1'), null),
          session(const SessionId('s2'), const EpisodeId('nope')),
        ]),
        throwsA(isA<NotFoundException>()),
      );
      expect((await b.stats!.stats()).totalTime, Duration.zero);
      expect(await b.progress.all(), isEmpty);
    });

    test('lists refuse items from another library', () async {
      final b = backend0();
      final c = await b.collections!.create(books, 'Faves');
      final p = await b.playlists!.create(books, 'Queue');
      for (final call in [
        () => b.collections!.create(books, 'X', items: [cast]),
        () => b.collections!.addItem(c.id, cast),
        () => b.playlists!.addItem(p.id, cast, episode: pilot),
      ]) {
        await expectLater(call(), throwsA(isA<ServerException>()));
      }
    });

    test('created ids never replace seeded records', () async {
      final b = backend0(
        from: seed().copyWith(
          collections: const [
            Collection(
              id: CollectionId('col_1'),
              libraryId: books,
              name: 'Seeded',
            ),
          ],
        ),
      );
      final created = await b.collections!.create(books, 'New');
      expect(created.id, isNot(const CollectionId('col_1')));
      expect(await b.collections!.list(books), hasLength(2));
    });

    test('a bookmark at the same time is renamed, not duplicated', () async {
      final b = backend0();
      await b.bookmarks!.create(alpha, const Duration(minutes: 3), 'One');
      await b.bookmarks!.create(alpha, const Duration(minutes: 3), 'Two');
      expect((await b.bookmarks!.all()).single.title, 'Two');
    });

    test('a collection created with a repeated item holds it once', () async {
      final c = await backend0().collections!.create(
        books,
        'Faves',
        items: [alpha, alpha],
      );
      expect(c.items, hasLength(1));
    });

    test('podcast downloads without an episode list every episode', () async {
      final files = await backend0().playback.downloadFiles(cast);
      expect(files, hasLength(1));
    });

    test('hiding from continue listening is announced', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(alpha, const Duration(minutes: 1), t0),
      );
      final events = <BackendEvent>[];
      final sub = b.events!.events.listen(events.add);

      await b.progress.hideFromContinueListening(alpha);
      await Future<void>.delayed(Duration.zero);

      final changed = events.whereType<ProgressChanged>().single.progress;
      expect(changed.hideFromContinueListening, true);
      await sub.cancel();
    });

    test('listening again brings a hidden item back', () async {
      final b = backend0();
      await b.progress.update(
        progressAt(alpha, const Duration(minutes: 1), t0),
      );
      await b.progress.hideFromContinueListening(alpha);

      final session = await b.playback.start(alpha, client: _client);
      await b.playback.sync(
        session.id,
        position: const Duration(minutes: 2),
        timeListened: const Duration(minutes: 1),
      );
      expect((await b.progress.get(alpha))!.hideFromContinueListening, false);
    });

    test('podcast authors are not book authors', () async {
      final b = backend0(
        from: seed().copyWith(
          items: [
            ...seed().items,
            const ItemDetail.podcast(
              podcast: PodcastSummary(
                id: ItemId('p_books'),
                libraryId: books,
                title: 'Talk',
                authors: [ada],
              ),
            ),
          ],
        ),
      );
      final authors = await b.authors!.list(books);
      expect(authors.items.firstWhere((a) => a.id == ada.id).numBooks, 2);
    });

    test('a filter from a derived author or series id matches', () async {
      final b = backend0(
        from: seed().copyWith(
          items: [
            ItemDetail.book(
              book: BookSummary(
                id: const ItemId('b_noid'),
                libraryId: books,
                title: 'No Ids',
                authors: const [AuthorRef(name: 'Cy Penn')],
                series: const [SeriesRef(name: 'Loose', sequence: '1')],
              ),
            ),
          ],
        ),
      );
      final author = (await b.authors!.list(books)).items.single;
      final series = (await b.series!.list(books)).items.single.series;

      Future<int> count(ItemFilter f) async =>
          (await b.libraries.browse(query(filter: f))).items.length;
      expect(
        await count(ItemFilter.author(AuthorRef(id: author.id, name: ''))),
        1,
      );
      expect(
        await count(ItemFilter.series(SeriesRef(id: series.id, name: ''))),
        1,
      );
    });

    test('seeded shelves are not shared with callers', () async {
      final shelves = [const Shelf.items(id: 'picks', label: 'Picks')];
      final b = backend0(
        from: seed().copyWith(shelves: {books.value: shelves}),
      );
      shelves.clear();
      (await b.home!.shelves(books)).clear();
      expect(await b.home!.shelves(books), hasLength(1));
    });
  });

  test('ebook file only for books that have one', () async {
    final b = backend0();
    expect((await b.ebooks!.file(gamma)).relativePath, 'gamma.epub');
    await expectLater(b.ebooks!.file(alpha), throwsA(isA<NotFoundException>()));
  });
}
