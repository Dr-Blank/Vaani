import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

import 'common.dart';

Progress mapProgress(abs.MediaProgress progress) => Progress(
  itemId: ItemId(progress.libraryItemId),
  episodeId: switch (nonEmpty(progress.episodeId)) {
    final id? => EpisodeId(id),
    null => null,
  },
  position: progress.currentTime,
  duration: progress.duration,
  fraction: progress.progress,
  isFinished: progress.isFinished,
  finishedAt: utcOrNull(progress.finishedAt),
  lastUpdate: utc(progress.lastUpdate),
  hideFromContinueListening: progress.hideFromContinueListening,
  ebookLocation: nonEmpty(progress.ebookLocation),
  ebookProgress: progress.ebookProgress,
);

/// [item] names the entry in a batch update.
abs.ProgressUpdate progressRequest(Progress progress, {bool item = false}) =>
    abs.ProgressUpdate(
      libraryItemId: item ? progress.itemId.value : null,
      episodeId: item ? progress.episodeId?.value : null,
      duration: progress.duration,
      progress: progress.fraction,
      currentTime: progress.position,
      isFinished: progress.isFinished,
      hideFromContinueListening: progress.hideFromContinueListening,
      finishedAt: progress.finishedAt,
      ebookLocation: progress.ebookLocation,
      ebookProgress: progress.ebookProgress,
    );
