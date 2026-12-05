import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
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
  fraction: progress.progress ?? 0,
  isFinished: progress.isFinished,
  finishedAt: utcOrNull(progress.finishedAt),
  lastUpdate: utc(progress.lastUpdate),
  hideFromContinueListening: progress.hideFromContinueListening,
  ebookLocation: nonEmpty(progress.ebookLocation),
  ebookProgress: progress.ebookProgress,
);

abs.CreateUpdateProgressReqParams progressRequest(Progress progress) =>
    abs.CreateUpdateProgressReqParams(
      duration: progress.duration,
      progress: progress.fraction,
      currentTime: progress.position,
      isFinished: progress.isFinished,
      hideFromContinueListening: progress.hideFromContinueListening,
      finishedAt: progress.finishedAt,
      ebookLocation: progress.ebookLocation,
      ebookProgress: progress.ebookProgress,
    );
