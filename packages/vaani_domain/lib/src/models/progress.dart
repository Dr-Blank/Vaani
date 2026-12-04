import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';

part 'progress.freezed.dart';
part 'progress.g.dart';

/// Listening progress for a book, or for one episode of a podcast.
/// [position] is always within the whole book, never within a track.
@freezed
abstract class Progress with _$Progress {
  const factory Progress({
    required ItemId itemId,
    EpisodeId? episodeId,
    required Duration position,
    required Duration duration,

    /// 0..1. Stored, not computed: servers round and clamp it their own way.
    required double fraction,
    @Default(false) bool isFinished,
    DateTime? finishedAt,
    required DateTime lastUpdate,
    @Default(false) bool hideFromContinueListening,
    String? ebookLocation,
    double? ebookProgress,
  }) = _Progress;

  factory Progress.fromJson(Map<String, dynamic> json) =>
      _$ProgressFromJson(json);
}
