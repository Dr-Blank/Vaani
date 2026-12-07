import 'package:backend_abs/backend_abs.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Names the app to the server's identity provider in a browser sign-in.
const _clientId = 'Vaani';

/// How the app finds, signs into and opens one kind of backend.
abstract interface class BackendDescriptor {
  BackendKind get kind;

  String get displayName;

  /// The server at [url], or null when it is not this kind of backend.
  /// Throws [TooOldException] for a server this backend no longer supports.
  Future<ServerInfo?> probe(Uri url);

  Future<SignedIn> signIn(
    Uri url, {
    required String username,
    required String password,
  });

  /// Starts a browser sign-in ([AuthMethod.oidc]) that comes back to
  /// [redirectUri].
  Future<BrowserSignIn> startBrowserSignIn(Uri url, {required Uri redirectUri});

  /// Opens with stored [credentials], or an API key the user entered.
  /// Renewed credentials are reported through [onCredentialsChanged].
  Future<MediaBackend> open(
    Uri url,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
  });
}

class BackendRegistry {
  BackendRegistry(Iterable<BackendDescriptor> descriptors)
    : _byKind = {for (final d in descriptors) d.kind: d};

  final Map<BackendKind, BackendDescriptor> _byKind;

  Iterable<BackendDescriptor> get all => _byKind.values;

  /// Throws [UnsupportedException] for a kind this build can't open.
  BackendDescriptor operator [](BackendKind kind) =>
      _byKind[kind] ??
      (throw UnsupportedException(message: 'backend ${kind.name}'));

  /// Asks each backend in turn whether it serves [url]; null when none does.
  Future<(BackendDescriptor, ServerInfo)?> probe(Uri url) async {
    for (final descriptor in all) {
      if (await descriptor.probe(url) case final info?) {
        return (descriptor, info);
      }
    }
    return null;
  }
}

class AbsDescriptor implements BackendDescriptor {
  const AbsDescriptor();

  @override
  BackendKind get kind => BackendKind.audiobookshelf;

  @override
  String get displayName => 'Audiobookshelf';

  @override
  Future<ServerInfo?> probe(Uri url) => AbsBackend.probe(url);

  @override
  Future<SignedIn> signIn(
    Uri url, {
    required String username,
    required String password,
  }) async {
    final backend = await AbsBackend.signIn(
      url,
      username: username,
      password: password,
    );
    return (backend: backend, credentials: backend.credentials);
  }

  @override
  Future<BrowserSignIn> startBrowserSignIn(
    Uri url, {
    required Uri redirectUri,
  }) =>
      startAbsBrowserSignIn(url, redirectUri: redirectUri, clientId: _clientId);

  @override
  Future<MediaBackend> open(
    Uri url,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
  }) => AbsBackend.open(
    url,
    credentials,
    onCredentialsChanged: onCredentialsChanged,
  );
}
