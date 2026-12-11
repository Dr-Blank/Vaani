import 'package:vaani/data/models/item_media.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// What the player has loaded: an item and the session it plays in.
class NowPlaying {
  const NowPlaying({required this.item, required this.session});

  final ItemDetail item;
  final PlaybackSession session;

  ItemId get itemId => item.summary.id;
  EpisodeId? get episodeId => session.episodeId;
  ItemSummary get summary => item.summary;
  PlayableMedia get media => item.media(session.episodeId);
  Duration get duration => media.duration;
  String get title => media.title;
  String get authorName => summary.authors.map((a) => a.name).join(', ');

  /// The session's chapters; the server may know better ones than the
  /// cached item.
  List<Chapter> get chapters =>
      session.chapters.isNotEmpty ? session.chapters : media.chapters;

  /// The chapter at [position]: the last one started by then, so a gap
  /// between chapters belongs to the one before it. Null when the item has
  /// none.
  Chapter? chapterAt(Duration position) {
    final all = chapters;
    if (all.isEmpty) return null;
    return all.lastWhere((c) => c.start <= position, orElse: () => all.first);
  }
}

/// Tracks further apart than this are not one run: a part between them is
/// missing.
const _gapTolerance = Duration(milliseconds: 500);

/// The tracks the player can queue for [start]: the run of back-to-back
/// [tracks] that holds it. A session of downloaded parts may miss some;
/// playback then ends at the gap instead of jumping over it.
List<PlayableTrack> playableRun(List<PlayableTrack> tracks, Duration start) {
  if (tracks.isEmpty) return const [];
  final sorted = [...tracks]
    ..sort((a, b) => a.startOffset.compareTo(b.startOffset));
  final runs = <List<PlayableTrack>>[
    [sorted.first],
  ];
  for (final track in sorted.skip(1)) {
    final previous = runs.last.last;
    final end = previous.startOffset + previous.duration;
    if ((track.startOffset - end).abs() <= _gapTolerance) {
      runs.last.add(track);
    } else {
      runs.add([track]);
    }
  }
  return runs.firstWhere(
    (run) => start < run.last.startOffset + run.last.duration,
    orElse: () => runs.last,
  );
}

/// Where a seek lands. With an [index], as just_audio's skip to next or
/// previous track asks, [position] is within that track; without, within
/// the whole item.
({int index, Duration offset}) seekTarget(
  List<PlayableTrack> run,
  Duration position, {
  int? index,
}) => index == null
    ? locateInRun(run, position)
    : (index: index, offset: position);

/// The track of [run] that plays [position], and where in it. A position
/// outside the run is moved to its nearest end, one in a small gap between
/// tracks to the start of the next.
({int index, Duration offset}) locateInRun(
  List<PlayableTrack> run,
  Duration position,
) {
  final first = run.first;
  if (position <= first.startOffset) return (index: 0, offset: Duration.zero);
  for (final (i, track) in run.indexed) {
    if (position < track.startOffset + track.duration) {
      final offset = position - track.startOffset;
      return (index: i, offset: offset.isNegative ? Duration.zero : offset);
    }
  }
  return (index: run.length - 1, offset: run.last.duration);
}
