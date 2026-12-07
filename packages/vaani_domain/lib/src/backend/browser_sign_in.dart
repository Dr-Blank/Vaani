import 'backend_exception.dart';
import 'credentials.dart';
import 'media_backend.dart';
import 'server_info.dart';

/// A backend just signed into, with what to store to open it again.
typedef SignedIn = ({MediaBackend backend, Credentials credentials});

/// A sign-in the user finishes in a browser, on the identity provider the
/// server sends them to ([AuthMethod.oidc]). The app opens [authorizeUrl];
/// the provider redirects back to the app's redirect URI, and the app hands
/// that URI to [complete].
abstract interface class BrowserSignIn {
  Uri get authorizeUrl;

  /// Tells which sign-in a redirect belongs to.
  String get state;

  /// Signs in with the redirect the browser came back with. Throws
  /// [UnauthorizedException] when the redirect carries an error or a
  /// different [state], or the server refuses the code.
  Future<SignedIn> complete(Uri redirect);

  /// Frees what the sign-in holds when the user gives up.
  void cancel();
}
