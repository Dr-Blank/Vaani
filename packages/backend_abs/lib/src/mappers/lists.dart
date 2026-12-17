import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';

Collection mapCollection(AbsUrls urls, abs.Collection collection) => Collection(
  id: CollectionId(collection.id),
  libraryId: LibraryId(collection.libraryId),
  name: collection.name,
  description: nonEmpty(collection.description),
  items: mapItemSummaries(urls, collection.books),
  updatedAt: utc(collection.lastUpdate),
);

Playlist mapPlaylist(AbsUrls urls, abs.Playlist playlist) => Playlist(
  id: PlaylistId(playlist.id),
  libraryId: LibraryId(playlist.libraryId),
  name: playlist.name,
  description: nonEmpty(playlist.description),
  entries: [
    // Only expanded entries carry the item; ABS always sends them expanded.
    for (final entry in playlist.items)
      if (entry.libraryItem case final item?)
        if (mapItemSummary(urls, item) case final summary?)
          PlaylistEntry(
            item: summary,
            episode: switch (entry.episode) {
              final episode? => mapEpisode(episode),
              null => null,
            },
          ),
  ],
  updatedAt: utc(playlist.lastUpdate),
);

Bookmark mapBookmark(abs.AudioBookmark bookmark) => Bookmark(
  itemId: ItemId(bookmark.libraryItemId),
  time: bookmark.time,
  title: bookmark.title,
  createdAt: utc(bookmark.createdAt),
);
