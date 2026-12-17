import 'package:logging/logging.dart';
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'progress.dart';

final _logger = Logger('AbsBackend');

/// Null for an item of a media type this app does not know; lists drop it.
ItemSummary? mapItemSummary(
  AbsUrls urls,
  abs.LibraryItem item, {
  abs.MediaProgress? progress,
}) {
  final media = item.media;
  final cover = media.coverPath == null ? null : urls.itemCover(item.id);
  final progressJson = progress ?? item.userMediaProgress;
  final id = ItemId(item.id);
  final libraryId = LibraryId(item.libraryId);
  final addedAt = utc(item.addedAt);
  final updatedAt = utc(item.updatedAt);

  switch (item.mediaType) {
    case abs.MediaType.unknown:
      _logger.warning('Skipping item ${item.id}: unknown media type');
      return null;
    case abs.MediaType.podcast:
      final meta = media.metadata;
      return PodcastSummary(
        id: id,
        libraryId: libraryId,
        title: meta.title ?? '',
        sortTitle: nonEmpty(meta.titleIgnorePrefix),
        authors: [
          if (nonEmpty(meta.author) case final name?) AuthorRef(name: name),
        ],
        cover: cover,
        addedAt: addedAt,
        updatedAt: updatedAt,
        genres: meta.genres,
        tags: media.tags,
        explicit: meta.explicit,
        // Minified podcasts count their episodes; others list them.
        numEpisodes: media.numEpisodes ?? media.episodes.length,
      );
    case abs.MediaType.book:
      final meta = mapBookMeta(media.metadata);
      return BookSummary(
        id: id,
        libraryId: libraryId,
        title: meta.title,
        subtitle: meta.subtitle,
        sortTitle: meta.sortTitle,
        authors: meta.authors,
        narrators: meta.narrators,
        series: meta.series,
        cover: cover,
        // Full books carry no total; their audio files add up to it.
        duration:
            media.duration ??
            _playable(
              media.audioFiles,
            ).fold<Duration>(Duration.zero, (sum, file) => sum + file.duration),
        addedAt: addedAt,
        updatedAt: updatedAt,
        genres: meta.genres,
        tags: media.tags,
        explicit: meta.explicit,
        hasEbook: media.ebookFormat != null || media.ebookFile != null,
        collapsedSeries: switch (item.collapsedSeries) {
          final series? => CollapsedSeries(
            id: SeriesId(series.id),
            name: series.name,
            numBooks: series.numBooks,
          ),
          null => null,
        },
        progress: progressJson == null ? null : mapProgress(progressJson),
      );
  }
}

/// Items of known media types and with ids, in order.
List<ItemSummary> mapItemSummaries(
  AbsUrls urls,
  Iterable<abs.LibraryItem> items,
) => mapEach(items, (item) => mapItemSummary(urls, item));

ItemDetail mapItemDetail(AbsUrls urls, abs.LibraryItem item) {
  final summary = mapItemSummary(urls, item);
  final files = [
    for (final file in item.libraryFiles)
      LibraryFile(
        fileName: file.metadata.filename,
        fileType: file.fileType,
        size: file.metadata.size,
      ),
  ];
  final media = item.media;

  switch (summary) {
    case null:
      throw ServerException(
        status: 200,
        message: 'item ${item.id} has an unknown media type',
      );
    case PodcastSummary():
      final meta = media.metadata;
      return PodcastDetail(
        podcast: summary,
        description: nonEmpty(meta.description),
        language: nonEmpty(meta.language),
        feedUrl: _uri(meta.feedUrl),
        autoDownload: media.autoDownloadEpisodes,
        episodes: [for (final episode in media.episodes) mapEpisode(episode)],
        files: files,
      );
    case BookSummary():
      final meta = mapBookMeta(media.metadata);
      final ebook = media.ebookFile;
      return BookDetail(
        book: summary,
        description: nonEmpty(meta.description),
        publisher: nonEmpty(meta.publisher),
        publishedYear: nonEmpty(meta.publishedYear),
        publishedDate: parseUtc(meta.publishedDate),
        language: nonEmpty(meta.language),
        isbn: nonEmpty(meta.isbn),
        asin: nonEmpty(meta.asin),
        abridged: meta.abridged,
        chapters: [for (final chapter in media.chapters) mapChapter(chapter)],
        // Expanded books list their tracks; full books only audio files.
        tracks: media.raw['tracks'] is List
            ? _expandedTracks(media.tracks, media.audioFiles)
            : _tracksFromFiles(media.audioFiles),
        ebook: ebook == null
            ? null
            : EbookFile(
                format: ebook.ebookFormat,
                size: ebook.metadata.size,
                fileName: ebook.metadata.filename,
              ),
        files: files,
      );
  }
}

Uri? _uri(String? text) => switch (nonEmpty(text)) {
  final text? => Uri.tryParse(text),
  null => null,
};

