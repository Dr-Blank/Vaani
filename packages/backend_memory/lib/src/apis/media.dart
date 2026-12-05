part of '../memory_backend.dart';

final class _Podcasts implements PodcastApi {
  _Podcasts(this._b);
  final MemoryBackend _b;

  PodcastDetail _podcast(ItemId id) => switch (_b._item(id)) {
    final PodcastDetail podcast => podcast,
    BookDetail() => throw NotFoundException('${id.value} is not a podcast'),
  };

  /// Memory has no feeds, so nothing is ever new.
  @override
  Future<List<Episode>> checkNewEpisodes(ItemId podcast) => _b._call(() {
    _podcast(podcast);
    return const [];
  });

  @override
  Future<void> downloadEpisodes(ItemId podcast, List<Episode> episodes) =>
      _b._call(() {
        _b._needAdmin();
        _podcast(podcast);
      });
}

final class _Ebooks implements EbookApi {
  _Ebooks(this._b);
  final MemoryBackend _b;

  @override
  Future<DownloadFile> file(ItemId item) => _b._call(() {
    if (_b._item(item) case BookDetail(:final ebook?)) {
      return DownloadFile(
        uri: Uri(scheme: 'memory', path: '${item.value}/ebook'),
        relativePath: ebook.fileName ?? 'ebook.${ebook.format}',
        size: ebook.size,
      );
    }
    throw NotFoundException('no ebook in ${item.value}');
  });
}
