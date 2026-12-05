import 'package:vaani_domain/vaani_domain.dart';

/// Builds URLs on one ABS server. Holds no credentials.
class AbsUrls {
  AbsUrls(Uri server)
    : base = Uri(
        scheme: server.scheme,
        userInfo: server.userInfo.isEmpty ? null : server.userInfo,
        host: server.host,
        port: server.hasPort ? server.port : null,
        path: server.path.endsWith('/')
            ? server.path.substring(0, server.path.length - 1)
            : server.path,
      );

  /// The server root, without a trailing slash or query.
  final Uri base;

  Uri resolve(String path, [Map<String, String>? query]) => base.replace(
    path: '${base.path}$path',
    queryParameters: query == null || query.isEmpty ? null : query,
  );

  ImageRef itemCover(String itemId) => ImageRef(
    url: resolve('/api/items/$itemId/cover'),
    widthParam: 'width',
    formatParam: 'format',
  );

  ImageRef authorImage(String authorId) => ImageRef(
    url: resolve('/api/authors/$authorId/image'),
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

DateTime utc(DateTime time) => time.toUtc();

DateTime? utcOrNull(DateTime? time) => time?.toUtc();

/// ABS sends `""` for many unset text fields.
String? nonEmpty(String? text) => text == null || text.isEmpty ? null : text;

/// Splits ABS's joined name lists (`"A, B"`) from minified payloads.
List<String> splitNames(String? joined) => [
  for (final name in (joined ?? '').split(', '))
    if (name.trim().isNotEmpty) name.trim(),
];
