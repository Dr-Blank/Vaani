import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';
import 'progress.dart';

ItemSummary mapItemSummary(
  AbsUrls urls,
  abs.LibraryItem item, {
  abs.MediaProgress? progress,
}) {
  final media = item.media;
  final cover = media.coverPath == null ? null : urls.itemCover(item.id);
  final progressJson = progress ?? _embeddedProgress(item);
  final common = (
    id: ItemId(item.id),
    libraryId: LibraryId(item.libraryId),
    addedAt: utc(item.addedAt),
    updatedAt: utc(item.updatedAt),
  );

  if (item.mediaType == abs.MediaType.podcast) {
    final meta = _podcastMeta(media.metadata);
    return PodcastSummary(
      id: common.id,
      libraryId: common.libraryId,
      title: meta.title,
      sortTitle: meta.sortTitle,
      authors: [if (meta.author case final name?) AuthorRef(name: name)],
      cover: cover,
      addedAt: common.addedAt,
      updatedAt: common.updatedAt,
      genres: media.metadata.genres,
      tags: media.tags,
      explicit: media.metadata.explicit,
      numEpisodes: switch (media) {
        abs.PodcastMinified(:final numEpisodes) => numEpisodes,
        abs.Podcast(:final episodes) ||
        abs.PodcastExpanded(:final episodes) => episodes.length,
        _ => 0,
      },
    );
  }

  final meta = mapBookMeta(media.metadata);
  return BookSummary(
    id: common.id,
    libraryId: common.libraryId,
    title: meta.title,
    subtitle: meta.subtitle,
    sortTitle: meta.sortTitle,
    authors: meta.authors,
    narrators: meta.narrators,
    series: meta.series,
    cover: cover,
    duration: switch (media) {
      abs.BookMinified(:final duration) ||
      abs.BookExpanded(:final duration) => duration,
      abs.Book(:final audioFiles) =>
        audioFiles
            .where((file) => !file.exclude)
            .fold<Duration>(Duration.zero, (sum, file) => sum + file.duration),
      _ => null,
    },
    addedAt: common.addedAt,
    updatedAt: common.updatedAt,
    genres: meta.genres,
    tags: media.tags,
    explicit: meta.explicit,
    hasEbook: switch (media) {
      abs.BookMinified(:final ebookFormat) => ebookFormat != null,
      abs.Book(:final ebookFile) ||
      abs.BookExpanded(:final ebookFile) => ebookFile != null,
      _ => false,
    },
    collapsedSeries: _collapsedSeries(item),
    progress: progressJson == null ? null : mapProgress(progressJson),
  );
}