Episode mapEpisode(abs.PodcastEpisode episode) {
  final file = episode.audioFile;
  // Expanded episodes (with a track) carry their duration; others only
  // through their audio file.
  final duration = episode.audioTrack != null
      ? episode.duration
      : file?.duration;
  return Episode(
    id: EpisodeId(episode.id),
    itemId: ItemId(episode.libraryItemId),
    title: episode.title,
    subtitle: nonEmpty(episode.subtitle),
    season: nonEmpty(episode.season),
    episode: nonEmpty(episode.episode),
    type: EpisodeType.values.asNameMap()[episode.episodeType],
    publishedAt: utcOrNull(episode.publishedAt),
    duration: duration,
    description: nonEmpty(episode.description),
    track: file == null
        ? null
        : TrackInfo(
            index: 1,
            startOffset: Duration.zero,
            duration: duration ?? file.duration,
            mimeType: file.mimeType,
            codec: nonEmpty(file.codec),
            size: file.metadata.size,
            fileName: file.metadata.filename,
          ),
  );
}

/// An episode in the feed but not on the server. It has no server id yet, so
/// its enclosure URL stands in.
Episode mapFeedEpisode(ItemId podcast, abs.PodcastEpisode episode) => Episode(
  id: feedEpisodeId(episode),
  itemId: podcast,
  title: episode.title,
  subtitle: nonEmpty(episode.subtitle),
  season: nonEmpty(episode.season),
  episode: nonEmpty(episode.episode),
  type: EpisodeType.values.asNameMap()[episode.episodeType],
  publishedAt: utcOrNull(episode.publishedAt),
  description: nonEmpty(episode.description),
);

EpisodeId feedEpisodeId(abs.PodcastEpisode episode) =>
    EpisodeId(episode.enclosure?.url ?? '');

Chapter mapChapter(abs.Chapter chapter) => Chapter(
  index: chapter.id,
  start: chapter.start,
  end: chapter.end,
  title: chapter.title,
);

/// A session or expanded item track; its [codec] is only on the audio file.
TrackInfo mapAudioTrack(abs.AudioTrack track, {String? codec}) => TrackInfo(
  index: track.index,
  startOffset: track.startOffset,
  duration: track.duration,
  mimeType: track.mimeType,
  codec: nonEmpty(codec),
  size: track.metadata?.size,
  fileName: track.metadata?.filename,
);

Iterable<abs.AudioFile> _playable(List<abs.AudioFile> files) =>
    files.where((file) => !file.exclude);

/// A track and its audio file share the index.
List<TrackInfo> _expandedTracks(
  List<abs.AudioTrack> tracks,
  List<abs.AudioFile> files,
) {
  final codecs = {for (final file in files) file.index: file.codec};
  return [
    for (final track in tracks)
      mapAudioTrack(track, codec: codecs[track.index]),
  ];
}

List<TrackInfo> _tracksFromFiles(List<abs.AudioFile> files) {
  final playable = _playable(files).toList()
    ..sort((a, b) => a.index.compareTo(b.index));
  final tracks = <TrackInfo>[];
  var offset = Duration.zero;
  for (final file in playable) {
    tracks.add(
      TrackInfo(
        index: file.index,
        startOffset: offset,
        duration: file.duration,
        mimeType: file.mimeType,
        codec: nonEmpty(file.codec),
        size: file.metadata.size,
        fileName: file.metadata.filename,
      ),
    );
    offset += file.duration;
  }
  return tracks;
}

/// Book metadata in one shape, whichever payload it came from.
typedef BookMeta = ({
  String title,
  String? subtitle,
  String? sortTitle,
  List<AuthorRef> authors,
  List<String> narrators,
  List<SeriesRef> series,
  List<String> genres,
  bool explicit,
  String? description,
  String? publisher,
  String? publishedYear,
  String? publishedDate,
  String? language,
  String? isbn,
  String? asin,
  bool abridged,
});

BookMeta mapBookMeta(abs.Metadata meta) {
  // Minified payloads have no author list: they join names into one string
  // and drop ids.
  final minified = !meta.raw.containsKey('authors');
  final series = meta.seriesIsFilter
      ? [for (final s in meta.series) mapSeriesRef(s)]
      : minified
      ? _joinedSeries(meta.seriesName)
      : [for (final s in meta.series) mapSeriesRef(s)];
  return (
    title: meta.title ?? '',
    subtitle: nonEmpty(meta.subtitle),
    sortTitle: nonEmpty(meta.titleIgnorePrefix),
    authors: minified
        ? [
            for (final name in splitNames(meta.authorName))
              AuthorRef(name: name),
          ]
        : [
            for (final author in meta.authors)
              AuthorRef(id: AuthorId(author.id), name: author.name),
          ],
    narrators: minified ? splitNames(meta.narratorName) : meta.narrators,
    series: series,
    genres: meta.genres,
    explicit: meta.explicit,
    description: meta.description,
    publisher: meta.publisher,
    publishedYear: meta.publishedYear,
    publishedDate: meta.publishedDate,
    language: meta.language,
    isbn: meta.isbn,
    asin: meta.asin,
    // Only full and expanded books say whether they are abridged.
    abridged: !minified && !meta.seriesIsFilter && (meta.abridged ?? false),
  );
}

SeriesRef mapSeriesRef(abs.ItemSeries series) => SeriesRef(
  id: SeriesId(series.id),
  name: series.name,
  sequence: nonEmpty(series.sequence),
);

/// `"Name #1, Other"` as ABS joins series in minified payloads.
List<SeriesRef> _joinedSeries(String? joined) => [
  for (final part in splitNames(joined))
    switch (part.lastIndexOf(' #')) {
      -1 => SeriesRef(name: part),
      final at => SeriesRef(
        name: part.substring(0, at),
        sequence: nonEmpty(part.substring(at + 2)),
      ),
    },
];
