import 'package:vaani_domain/vaani_domain.dart';

/// What plays when the user plays a book, or one episode of a podcast.
typedef PlayableMedia = ({
  String title,
  List<TrackInfo> tracks,
  List<Chapter> chapters,
  Duration duration,
});

extension ItemMedia on ItemDetail {
  /// The book's media, or [episode]'s for a podcast. A podcast without a
  /// known episode has no tracks.
  PlayableMedia media(EpisodeId? episode) => switch (this) {
    BookDetail(:final book, :final tracks, :final chapters) => (
      title: book.title,
      tracks: tracks,
      chapters: chapters,
      duration:
          book.duration ??
          tracks.fold(Duration.zero, (sum, t) => sum + t.duration),
    ),
    PodcastDetail(:final podcast, :final episodes) => switch (episodes
        .where((e) => e.id == episode)
        .firstOrNull) {
      final e? => (
        title: e.title,
        tracks: [?e.track],
        chapters: e.chapters,
        duration: e.duration ?? e.track?.duration ?? Duration.zero,
      ),
      null => (
        title: podcast.title,
        tracks: const [],
        chapters: const [],
        duration: Duration.zero,
      ),
    },
  };
}
