import '../views/lists.dart';
import 'client.dart';

final class AuthorsArea extends Area {
  const AuthorsArea(super.client);

  /// [include] lists extras: `items`, `series`.
  Future<Author> get(String id, {List<String> include = const []}) async =>
      Author(
        await client.object(
          'GET',
          'api/authors/$id',
          label: 'author',
          query: {if (include.isNotEmpty) 'include': include.join(',')},
        ),
      );
}

final class SeriesArea extends Area {
  const SeriesArea(super.client);

  Future<Series> get(String id) async =>
      Series(await client.object('GET', 'api/series/$id', label: 'series'));
}

final class CollectionsArea extends Area {
  const CollectionsArea(super.client);

  Future<Collection> get(String id) async => Collection(
    await client.object('GET', 'api/collections/$id', label: 'collection'),
  );

  Future<Collection> create({
    required String libraryId,
    required String name,
    String? description,
    List<String> books = const [],
  }) async => Collection(
    await client.object(
      'POST',
      'api/collections',
      label: 'collection',
      body: {
        'libraryId': libraryId,
        'name': name,
        'description': ?description,
        'books': books,
      },
    ),
  );

  Future<Collection> addBook(String id, String itemId) async => Collection(
    await client.object(
      'POST',
      'api/collections/$id/book',
      label: 'collection',
      body: {'id': itemId},
    ),
  );

  Future<Collection> removeBook(String id, String itemId) async => Collection(
    await client.object(
      'DELETE',
      'api/collections/$id/book/$itemId',
      label: 'collection',
    ),
  );

  Future<void> delete(String id) =>
      client.send('DELETE', 'api/collections/$id');
}

final class PlaylistsArea extends Area {
  const PlaylistsArea(super.client);

  Future<Playlist> get(String id) async => Playlist(
    await client.object('GET', 'api/playlists/$id', label: 'playlist'),
  );

  Future<Playlist> create({
    required String libraryId,
    required String name,
    String? description,
  }) async => Playlist(
    await client.object(
      'POST',
      'api/playlists',
      label: 'playlist',
      body: {'libraryId': libraryId, 'name': name, 'description': ?description},
    ),
  );

  Future<Playlist> addItem(
    String id,
    String itemId, {
    String? episodeId,
  }) async => Playlist(
    await client.object(
      'POST',
      'api/playlists/$id/item',
      label: 'playlist',
      body: {'libraryItemId': itemId, 'episodeId': ?episodeId},
    ),
  );

  Future<Playlist> removeItem(
    String id,
    String itemId, {
    String? episodeId,
  }) async => Playlist(
    await client.object(
      'DELETE',
      episodeId == null
          ? 'api/playlists/$id/item/$itemId'
          : 'api/playlists/$id/item/$itemId/$episodeId',
      label: 'playlist',
    ),
  );

  Future<void> delete(String id) => client.send('DELETE', 'api/playlists/$id');
}
