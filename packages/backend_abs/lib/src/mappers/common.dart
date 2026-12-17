import 'package:logging/logging.dart';
import 'package:shelfsdk/shelfsdk.dart' as abs;
import 'package:vaani_domain/vaani_domain.dart';

final _logger = Logger('AbsBackend');

/// Maps each entry of a list reply. One the server sent without an id it
/// needs, or that [map] turns down with null, is left out, so one bad entry
/// does not hide the others.
List<R> mapEach<T, R>(Iterable<T> entries, R? Function(T entry) map) {
  final result = <R>[];
  for (final entry in entries) {
    try {
      if (map(entry) case final mapped?) result.add(mapped);
    } on abs.AbsParseException catch (e) {
      _logger.warning('Skipping an entry: ${e.message} at ${e.location}');
    }
  }
  return result;
}

/// Builds URLs on one ABS server. Holds no credentials.
class AbsUrls {
  AbsUrls(Uri server) : _root = serverRoot(server);

  final Uri _root;

  /// The server root, without a trailing slash or query.
  Uri get base =>
      _root.replace(path: _root.path.substring(0, _root.path.length - 1));

  Uri resolve(String path, [Map<String, String>? query]) =>
      resolveOnServer(_root, path, query);

  ImageRef itemCover(String itemId) => ImageRef(
    path: 'api/items/$itemId/cover',
    widthParam: 'width',
    formatParam: 'format',
  );

  ImageRef authorImage(String authorId) => ImageRef(
    path: 'api/authors/$authorId/image',
    widthParam: 'width',
    formatParam: 'format',
  );

  /// Needs no auth: the open session id is the credential.
  Uri sessionTrack(String sessionId, int index) =>
      resolve('/public/session/$sessionId/track/$index');

  Uri fileDownload(String itemId, String ino) =>
      resolve('/api/items/$itemId/file/$ino/download');

  Uri ebook(String itemId) => resolve('/api/items/$itemId/ebook');
}

/// Returns [path] if it stays inside the item's folder; the app writes
/// downloads there, so a server path must not climb out of it.
String itemRelativePath(String path) {
  final segments = path.split(RegExp(r'[/\\]'));
  if (path.isEmpty ||
      segments.first.isEmpty ||
      RegExp('^[A-Za-z]:').hasMatch(segments.first) ||
      segments.contains('..')) {
    throw ServerException(status: 200, message: 'unsafe file path: $path');
  }
  return path;
}

/// A time the domain requires; a reply without one reads as the epoch.
DateTime utc(DateTime? time) =>
    (time ?? DateTime.fromMillisecondsSinceEpoch(0)).toUtc();

DateTime? utcOrNull(DateTime? time) => time?.toUtc();

/// A time sent as text. One without a zone, such as a bare date, is read as
/// UTC, so its day is the same on every device.
DateTime? parseUtc(String? text) {
  final time = DateTime.tryParse(text ?? '');
  if (time == null || time.isUtc) return time;
  return DateTime.utc(
    time.year,
    time.month,
    time.day,
    time.hour,
    time.minute,
    time.second,
    time.millisecond,
    time.microsecond,
  );
}

/// ABS sends `""` for many unset text fields.
String? nonEmpty(String? text) => text == null || text.isEmpty ? null : text;

/// Splits ABS's joined name lists (`"A, B"`) from minified payloads.
List<String> splitNames(String? joined) => [
  for (final name in (joined ?? '').split(', '))
    if (name.trim().isNotEmpty) name.trim(),
];
