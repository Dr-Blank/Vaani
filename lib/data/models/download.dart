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

    /// Bytes of the files finished so far; null as [bytesTotal].
    int? bytesDone,
    required DateTime addedAt,
  }) = _Download;

  ItemId get itemId => item.summary.id;

  /// 0..1, counting [inFlight] bytes of the file being fetched now. By
  /// files when sizes are unknown.
  double fraction({int inFlight = 0}) {
    if (state == DownloadState.done) return 1;
    if (bytesTotal case final total? when total > 0) {
      return (((bytesDone ?? 0) + inFlight) / total).clamp(0, 1);
    }
    return filesTotal == 0 ? 0 : filesDone / filesTotal;
  }
}
