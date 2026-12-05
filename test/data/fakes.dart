import 'package:backend_memory/backend_memory.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani_domain/vaani_domain.dart';

VaaniDatabase memoryDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return VaaniDatabase(NativeDatabase.memory());
}

MemorySeed seedFor(String userId) => MemorySeed(
  server: ServerInfo(
    backendKind: BackendKind.memory,
    url: Uri.parse('memory://demo'),
    version: '1.0.0',
  ),
  user: User(
    id: userId,
    username: 'name-$userId',
    type: UserType.user,
    permissions: const UserPermissions(),
  ),
);

class TrackedBackend extends MemoryBackend {
  TrackedBackend(super.seed);

  bool closed = false;
  bool loggedOut = false;

  @override
  Future<void> close() async {
    closed = true;
    await super.close();
  }

  @override
  AuthApi get auth => _TrackedAuth(this, super.auth);
}

class _TrackedAuth implements AuthApi {
  _TrackedAuth(this._backend, this._inner);

  final TrackedBackend _backend;
  final AuthApi _inner;

  @override
  User get currentUser => _inner.currentUser;

  @override
  Future<User> refreshUser() => _inner.refreshUser();

  @override
  Future<Map<String, String>> requestHeaders() => _inner.requestHeaders();

  @override
  Future<void> logout() async {
    _backend.loggedOut = true;
  }
}

/// Stands in for a real backend kind: signs anyone in as [userId] and
/// records what it opened.
class FakeDescriptor implements BackendDescriptor {
  FakeDescriptor({this.userId = 'u1'});

  String userId;
  final _users = <Uri, String>{};
  final opened = <({Uri url, Credentials credentials})>[];
  final backends = <TrackedBackend>[];
  CredentialsChanged? lastOnCredentialsChanged;

  @override
  BackendKind get kind => BackendKind.memory;

  @override
  String get displayName => 'Memory';

  @override
  Future<ServerInfo?> probe(Uri url) async =>
      url.scheme == 'memory' ? seedFor(userId).server : null;

  @override
  Future<SignedIn> signIn(
    Uri url, {
    required String username,
    required String password,
  }) async {
    if (password != 'secret') throw const UnauthorizedException('password');
    _users[url] = userId;
    return (
      backend: _backend(userId),
      credentials: Credentials.tokens(
        accessToken: 'access-$username',
        refreshToken: 'refresh-$username',
      ),
    );
  }

  @override
  Future<MediaBackend> open(
    Uri url,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
  }) async {
    opened.add((url: url, credentials: credentials));
    lastOnCredentialsChanged = onCredentialsChanged;
    return _backend(_users[url] ?? userId);
  }

  TrackedBackend _backend(String user) {
    final backend = TrackedBackend(seedFor(user));
    backends.add(backend);
    return backend;
  }
}
