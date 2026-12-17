import '../json/readers.dart';
import '../views/library.dart';
import '../views/lists.dart';
import 'client.dart';
import 'requests.dart';

final class LibrariesArea extends Area {
  const LibrariesArea(super.client);

  Future<List<Library>> all() async => (await client.object(
    'GET',
    'api/libraries',
    label: 'libraries',
  )).list('libraries', Library.new);

  Future<LibraryResponse> get(String id, {bool filterData = false}) async =>
      LibraryResponse(
        await client.object(
          'GET',
          'api/libraries/$id',
          label: 'library',
          query: {if (filterData) 'include': 'filterdata'},
        ),
      );

  /// Read results with `LibraryItem.new`.
  Future<Page> items(
    String id, [
    ItemsQuery query = const ItemsQuery(),
  ]) async => Page(
    await client.object(
      'GET',
      'api/libraries/$id/items',
      label: 'library items',
      query: query.toQuery(),
    ),
  );

  Future<List<Shelf>> personalized(String id) => client.array(
    'api/libraries/$id/personalized',
    label: 'personalized',
    read: Shelf.new,
  );

  Future<FilterData> filterData(String id) async => FilterData(
    await client.object(
      'GET',
      'api/libraries/$id/filterdata',
      label: 'filter data',
    ),
  );

  Future<SearchResponse> search(String id, String q, {int? limit}) async =>
      SearchResponse(
        await client.object(
          'GET',
          'api/libraries/$id/search',
          label: 'search',
          query: {'q': q, 'limit': ?limit?.toString()},
        ),
      );

  /// Read results with `Series.new`.
  Future<Page> series(String id, {int? page, int? limit}) async => Page(
    await client.object(
      'GET',
      'api/libraries/$id/series',
      label: 'series list',
      query: {'limit': ?limit?.toString(), 'page': ?page?.toString()},
    ),
  );

  Future<List<Author>> authors(String id) async => (await client.object(
    'GET',
    'api/libraries/$id/authors',
    label: 'authors',
  )).list('authors', Author.new);

  Future<List<Narrator>> narrators(String id) async => (await client.object(
    'GET',
    'api/libraries/$id/narrators',
    label: 'narrators',
  )).list('narrators', Narrator.new);

  /// Read results with `Collection.new`.
  Future<Page> collections(String id) async => Page(
    await client.object(
      'GET',
      'api/libraries/$id/collections',
      label: 'collections',
    ),
  );

  /// The signed-in user's playlists; read results with `Playlist.new`.
  Future<Page> playlists(String id) async => Page(
    await client.object(
      'GET',
      'api/libraries/$id/playlists',
      label: 'playlists',
    ),
  );

  /// Starts a scan; needs an admin.
  Future<void> scan(String id) => client.send('POST', 'api/libraries/$id/scan');
}
