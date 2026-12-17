/// Contract test: every call `AbsClient` offers, against a live
/// Audiobookshelf server, in strict mode.
///
/// ```sh
/// tool/contract_test.sh <tag>          # start a server, run this, tear down
/// ABS_URL=http://localhost:32768 fvm dart test --tags contract
/// ```
///
/// Expects a server seeded by tool/abs_test_server.sh. Fails on any drift
/// event (a field with the wrong type, a missing required field, an unknown
/// enum value) and on any key the views read that the server never sent (a
/// renamed or dropped field). With ABS_RESPONSES_DIR set, every reply is
/// saved there, for CI artifacts and for reading a failure.
@Tags(['contract'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

import '../support/read_all.dart';

final _url = Platform.environment['ABS_URL'];
final _responses = Platform.environment['ABS_RESPONSES_DIR'];

final _keys = KeyLog();
final _drift = <DriftEvent>[];

/// Keys views read as fallbacks for older servers, by the major version
/// that stopped sending them. Below that version they must still come back.
const _goneSince = {
  'token': 3, // legacy token; accessToken replaces it (LoginResponse)
};

/// Major version of [version] (`3.0.0-beta` → 3); unparseable counts as
/// newer than every known version.
int _major(String version) => int.tryParse(version.split('.').first) ?? 1 << 30;

const _play = PlayRequest(
  deviceId: 'contract',
  clientName: 'Vaani',
  clientVersion: '0.0.0',
  deviceName: 'Contract Phone',
  manufacturer: 'Contract',
  model: 'C1',
  sdkVersion: '34',
  mediaPlayer: 'contract',
  supportedMimeTypes: ['audio/mp4', 'audio/mpeg'],
);

void main() {
  if (_url == null) {
    test(
      'contract',
      () {},
      skip: 'needs ABS_URL: run tool/contract_test.sh <tag>',
    );
    return;
  }

  // Seeded by tool/abs_test_server.sh: listener for the user's own state,
  // root for what needs an admin (collections, scans).
  late AbsClient me;
  late AbsClient root;
  late String books;
  late String podcasts;
  late Map<String, String> bookByTitle;
  late String podcast;
  late String episode;
  late String version;

  setUpAll(() async {
    JsonDrift.reporter = _drift.add;
    me = _client();
    root = _client();
    version = (await root.auth.status()).serverVersion;
    await root.auth.login('root', 'root');
    final libraries = await root.libraries.all();
    books = libraries.firstWhere((l) => l.mediaType == MediaType.book).id;
    podcasts = libraries.firstWhere((l) => l.mediaType == MediaType.podcast).id;
    // Lookups for later calls; read through the views too, but before the
    // listener signs in, so they need root.
    final items = (await root.libraries.items(
      books,
      const ItemsQuery(sort: 'media.metadata.title'),
    )).results(LibraryItem.new);
    bookByTitle = {for (final i in items) i.media.metadata.title ?? '': i.id};
    podcast = (await root.libraries.items(podcasts))
        .results(LibraryItem.new)
        .single
        .id;
    episode =
        ((await root.items.get(podcast, expanded: true)).media.episodes.toList()
              ..sort((a, b) => a.title.compareTo(b.title)))
            .first
            .id;
    _drift.clear();
  });

  tearDownAll(() {
    me.close();
    root.close();
    JsonDrift.reporter = JsonDrift.logDrift;
  });

  String book(String title) =>
      bookByTitle[title] ?? (throw StateError('no book "$title" on server'));

  group('auth', () {
    _call('status', () async {
      final s = await me.auth.status();
      readStatus(s);
      expect(s.serverVersion, isNotEmpty);
      printOnFailure('server ${s.serverVersion}');
    });
    _call('login', () async {
      final r = await me.auth.login('listener', 'listener');
      readLogin(r);
      expect(r.user.username, 'listener');
      expect(me.http.accessToken, isNotNull);
      expect(me.http.refreshToken, isNotNull);
    });
    _call('authorize', () async => readLogin(await me.auth.authorize()));
  });

  group('me', () {
    _call('get', () async => readUser(await me.me.get()));
    _call('progress of a book', () async {
      readProgress(await me.me.progress(book('First Book')));
    });
    _call('progress of an episode', () async {
      readProgress(await me.me.progress(podcast, episodeId: episode));
    });
    _call('items in progress', () async {
      final items = await me.me.itemsInProgress();
      expect(items, isNotEmpty);
      items.forEach(readItem);
    });
    _call('listening sessions', () async {
      final page = await me.me.listeningSessions(page: 0, itemsPerPage: 10);
      expect(page.sessions, isNotEmpty);
      readSessionsPage(page);
    });
    _call('listening stats', () async {
      readStats(await me.me.listeningStats());
    });
  });

  group('libraries', () {
    _call('all', () async => (await me.libraries.all()).forEach(readLibrary));
    _call('get with filter data', () async {
      for (final id in [books, podcasts]) {
        readLibraryResponse(await me.libraries.get(id, filterData: true));
      }
    });
    _call('items', () async {
      for (final id in [books, podcasts]) {
        final page = await me.libraries.items(id);
        expect(page.total, greaterThan(0));
        readPage(page, LibraryItem.new, readItem);
      }
    });
    _call('items, sorted and paged', () async {
      final page = await me.libraries.items(
        books,
        const ItemsQuery(
          sort: 'media.metadata.title',
          descending: true,
          limit: 2,
          page: 1,
        ),
      );
      expect(page.results(LibraryItem.new), hasLength(1));
      readPage(page, LibraryItem.new, readItem);
    });
    _call('items, series collapsed', () async {
      final page = await me.libraries.items(
        books,
        const ItemsQuery(collapseSeries: true),
      );
      final items = page.results(LibraryItem.new);
      expect(items.where((i) => i.collapsedSeries != null), isNotEmpty);
      readPage(page, LibraryItem.new, readItem);
    });
    // Each filter group, with a value the seed has, so the server's
    // filtered reply is read, not an empty page.
    final filters = <String, Future<String> Function()>{
      'genres': () async => 'Fantasy',
      'tags': () async => 'fixture',
      'narrators': () async => 'Nora Reader',
      'languages': () async => 'en',
      'progress': () async => 'finished',
      'authors': () async =>
          (await me.libraries.authors(books))
              .firstWhere((a) => a.name == 'Ada Writer')
              .id,
      'series': () async => (await me.libraries.series(
        books,
        limit: 10,
      )).results(Series.new).first.id,
    };
    for (final MapEntry(key: group, value: valueOf) in filters.entries) {
      _call('items filtered by $group', () async {
        final value = await valueOf();
        final page = await me.libraries.items(
          books,
          ItemsQuery(filter: ItemsQuery.filterBy(group, value)),
        );
        expect(page.total, greaterThan(0), reason: '$group = $value');
        readPage(page, LibraryItem.new, readItem);
      });
    }
    _call('personalized', () async {
      for (final id in [books, podcasts]) {
        final shelves = await me.libraries.personalized(id);
        expect(shelves, isNotEmpty);
        shelves.forEach(readShelf);
      }
    });
    _call('filter data', () async {
      for (final id in [books, podcasts]) {
        readFilterData(await me.libraries.filterData(id));
      }
    });
    _call('search', () async {
      final b = await me.libraries.search(books, 'book');
      expect(b.book, isNotEmpty);
      readSearch(b);
      final p = await me.libraries.search(podcasts, 'quiet');
      expect(p.podcast, isNotEmpty);
      readSearch(p);
    });
    _call('series', () async {
      readPage(
        await me.libraries.series(books, limit: 10),
        Series.new,
        readSeries,
      );
    });
    _call('authors', () async {
      (await me.libraries.authors(books)).forEach(readAuthor);
    });
    _call('narrators', () async {
      (await me.libraries.narrators(books)).forEach(readNarrator);
    });
    _call('collections', () async {
      final page = await me.libraries.collections(books);
      expect(page.total, greaterThan(0));
      readPage(page, Collection.new, readCollection);
    });
    _call('playlists', () async {
      final page = await me.libraries.playlists(podcasts);
      expect(page.total, greaterThan(0));
      readPage(page, Playlist.new, readPlaylist);
    });
  });

  group('items', () {
    const include = ['progress', 'rssfeed', 'authors', 'downloads'];
    for (final title in ['First Book', 'Second Book', 'Standalone']) {
      _call('get $title', () async {
        readItem(
          await me.items.get(book(title), expanded: true, include: include),
        );
      });
    }
    _call('get podcast', () async {
      final item = await me.items.get(
        podcast,
        expanded: true,
        include: include,
      );
      expect(item.media.episodes, isNotEmpty);
      readItem(item);
    });
    _call('author with items and series', () async {
      final ada = (await me.libraries.authors(books))
          .firstWhere((a) => a.name == 'Ada Writer');
      final author = await me.authors.get(ada.id, include: ['items', 'series']);
      expect(author.libraryItems, isNotEmpty);
      readAuthor(author);
    });
    _call('series', () async {
      final id = (await me.libraries.series(
        books,
        limit: 10,
      )).results(Series.new).first.id;
      readSeries(await me.series.get(id));
    });
  });

  group('playback', () {
    for (final (name, item, ep) in [
      ('book', 'First Book', null),
      ('multi-file book', 'Second Book', null),
      ('episode', null, true),
    ]) {
      _call('play, sync and close a $name', () async {
        final id = item == null ? podcast : book(item);
        final session = await me.items.play(
          id,
          _play,
          episodeId: ep == null ? null : episode,
        );
        expect(session.audioTracks, isNotEmpty);
        readSession(session);
        await me.sessions.sync(
          session.id,
          currentTime: const Duration(seconds: 3),
          timeListened: const Duration(seconds: 3),
        );
        await me.sessions.close(
          session.id,
          currentTime: const Duration(seconds: 4),
          timeListened: const Duration(seconds: 1),
        );
      });
    }
    _call('sync local sessions', () => me.sessions.syncLocal(const []));
  });

  group('progress', () {
    _call('update a book', () async {
      final id = book('Standalone');
      await me.me.updateProgress(
        id,
        const ProgressUpdate(
          duration: Duration(seconds: 20),
          progress: 0.25,
          currentTime: Duration(seconds: 5),
        ),
      );
      final p = await me.me.progress(id);
      expect(p.currentTime, const Duration(seconds: 5));
      readProgress(p);
    });
    _call('update an episode', () async {
      await me.me.updateProgress(
        podcast,
        episodeId: episode,
        const ProgressUpdate(
          duration: Duration(seconds: 15),
          progress: 0.5,
          currentTime: Duration(milliseconds: 7500),
        ),
      );
      readProgress(await me.me.progress(podcast, episodeId: episode));
    });
    _call('batch update', () async {
      await me.me.updateProgressBatch([
        ProgressUpdate(
          libraryItemId: book('Standalone'),
          duration: const Duration(seconds: 20),
          progress: 1,
          currentTime: const Duration(seconds: 20),
          isFinished: true,
          finishedAt: DateTime.utc(2026),
        ),
      ]);
      final p = await me.me.progress(book('Standalone'));
      expect(p.isFinished, isTrue);
    });
    _call('remove from continue listening', () async {
      final p = await me.me.progress(book('First Book'));
      final user = await me.me.removeFromContinueListening(p.id);
      readUser(user);
      expect(
        user.mediaProgress
            .firstWhere((m) => m.id == p.id)
            .hideFromContinueListening,
        isTrue,
      );
    });
  });

  group('bookmarks', () {
    const at = Duration(seconds: 21);
    _call('create', () async {
      final b = await me.me.createBookmark(book('First Book'), at, 'Contract');
      readBookmark(b);
      expect(b.title, 'Contract');
    });
    _call('rename', () async {
      final b = await me.me.updateBookmark(book('First Book'), at, 'Renamed');
      readBookmark(b);
      expect(b.title, 'Renamed');
    });
    _call('delete', () async {
      await me.me.deleteBookmark(book('First Book'), at);
      final user = await me.me.get();
      expect(user.bookmarks.where((b) => b.time == at), isEmpty);
    });
  });

  group('collections', () {
    late String id;
    _call('create', () async {
      final c = await root.collections.create(
        libraryId: books,
        name: 'Contract',
        description: 'made by the contract test',
        books: [book('First Book')],
      );
      readCollection(c);
      id = c.id;
    });
    _call('add a book', () async {
      final c = await root.collections.addBook(id, book('Standalone'));
      expect(c.books, hasLength(2));
      readCollection(c);
    });
    _call('remove a book', () async {
      final c = await root.collections.removeBook(id, book('Standalone'));
      expect(c.books, hasLength(1));
      readCollection(c);
    });
    _call('get', () async => readCollection(await me.collections.get(id)));
    _call('delete', () => root.collections.delete(id));
  });

  group('playlists', () {
    late String id;
    _call('create', () async {
      final p = await me.playlists.create(libraryId: books, name: 'Contract');
      readPlaylist(p);
      id = p.id;
    });
    _call('add books', () async {
      await me.playlists.addItem(id, book('First Book'));
      final p = await me.playlists.addItem(id, book('Second Book'));
      expect(p.items, hasLength(2));
      readPlaylist(p);
    });
    // Not the last item: ABS deletes a playlist when its last item goes.
    _call('remove a book', () async {
      final p = await me.playlists.removeItem(id, book('Second Book'));
      expect(p.items, hasLength(1));
      readPlaylist(p);
    });
    _call('add and remove an episode', () async {
      final podcastList = await me.playlists.create(
        libraryId: podcasts,
        name: 'Contract episodes',
      );
      final added = await me.playlists.addItem(
        podcastList.id,
        podcast,
        episodeId: episode,
      );
      expect(added.items.single.episodeId, episode);
      readPlaylist(added);
      // The last item: ABS replies with the emptied playlist and deletes it.
      final emptied = await me.playlists.removeItem(
        podcastList.id,
        podcast,
        episodeId: episode,
      );
      expect(emptied.items, isEmpty);
      readPlaylist(emptied);
      await expectLater(
        me.playlists.get(podcastList.id),
        throwsA(isA<AbsHttpException>()),
      );
    });
    _call('get', () async => readPlaylist(await me.playlists.get(id)));
    _call('delete', () => me.playlists.delete(id));
  });

  // Podcast check-new and episode download need a feed URL and the
  // internet; the seeded podcast is local files only.

  group('admin', () {
    _call('scan a library', () => root.libraries.scan(books));
  });

  group('sign out', () {
    _call('logout', () => me.auth.logout());
  });

  test('every key a view read came back from the server', () {
    expect(
      _keys.unexplained.where(
        (key) => switch (_goneSince[key]) {
          final since? => _major(version) < since,
          null => true,
        },
      ),
      isEmpty,
      reason:
          'the views read keys this server never sent: renamed or dropped '
          'fields',
    );
  });
}

/// A test around one call: fails on its own error or on any drift its
/// replies showed, listing every event.
void _call(String name, Future<void> Function() body) => test(name, () async {
  _drift.clear();
  await body();
  expect(
    _drift.map((e) => e.toString()),
    isEmpty,
    reason: 'the server replied with shapes the views do not expect',
  );
});

AbsClient _client() {
  final http = AbsHttp(baseUrl: Uri.parse(_url!));
  http.dio.interceptors.add(_Capture());
  return AbsClient(http);
}

var _seq = 0;

/// Saves each reply (with ABS_RESPONSES_DIR), then hands the views a copy
/// that logs which keys they read.
final class _Capture extends Interceptor {
  @override
  void onResponse(Response<Object?> response, ResponseInterceptorHandler h) {
    final data = response.data;
    if (_responses case final dir?) {
      final o = response.requestOptions;
      final name = '${o.method} ${o.uri.path}'.replaceAll(
        RegExp('[^A-Za-z0-9._-]+'),
        '_',
      );
      File('$dir/${(++_seq).toString().padLeft(3, '0')}$name.json')
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(
          data is String
              ? data
              : const JsonEncoder.withIndent('  ').convert(data),
        );
    }
    response.data = _keys.wrap(data);
    h.next(response);
  }
}
