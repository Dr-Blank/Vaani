import 'dart:convert';
import 'dart:io';

import 'package:backend_abs/backend_abs.dart';
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fixtures.dart';
import 'fixture_server.dart';

// Drives AbsBackend through its public API against a real HTTP server that
// answers from the recorded corpus. Each case is compared with
// test/goldens/<version>/e2e/<case>.json: the requests sent and the domain
// result. They pin behaviour independent of the HTTP client inside, so a
// client rewrite must leave them unchanged. After an intended change, run
// with UPDATE_GOLDENS=1 and review the diff.
final _update = Platform.environment['UPDATE_GOLDENS'] == '1';

const _client = PlaybackClient(
  clientName: 'Vaani',
  clientVersion: '1.0.0',
  deviceId: 'device-1',
  deviceName: 'Test phone',
  manufacturer: 'Acme',
  model: 'One',
  sdkVersion: '34',
);

const _credentials = Credentials.tokens(
  accessToken: 'access',
  refreshToken: 'refresh',
);

Object? _encodable(Object? o) => switch (o) {
  final Paged<Object?> p => p.toJson((e) => e),
  final Duration d => d.inMicroseconds,
  _ => (o as dynamic).toJson(),
};

String _pretty(Object? value) =>
    '${JsonEncoder.withIndent('  ', _encodable).convert(value)}\n';

