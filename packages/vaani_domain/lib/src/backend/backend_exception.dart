import 'server_info.dart';

/// Every error a backend throws. Adapters turn transport and parse errors into
/// one of these, so the app never sees HTTP or JSON details.
sealed class BackendException implements Exception {
  const BackendException([this.message]);

  final String? message;

  @override
  String toString() =>
      message == null ? '$runtimeType' : '$runtimeType: $message';
}

/// Credentials are no longer valid, even after a refresh.
final class UnauthorizedException extends BackendException {
  const UnauthorizedException([super.message]);
}

/// Signed in, but this user may not do this.
final class ForbiddenException extends BackendException {
  const ForbiddenException([super.message]);
}

final class NotFoundException extends BackendException {
  const NotFoundException([super.message]);
}

/// The backend can't do this at all, or not at its version.
final class UnsupportedException extends BackendException {
  const UnsupportedException({this.capability, String? message})
    : super(message);

  final Capability? capability;
}

/// The server could not be reached, or the connection dropped.
final class NetworkException extends BackendException {
  const NetworkException([super.message, this.cause]);

  final Object? cause;
}

/// The host was reached but nothing accepts connections on that port.
final class ConnectionRefusedException extends NetworkException {
  const ConnectionRefusedException([super.message, super.cause]);
}

/// The server answered with an error, or with a body Vaani can't read.
final class ServerException extends BackendException {
  const ServerException({required this.status, this.body, String? message})
    : super(message);

  final int status;
  final String? body;
}

/// The server won't send a browser sign-in back to [redirectUri]; an admin
/// has to allow that URI in the server's sign-in settings.
final class RedirectUriNotAllowedException extends BackendException {
  RedirectUriNotAllowedException(this.redirectUri)
    : super('redirect URI not allowed: $redirectUri');

  final Uri redirectUri;
}

/// The server is older than the oldest version Vaani supports.
final class TooOldException extends BackendException {
  const TooOldException({required this.version, required this.minimum})
    : super('server $version, needs $minimum');

  final String version;
  final String minimum;
}
