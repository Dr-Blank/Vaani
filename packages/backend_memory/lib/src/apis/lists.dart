part of '../memory_backend.dart';

final class _Bookmarks implements BookmarkApi {
  _Bookmarks(this._b);
  final MemoryBackend _b;

  int _index(Bookmark bookmark) {
    final i = _b._bookmarks.indexWhere(
      (b) => b.itemId == bookmark.itemId && b.time == bookmark.time,
    );
    if (i < 0) throw NotFoundException('bookmark at ${bookmark.time}');
    return i;
  }

  @override
  Future<List<Bookmark>> all() => _b._call(() => [..._b._bookmarks]);

  @override
  Future<Bookmark> create(ItemId item, Duration time, String title) =>
      _b._call(() {
        _b._item(item);
        // As on ABS: a second bookmark at the same time renames the first.
        final i = _b._bookmarks.indexWhere(
          (b) => b.itemId == item && b.time == time,
        );
        if (i >= 0) {
          return _b._bookmarks[i] = _b._bookmarks[i].copyWith(title: title);
        }
        final bookmark = Bookmark(
          itemId: item,
          time: time,
          title: title,
          createdAt: _b._now(),
        );
        _b._bookmarks.add(bookmark);
        return bookmark;
      });

  @override
  Future<Bookmark> rename(Bookmark bookmark, String title) => _b._call(() {
    final i = _index(bookmark);
    return _b._bookmarks[i] = _b._bookmarks[i].copyWith(title: title);
  });

  @override
  Future<void> delete(Bookmark bookmark) =>
      _b._call(() => _b._bookmarks.removeAt(_index(bookmark)));
}

final class _Collections implements CollectionApi {
  _Collections(this._b);
  final MemoryBackend _b;

  Collection _get(CollectionId id) {
    final collection = _b._collections[id];
    if (collection == null || !_b._canOpen(collection.libraryId)) {
      throw NotFoundException('collection ${id.value}');
    }
    return collection;
  }

  Collection _put(Collection collection) => _b._collections[collection.id] =
      collection.copyWith(updatedAt: _b._now());

  @override
  Future<List<Collection>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return [
      for (final c in _b._collections.values)
        if (c.libraryId == library) c,
    ];
  });

  @override
  Future<Collection> get(CollectionId id) => _b._call(() => _get(id));

  @override
  Future<Collection> create(
    LibraryId library,
    String name, {
    String? description,
    List<ItemId> items = const [],
  }) => _b._call(() {
    _b._library(library);
    return _put(
      Collection(
        id: CollectionId(
          _b._newId(
            'col',
            (id) => _b._collections.containsKey(CollectionId(id)),
          ),
        ),
        libraryId: library,
        name: name,
        description: description,
        items: [
          for (final id in items.toSet()) _b._summary(_b._itemIn(library, id)),
        ],
      ),
    );
  });

  @override
  Future<Collection> addItem(CollectionId id, ItemId item) => _b._call(() {
    final collection = _get(id);
    if (collection.items.any((i) => i.id == item)) return collection;
    return _put(
      collection.copyWith(
        items: [
          ...collection.items,
          _b._summary(_b._itemIn(collection.libraryId, item)),
        ],
      ),
    );
  });

  @override
  Future<Collection> removeItem(CollectionId id, ItemId item) => _b._call(() {
    final collection = _get(id);
    return _put(
      collection.copyWith(
        items: [
          for (final i in collection.items)
            if (i.id != item) i,
        ],
      ),
    );
  });

  @override
  Future<void> delete(CollectionId id) =>
      _b._call(() => _b._collections.remove(_get(id).id));
}

final class _Playlists implements PlaylistApi {
  _Playlists(this._b);
  final MemoryBackend _b;

  Playlist _get(PlaylistId id) {
    final playlist = _b._playlists[id];
    if (playlist == null || !_b._canOpen(playlist.libraryId)) {
      throw NotFoundException('playlist ${id.value}');
    }
    return playlist;
  }

  Playlist _put(Playlist playlist) =>
      _b._playlists[playlist.id] = playlist.copyWith(updatedAt: _b._now());

  @override
  Future<List<Playlist>> list(LibraryId library) => _b._call(() {
    _b._library(library);
    return [
      for (final p in _b._playlists.values)
        if (p.libraryId == library) p,
    ];
  });

  @override
  Future<Playlist> get(PlaylistId id) => _b._call(() => _get(id));

  @override
  Future<Playlist> create(
    LibraryId library,
    String name, {
    String? description,
  }) => _b._call(() {
    _b._library(library);
    return _put(
      Playlist(
        id: PlaylistId(
          _b._newId('pl', (id) => _b._playlists.containsKey(PlaylistId(id))),
        ),
        libraryId: library,
        name: name,
        description: description,
      ),
    );
  });

  @override
  Future<Playlist> addItem(PlaylistId id, ItemId item, {EpisodeId? episode}) =>
      _b._call(() {
        final playlist = _get(id);
        final detail = _b._itemIn(playlist.libraryId, item);
        final ep = switch ((detail, episode)) {
          (final PodcastDetail podcast, final EpisodeId e) => _b._episode(
            podcast,
            e,
          ),
          _ => null,
        };
        final entry = PlaylistEntry(item: _b._summary(detail), episode: ep);
        return _put(playlist.copyWith(entries: [...playlist.entries, entry]));
      });

  @override
  Future<Playlist> removeItem(
    PlaylistId id,
    ItemId item, {
    EpisodeId? episode,
  }) => _b._call(() {
    final playlist = _get(id);
    return _put(
      playlist.copyWith(
        entries: [
          for (final e in playlist.entries)
            if (e.item.id != item || e.episode?.id != episode) e,
        ],
      ),
    );
  });

  @override
  Future<void> delete(PlaylistId id) =>
      _b._call(() => _b._playlists.remove(_get(id).id));
}