void main() {
  for (final version in fixtureVersions()) {
    group(version, () {
      late FixtureServer server;
      late AbsBackend backend;

      setUp(() async {
        server = await FixtureServer.start(version);
        backend = await AbsBackend.open(server.url, _credentials);
        server.requests.clear();
      });
      tearDown(() async {
        await backend.close();
        await server.close();
      });

      String id(String fixture, [String key = 'id']) =>
          server.fixture(fixture)[key]! as String;
      LibraryId books() => LibraryId(server.libraryOf('book'));
      LibraryId podcasts() => LibraryId(server.libraryOf('podcast'));
      EpisodeId episode() => EpisodeId(
        ((server.fixture('item__podcast')['media']! as Map)['episodes']!
                    as List)
                .cast<Map<String, Object?>>()
                .first['id']!
            as String,
      );

      void check(String name, Future<Object?> Function() run) {
        test(name, () async {
          Object? result;
          Object? error;
          try {
            result = await run();
          } catch (e) {
            error = e.runtimeType.toString();
          }
          expect(server.unmatched, isEmpty, reason: 'no fixture route');
          final actual = _pretty({
            'requests': [for (final r in server.requests) r.toJson()],
            'result': ?result,
            'error': ?error,
          }).replaceAll(server.url.origin, 'http://server');
          final golden = File('test/goldens/$version/e2e/$name.json');
          if (_update) {
            golden
              ..createSync(recursive: true)
              ..writeAsStringSync(actual);
            return;
          }
          expect(
            golden.existsSync(),
            isTrue,
            reason: 'missing golden; run with UPDATE_GOLDENS=1',
          );
          expect(actual, golden.readAsStringSync());
        });
      }

      /// For calls typed `Future<void>`: what they complete with is not part
      /// of their contract.
      void done(String name, Future<void> Function() run) =>
          check(name, () async {
            await run();
            return 'done';
          });

      // Sign-in and connect.
      check('probe', () => AbsBackend.probe(server.url));
      check('sign_in', () async {
        final b = await AbsBackend.signIn(
          server.url,
          username: 'listener',
          password: 'listener',
        );
        await b.close();
        return {'server': b.server, 'user': b.auth.currentUser};
      });
      check('open', () async {
        final b = await AbsBackend.open(server.url, _credentials);
        await b.close();
        return {'server': b.server, 'user': b.auth.currentUser};
      });
      check('refresh_user', () => backend.auth.refreshUser());
      check('request_headers', () async {
        final h = await backend.auth.requestHeaders();
        return {for (final k in h.keys) k: h[k]!.split(' ').first};
      });
      done('logout', () => backend.auth.logout());

      // Libraries.
      check('libraries', () => backend.libraries.list());
      check('library_book', () => backend.libraries.get(books()));
      check('library_podcast', () => backend.libraries.get(podcasts()));
      check('filter_values', () => backend.libraries.filterValues(books()));
      check(
        'browse_default',
        () => backend.libraries.browse(ItemQuery(libraryId: books())),
      );
      check(
        'browse_sorted_paged',
        () => backend.libraries.browse(
          ItemQuery(
            libraryId: books(),
            sort: const ItemSort(field: SortField.addedAt, descending: true),
            page: 2,
            limit: 10,
          ),
        ),
      );
      check(
        'browse_collapsed',
        () => backend.libraries.browse(
          ItemQuery(libraryId: books(), collapseSeries: true),
        ),
      );
      check(
        'browse_series',
        () => backend.libraries.browse(
          ItemQuery(
            libraryId: books(),
            filter: ItemFilter.series(
              SeriesRef(id: SeriesId(id('series')), name: 'x'),
            ),
          ),
        ),
      );
      for (final (name, filter) in <(String, ItemFilter Function())>[
        (
          'author',
          () => ItemFilter.author(
            AuthorRef(id: AuthorId(id('author')), name: 'x'),
          ),
        ),
        ('narrator', () => const ItemFilter.narrator('Some Narrator')),
        ('genre', () => const ItemFilter.genre('Fiction')),
        ('tag', () => const ItemFilter.tag('tag one')),
        ('language', () => const ItemFilter.language('English')),
        ('progress', () => const ItemFilter.progress(ProgressState.inProgress)),
      ]) {
        check(
          'browse_filter_$name',
          () => backend.libraries.browse(
            ItemQuery(libraryId: books(), filter: filter()),
          ),
        );
      }
      check(
        'browse_podcasts',
        () => backend.libraries.browse(ItemQuery(libraryId: podcasts())),
      );

      // Items, search, home.
      for (final fixture in [
        'item__book_chapters',
        'item__book_multifile',
        'item__book_no_series',
        'item__podcast',
      ]) {
        check(
          'item_${fixture.substring(6)}',
          () => backend.items.get(ItemId(id(fixture))),
        );
      }
      check('search_book', () => backend.search.search(books(), 'book'));
      check(
        'search_podcast',
        () => backend.search.search(podcasts(), 'quiet', limit: 5),
      );
      check('home_book', () => backend.home.shelves(books()));
      check('home_podcast', () => backend.home.shelves(podcasts()));

      // People and lists.
      check('authors', () => backend.authors.list(books()));
      check('author', () => backend.authors.get(AuthorId(id('author'))));
      check('series_list', () => backend.series.list(books(), limit: 10));
      check('series', () => backend.series.get(SeriesId(id('series'))));
      check('narrators', () => backend.narrators.list(books()));
      check('collections', () => backend.collections.list(books()));
      check(
        'collection',
        () => backend.collections.get(CollectionId(id('collection'))),
      );
      check('playlists', () => backend.playlists.list(podcasts()));
      check(
        'playlist',
        () => backend.playlists.get(PlaylistId(id('playlist'))),
      );

      // Progress and stats.
      check('progress_all', () => backend.progress.all());
      check(
        'progress_book',
        () =>
            backend.progress.get(ItemId(id('progress__book', 'libraryItemId'))),
      );
      check(
        'progress_episode',
        () => backend.progress.get(
          ItemId(id('progress__episode', 'libraryItemId')),
          episode: EpisodeId(id('progress__episode', 'episodeId')),
        ),
      );
      check('stats', () => backend.stats.stats());
      check('sessions', () => backend.stats.sessions(page: 1, limit: 20));

      // Playback.
      check(
        'play_book',
        () => backend.playback.start(
          ItemId(id('item__book_chapters')),
          client: _client,
        ),
      );
      check(
        'play_episode',
        () => backend.playback.start(
          ItemId(id('item__podcast')),
          episode: episode(),
          client: _client,
        ),
      );
      check(
        'download_files_book',
        () =>
            backend.playback.downloadFiles(ItemId(id('item__book_multifile'))),
      );
      check(
        'download_files_episode',
        () => backend.playback.downloadFiles(
          ItemId(id('item__podcast')),
          episode: episode(),
        ),
      );
      const session = SessionId('session-1');
      done(
        'sync',
        () => backend.playback.sync(
          session,
          position: const Duration(minutes: 1, milliseconds: 500),
          timeListened: const Duration(seconds: 15),
        ),
      );
      done(
        'close',
        () => backend.playback.close(
          session,
          position: const Duration(minutes: 2),
          timeListened: const Duration(seconds: 3),
        ),
      );
      done(
        'sync_offline',
        () => backend.playback.syncOffline([
          ListeningSession(
            id: session,
            itemId: ItemId(id('item__book_chapters')),
            displayTitle: 'First Book',
            displayAuthor: 'Ada Writer',
            duration: const Duration(minutes: 30),
            startPosition: const Duration(minutes: 1),
            currentPosition: const Duration(minutes: 5),
            timeListening: const Duration(minutes: 4),
            startedAt: DateTime.utc(2026, 1, 2, 3),
            updatedAt: DateTime.utc(2026, 1, 2, 3, 4),
            playMethod: PlayMethod.directPlay,
            deviceName: 'Test phone',
          ),
        ]),
      );

      // Progress writes.
      Progress progress({EpisodeId? episodeId}) => Progress(
        itemId: ItemId(
          episodeId == null ? id('item__book_chapters') : id('item__podcast'),
        ),
        episodeId: episodeId,
        position: const Duration(minutes: 3, milliseconds: 250),
        duration: const Duration(minutes: 30),
        fraction: 0.1,
        lastUpdate: DateTime.utc(2026, 1, 2, 3, 4, 5),
      );
      done('progress_update', () => backend.progress.update(progress()));
      done(
        'progress_update_episode',
        () => backend.progress.update(progress(episodeId: episode())),
      );
      done(
        'progress_update_all',
        () => backend.progress.updateAll([
          progress(),
          progress(episodeId: episode()),
        ]),
      );
      done(
        'hide_from_continue',
        () => backend.progress.hideFromContinueListening(
          ItemId(id('item__book_chapters')),
        ),
      );

      // Bookmarks.
      final bookmark = Bookmark(
        itemId: const ItemId('item-1'),
        time: const Duration(seconds: 42),
        title: 'Mark',
        createdAt: DateTime.utc(2026),
      );
      check('bookmarks', () => backend.bookmarks.all());
      check(
        'bookmark_create',
        () => backend.bookmarks.create(
          bookmark.itemId,
          bookmark.time,
          bookmark.title,
        ),
      );
      check(
        'bookmark_rename',
        () => backend.bookmarks.rename(bookmark, 'Renamed'),
      );
      done('bookmark_delete', () => backend.bookmarks.delete(bookmark));

      // Collection and playlist writes.
      CollectionId collection() => CollectionId(id('collection'));
      PlaylistId playlist() => PlaylistId(id('playlist'));
      check(
        'collection_create',
        () => backend.collections.create(
          books(),
          'New',
          description: 'About',
          items: [ItemId(id('item__book_chapters'))],
        ),
      );
      check(
        'collection_add',
        () => backend.collections.addItem(
          collection(),
          ItemId(id('item__book_multifile')),
        ),
      );
      check(
        'collection_remove',
        () => backend.collections.removeItem(
          collection(),
          ItemId(id('item__book_multifile')),
        ),
      );
      done('collection_delete', () => backend.collections.delete(collection()));
      check(
        'playlist_create',
        () => backend.playlists.create(podcasts(), 'New', description: 'About'),
      );
      check(
        'playlist_add_episode',
        () => backend.playlists.addItem(
          playlist(),
          ItemId(id('item__podcast')),
          episode: episode(),
        ),
      );
      check(
        'playlist_remove_episode',
        () => backend.playlists.removeItem(
          playlist(),
          ItemId(id('item__podcast')),
          episode: episode(),
        ),
      );
      done('playlist_delete', () => backend.playlists.delete(playlist()));

      // Podcasts, ebooks, admin.
      check(
        'podcast_check_new',
        () => backend.podcasts.checkNewEpisodes(ItemId(id('item__podcast'))),
      );
      check(
        'ebook_file',
        () => backend.ebooks.file(ItemId(id('item__book_chapters'))),
      );
      done('scan_library', () => backend.admin.scanLibrary(books()));
    });
  }
}