ItemDetail mapItemDetail(AbsUrls urls, abs.LibraryItem item) {
  final summary = mapItemSummary(urls, item);
  final files = [
    for (final file
        in item.mapOrNull(
              (item) => item.libraryFiles,
              expanded: (item) => item.libraryFiles,
            ) ??
            const <abs.LibraryFile>[])
      LibraryFile(
        fileName: file.metadata.filename,
        fileType: file.fileType.name,
        size: file.metadata.size,
      ),
  ];
  final media = item.media;

  switch (summary) {
    case PodcastSummary():
      final meta = media.metadata;
      return PodcastDetail(
        podcast: summary,
        description: nonEmpty(meta.description),
        language: nonEmpty(meta.language),
        feedUrl: switch (meta) {
          abs.PodcastMetadata(:final feedUrl) ||
          abs.PodcastMetadataExpanded(:final feedUrl) => feedUrl,
          _ => null,
        },
        autoDownload: switch (media) {
          abs.Podcast(:final autoDownloadEpisodes) ||
          abs.PodcastExpanded(:final autoDownloadEpisodes) ||
          abs.PodcastMinified(
            :final autoDownloadEpisodes,
          ) => autoDownloadEpisodes,
          _ => false,
        },
        episodes: switch (media) {
          abs.Podcast(:final episodes) ||
          abs.PodcastExpanded(
            :final episodes,
          ) => [for (final episode in episodes) mapEpisode(episode)],
          _ => const [],
        },
        files: files,
      );
    case BookSummary():
      final meta = mapBookMeta(media.metadata);
      final (chapters, tracks, ebook) = switch (media) {
        abs.BookExpanded(
          :final chapters,
          :final tracks,
          :final audioFiles,
          :final ebookFile,
        ) =>
          (chapters, _expandedTracks(tracks, audioFiles), ebookFile),
        abs.Book(:final chapters, :final audioFiles, :final ebookFile) => (
          chapters,
          _tracksFromFiles(audioFiles),
          ebookFile,
        ),
        _ => (const <abs.BookChapter>[], const <TrackInfo>[], null),
      };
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
        chapters: [for (final chapter in chapters) mapChapter(chapter)],
        tracks: tracks,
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

Episode mapEpisode(abs.PodcastEpisode episode) {
  final file = episode.audioFile;
  final duration = switch (episode) {
    abs.PodcastEpisodeExpanded(:final duration) => duration,
    _ => file.duration,
  };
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
    track: TrackInfo(
      index: 1,
      startOffset: Duration.zero,
      duration: duration,
      mimeType: file.mimeType,
      codec: nonEmpty(file.codec),
      size: file.metadata.size,
      fileName: file.metadata.filename,
    ),
  );
}

/// An episode in the feed but not on the server. It has no server id yet, so
/// its enclosure URL stands in.
Episode mapFeedEpisode(ItemId podcast, abs.PodcastFeedEpisode episode) =>
    Episode(
      id: feedEpisodeId(episode),
      itemId: podcast,
      title: episode.title,
      subtitle: nonEmpty(episode.subtitle),
      season: nonEmpty(episode.season),
      episode: nonEmpty(episode.episode),
      type: EpisodeType.values.asNameMap()[episode.episodeType],
      publishedAt: utc(episode.publishedAt),
      description: nonEmpty(episode.description),
    );

EpisodeId feedEpisodeId(abs.PodcastFeedEpisode episode) =>
    EpisodeId('${episode.enclosure.url}');

Chapter mapChapter(abs.BookChapter chapter) => Chapter(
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
  final playable = files.where((file) => !file.exclude).toList()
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

abs.MediaProgress? _embeddedProgress(abs.LibraryItem item) =>
    item.mapOrNull(null, expanded: (item) => item.userMediaProgress);

CollapsedSeries? _collapsedSeries(abs.LibraryItem item) {
  final series = item.mapOrNull(
    (item) => item.collapsedSeries,
    minified: (item) => item.collapsedSeries,
  );
  if (series is! abs.SeriesNumBooks) return null;
  return CollapsedSeries(
    id: SeriesId(series.id),
    name: series.name,
    numBooks: series.numBooks,
  );
}

/// Book metadata in one shape, whichever payload variant it came from.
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

BookMeta mapBookMeta(abs.MediaMetadata meta) {
  // Minified payloads join names into one string and drop ids.
  List<AuthorRef> joinedAuthors(String? names) => [
    for (final name in splitNames(names)) AuthorRef(name: name),
  ];
  List<AuthorRef> authorRefs(List<abs.Author> authors) => [
    for (final author in authors)
      AuthorRef(id: AuthorId(author.id), name: author.name),
  ];

  final (
    String? subtitle,
    String? sortTitle,
    List<AuthorRef> authors,
    List<String> narrators,
    List<SeriesRef> series,
    String? publisher,
    String? publishedYear,
    String? publishedDate,
    String? isbn,
    String? asin,
    bool abridged,
  ) = switch (meta) {
    abs.BookMetadata m => (
      m.subtitle,
      null,
      authorRefs(m.authors),
      m.narrators,
      [for (final s in m.series) mapSeriesRef(s)],
      m.publisher,
      m.publishedYear,
      m.publishedDate,
      m.isbn,
      m.asin,
      m.abridged ?? false,
    ),
    abs.BookMetadataExpanded m => (
      m.subtitle,
      m.titleIgnorePrefix,
      authorRefs(m.authors),
      m.narrators,
      [for (final s in m.series) mapSeriesRef(s)],
      m.publisher,
      m.publishedYear,
      m.publishedDate,
      m.isbn,
      m.asin,
      m.abridged ?? false,
    ),
    abs.BookMetadataSeriesFilter m => (
      m.subtitle,
      null,
      authorRefs(m.authors),
      m.narrators,
      [mapSeriesRef(m.seriesSequence)],
      m.publisher,
      m.publishedYear,
      m.publishedDate,
      m.isbn,
      m.asin,
      false,
    ),
    abs.BookMetadataMinified m => (
      m.subtitle,
      m.titleIgnorePrefix,
      joinedAuthors(m.authorName),
      splitNames(m.narratorName),
      m.seriesSequence == null
          ? _joinedSeries(m.seriesName)
          : [mapSeriesRef(m.seriesSequence!)],
      m.publisher,
      m.publishedYear,
      m.publishedDate,
      m.isbn,
      m.asin,
      false,
    ),
    abs.BookMetadataMinifiedSeriesFilter m => (
      m.subtitle,
      m.titleIgnorePrefix,
      joinedAuthors(m.authorName),
      splitNames(m.narratorName),
      [mapSeriesRef(m.seriesSequence)],
      m.publisher,
      m.publishedYear,
      m.publishedDate,
      m.isbn,
      m.asin,
      false,
    ),
    _ => (
      null,
      null,
      const <AuthorRef>[],
      const <String>[],
      const <SeriesRef>[],
      null,
      null,
      null,
      null,
      null,
      false,
    ),
  };

  return (
    title: meta.title ?? '',
    subtitle: nonEmpty(subtitle),
    sortTitle: nonEmpty(sortTitle),
    authors: authors,
    narrators: narrators,
    series: series,
    genres: meta.genres,
    explicit: meta.explicit,
    description: meta.description,
    publisher: publisher,
    publishedYear: publishedYear,
    publishedDate: publishedDate,
    language: meta.language,
    isbn: isbn,
    asin: asin,
    abridged: abridged,
  );
}

SeriesRef mapSeriesRef(abs.Series series) => SeriesRef(
  id: SeriesId(series.id),
  name: series.name,
  sequence: switch (series) {
    abs.SeriesSequence(:final sequence) => nonEmpty(sequence),
    _ => null,
  },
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

({String title, String? sortTitle, String? author}) _podcastMeta(
  abs.MediaMetadata meta,
) => switch (meta) {
  abs.PodcastMetadata m => (
    title: m.title ?? '',
    sortTitle: null,
    author: nonEmpty(m.author),
  ),
  abs.PodcastMetadataExpanded m => (
    title: m.title ?? '',
    sortTitle: nonEmpty(m.titleIgnorePrefix),
    author: nonEmpty(m.author),
  ),
  _ => (title: meta.title ?? '', sortTitle: null, author: null),
};
