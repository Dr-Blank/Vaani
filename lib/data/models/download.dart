import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'download.freezed.dart';

/// An item, or one podcast episode, kept on the device for offline play.
@freezed
abstract class Download with _$Download {
  const Download._();

  const factory Download({
    /// As it was when the download was started.
    required ItemDetail item,
    EpisodeId? episode,
    required DownloadState state,
    required int filesDone,
    required int filesTotal,

    /// Null when the backend didn't tell the size of every file.
    int? bytesTotal,
    required DateTime addedAt,
  }) = _Download;

  ItemId get itemId => item.summary.id;
}
