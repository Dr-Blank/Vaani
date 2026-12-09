import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';

part 'media.freezed.dart';
part 'media.g.dart';

enum ImageFormat { jpeg, webp }

/// An image the server can scale. Holds no credentials: the image loader adds
/// auth when it fetches, so snapshots stay safe to persist.
///
/// Holds a path, not a URL, so a saved snapshot keeps working when the
/// account's server URL changes (LAN address ↔ public domain).
@freezed
abstract class ImageRef with _$ImageRef {
  const ImageRef._();

  const factory ImageRef({
    /// Relative to the server URL, without a leading `/`.
    required String path,

    /// Query parameter the server reads for width, if it can resize.
    String? widthParam,

    /// Query parameter the server reads for output format, if it can convert.
    String? formatParam,
    @Default({}) Map<String, String> headers,
  }) = _ImageRef;

  factory ImageRef.fromJson(Map<String, dynamic> json) =>
      _$ImageRefFromJson(json);

  /// The image's URL on [server], which may sit under a reverse-proxy
  /// subpath. The server's own query and fragment are dropped.
  Uri resolve(Uri server, {int? width, ImageFormat? format}) {
    final root = server.path.endsWith('/') ? server.path : '${server.path}/';
    final query = {
      if (width != null && widthParam != null) widthParam!: '$width',
      if (format != null && formatParam != null) formatParam!: format.name,
    };
    return Uri(
      scheme: server.scheme,
      userInfo: server.userInfo.isEmpty ? null : server.userInfo,
      host: server.host,
      port: server.hasPort ? server.port : null,
      path: '$root$path',
      queryParameters: query.isEmpty ? null : query,
    );
  }
}

/// Some servers (Plex) give names only, so [id] is optional.
@freezed
abstract class AuthorRef with _$AuthorRef {
  const factory AuthorRef({AuthorId? id, required String name}) = _AuthorRef;

  factory AuthorRef.fromJson(Map<String, dynamic> json) =>
      _$AuthorRefFromJson(json);
}

@freezed
abstract class SeriesRef with _$SeriesRef {
  const factory SeriesRef({
    SeriesId? id,
    required String name,

    /// Free text on ABS: "1", "2.5", "1-3".
    String? sequence,
  }) = _SeriesRef;

  factory SeriesRef.fromJson(Map<String, dynamic> json) =>
      _$SeriesRefFromJson(json);
}

@freezed
abstract class Chapter with _$Chapter {
  const factory Chapter({
    required int index,
    required Duration start,
    required Duration end,
    required String title,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}

/// One audio file of an item, as listed on the item page.
@freezed
abstract class TrackInfo with _$TrackInfo {
  const factory TrackInfo({
    required int index,

    /// Where the track starts within the whole book.
    required Duration startOffset,
    required Duration duration,
    String? mimeType,

    /// As the server names it, e.g. `mp3`, `aac`.
    String? codec,
    int? size,
    String? fileName,
  }) = _TrackInfo;

  factory TrackInfo.fromJson(Map<String, dynamic> json) =>
      _$TrackInfoFromJson(json);
}

@freezed
abstract class EbookFile with _$EbookFile {
  const factory EbookFile({
    required String format,
    int? size,
    String? fileName,
  }) = _EbookFile;

  factory EbookFile.fromJson(Map<String, dynamic> json) =>
      _$EbookFileFromJson(json);
}

@freezed
abstract class LibraryFile with _$LibraryFile {
  const factory LibraryFile({
    required String fileName,
    required String fileType,
    int? size,
  }) = _LibraryFile;

  factory LibraryFile.fromJson(Map<String, dynamic> json) =>
      _$LibraryFileFromJson(json);
}
