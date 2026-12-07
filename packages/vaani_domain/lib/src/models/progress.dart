import 'dart:math';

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

  /// Progress after playback reached [position] at [at]. Keeps what
  /// [previous] knew that playback doesn't change: finished stays finished,
  /// and the ebook position stays. As on ABS, moving the position brings an
  /// item hidden from continue listening back.
  factory Progress.played({
    required ItemId itemId,
    EpisodeId? episodeId,
    required Duration position,
    required Duration duration,
    required DateTime at,
    Progress? previous,
  }) {
    final reachedEnd = duration > Duration.zero && position >= duration;
    return Progress(
      itemId: itemId,
      episodeId: episodeId,
      position: position,
      duration: duration,
      fraction: duration == Duration.zero
          ? 0
          : min(1, position.inMicroseconds / duration.inMicroseconds),
      isFinished: reachedEnd || (previous?.isFinished ?? false),
      finishedAt: previous?.finishedAt ?? (reachedEnd ? at : null),
      lastUpdate: at,
      hideFromContinueListening:
          previous != null &&
          previous.hideFromContinueListening &&
          previous.position == position,
      ebookLocation: previous?.ebookLocation,
      ebookProgress: previous?.ebookProgress,
    );
  }

  factory Progress.fromJson(Map<String, dynamic> json) =>
      _$ProgressFromJson(json);
}
