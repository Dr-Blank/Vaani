import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'item.dart';

Collection mapCollection(AbsUrls urls, abs.Collection collection) => Collection(
  id: CollectionId(collection.id),
  libraryId: LibraryId(collection.libraryId),
  name: collection.name,
  description: nonEmpty(collection.description),
  items: [for (final item in collection.books) mapItemSummary(urls, item)],
  updatedAt: utc(collection.lastUpdate),
);

Playlist mapPlaylist(AbsUrls urls, abs.Playlist playlist) => Playlist(
  id: PlaylistId(playlist.id),
  libraryId: LibraryId(playlist.libraryId),
  name: playlist.name,
  description: nonEmpty(playlist.description),
  entries: [
    // Only expanded entries carry the item; ABS always sends them expanded.
    for (final entry in playlist.items.whereType<abs.PlaylistItemExpanded>())
      PlaylistEntry(
        item: mapItemSummary(urls, entry.libraryItem),
        episode: entry.episode == null ? null : mapEpisode(entry.episode!),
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
