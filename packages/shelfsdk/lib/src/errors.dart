/// Every failure the client reports. Callers switch over the four kinds.
sealed class AbsException implements Exception {
  const AbsException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The server could not be reached, or did not answer in time.
final class AbsNetworkException extends AbsException {
  const AbsNetworkException(super.message, {this.cause});

  /// The transport error, kept for logs; never shown to users.
  final Object? cause;
}

/// The server answered with a status outside 2xx (other than a refused
/// sign-in, which is [AbsAuthException]).
final class AbsHttpException extends AbsException {
  AbsHttpException({
    required this.method,
    required this.path,
    required this.statusCode,
    String? body,
  }) : body = _cut(body),
       super('$method $path: HTTP $statusCode');

  final String method;

  /// Request path without the query string, which can carry tokens.
  final String path;
  final int statusCode;

  /// Start of the reply body, for error details. Left out of [toString]:
  /// a server may echo back what it was sent.
  final String? body;

  static const maxBody = 2048;

  static String? _cut(String? body) {
    if (body == null || body.length <= maxBody) return body;
    // Don't end on the first half of a surrogate pair (emoji etc.).
    final last = body.codeUnitAt(maxBody - 1);
    final end = last >= 0xD800 && last <= 0xDBFF ? maxBody - 1 : maxBody;
    return body.substring(0, end);
  }
}

/// The session is over: the server refused the token and a refresh, or there
/// was nothing to refresh with. The user has to sign in again.
final class AbsAuthException extends AbsException {
  const AbsAuthException(super.message);
}

/// The caller cancelled the request (e.g. the screen asking went away).
/// Nothing to show.
final class AbsCancelledException extends AbsException {
  const AbsCancelledException(super.message);
}

/// A reply lacked a field the client cannot do without, such as an id.
final class AbsParseException extends AbsException {
  const AbsParseException(super.message, {required this.location});

  /// JSON location of the field, e.g. `item.media.id`.
  final String location;
}
