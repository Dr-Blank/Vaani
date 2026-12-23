import 'dart:async';
import 'dart:io';

import 'package:backend_memory/backend_memory.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/downloads/file_fetcher.dart';
import 'package:vaani/data/downloads/notification_permission.dart';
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

/// Writes the URL into the file instead of downloading, and records what it
/// was asked for.
class FakeFetcher implements FileFetcher {
  final fetched = <({Uri uri, Map<String, String> headers, String path})>[];
  final cancelled = <String>[];

  /// Fetches to fail before they succeed again.
  int failures = 0;

  /// File names that always fail.
  final failing = <String>{};

  /// Thrown by the next fetch, then cleared.
  Object? throwOnce;

  /// While set, fetches wait for it.
  Completer<void>? gate;

  /// Reported to `onProgress` before each fetch waits on [gate].
  List<double> progress = const [];

  /// Reported with each of [progress].
  double? bytesPerSecond;

  /// Groups paused; a fetch of one waiting on [gate] then ends paused.
  final paused = <String>[];

  /// Labels of the fetches asked for, in order.
  final labels = <String>[];

  /// Told on [changes] by the next [start], as if they happened while the
  /// app was not running.
  final missed = <({String group, FetchChange change})>[];

  final _changes =
      StreamController<({String group, FetchChange change})>.broadcast(
        sync: true,
      );
  final taps = StreamController<void>();

  @override
  Stream<({String group, FetchChange change})> get changes => _changes.stream;

  @override
  Stream<void> get notificationTaps => taps.stream;

  void change(String group, FetchChange change) =>
      _changes.add((group: group, change: change));

  @override
  Future<void> start() async {
    missed
      ..forEach(_changes.add)
      ..clear();
  }

  @override
  Future<void> fetch({
    required Uri uri,
    required Map<String, String> headers,
    required String path,
    required String group,
    String label = '',
    void Function(FetchProgress progress)? onProgress,
  }) async {
    labels.add(label);
    for (final p in progress) {
      onProgress?.call((fraction: p, bytesPerSecond: bytesPerSecond));
    }
    await gate?.future;
    if (paused.remove(group)) throw const FetchPaused();
    if (throwOnce case final error?) {
      throwOnce = null;
      throw error;
    }
    if (failures > 0 || failing.contains(path.split('/').last)) {
      if (failures > 0) failures--;
      throw const FetchException('broken pipe');
    }
    fetched.add((uri: uri, headers: headers, path: path));
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsString('$uri');
  }

  /// Thrown by the next cancel, then cleared.
  Object? throwOnCancel;

  @override
  Future<void> cancel(String group) async {
    if (throwOnCancel case final error?) {
      throwOnCancel = null;
      throw error;
    }
    cancelled.add(group);
  }

  @override
  Future<void> pause(String group) async => paused.add(group);
}

/// Stands in for a real backend kind: signs anyone in as [userId] and
/// records what it opened.
class FakeDescriptor implements BackendDescriptor {
  FakeDescriptor({this.userId = 'u1', MemorySeed Function(String userId)? seed})
    : _seed = seed ?? seedFor;

  final MemorySeed Function(String userId) _seed;
  String userId;

  /// While set, [open] fails with it, as when the server can't be reached.
  BackendException? failOpen;

  /// While set, [open] waits for it, as for a server that doesn't answer.
  Completer<void>? openGate;
  final _users = <Uri, String>{};
  final opened = <({Uri url, Credentials credentials})>[];

  /// Calls to [open], failed ones included.
  int attempts = 0;
  final backends = <TrackedBackend>[];
  CredentialsChanged? lastOnCredentialsChanged;

  @override
  BackendKind get kind => BackendKind.memory;

  @override
  String get displayName => 'Memory';

  /// While set, [probe] fails with it.
  BackendException? failProbe;

  @override
  Future<ServerInfo?> probe(Uri url) async {
    if (failProbe case final e?) throw e;
    return url.scheme == 'memory' ? seedFor(userId).server : null;
  }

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
  Future<BrowserSignIn> startBrowserSignIn(
    Uri url, {
    required Uri redirectUri,
  }) async => FakeBrowserSignIn(redirectUri, () {
    _users[url] = userId;
    return (
      backend: _backend(userId),
      credentials: Credentials.tokens(
        accessToken: 'access-oidc-$userId',
        refreshToken: 'refresh-oidc-$userId',
      ),
    );
  });

  @override
  Future<MediaBackend> open(
    Uri url,
    Credentials credentials, {
    CredentialsChanged? onCredentialsChanged,
  }) async {
    attempts++;
    await openGate?.future;
    if (failOpen case final error?) throw error;
    opened.add((url: url, credentials: credentials));
    lastOnCredentialsChanged = onCredentialsChanged;
    return _backend(_users[url] ?? userId);
  }

  TrackedBackend _backend(String user) {
    final backend = TrackedBackend(_seed(user));
    backends.add(backend);
    return backend;
  }
}

/// Signs in when the redirect carries `code=ok` and this sign-in's state.
class FakeBrowserSignIn implements BrowserSignIn {
  FakeBrowserSignIn(this.redirectUri, this._signIn);

  final Uri redirectUri;
  final SignedIn Function() _signIn;
  bool cancelled = false;

  @override
  Uri get authorizeUrl =>
      Uri.parse('https://idp.test/authorize?state=$state&to=$redirectUri');

  @override
  String get state => 'st-${identityHashCode(this)}';

  /// The redirect the identity provider sends back on success.
  Uri get success =>
      redirectUri.replace(queryParameters: {'code': 'ok', 'state': state});

  @override
  Future<SignedIn> complete(Uri redirect) async {
    final query = redirect.queryParameters;
    if (query['code'] != 'ok' || query['state'] != state) {
      throw const UnauthorizedException('redirect');
    }
    return _signIn();
  }

  @override
  void cancel() => cancelled = true;
}

/// The notification permission as Android has it: [answers] are what the
/// user picks in each dialog.
class FakeNotificationPermission implements NotificationPermission {
  FakeNotificationPermission({this.granted = false});

  bool granted;
  final answers = <bool>[];
  var dialogs = 0;
  var settingsOpened = 0;

  @override
  Future<bool> isGranted() async => granted;

  @override
  Future<bool> request() async {
    if (granted) return true;
    dialogs++;
    return granted = answers.isNotEmpty && answers.removeAt(0);
  }

  @override
  Future<bool> requestOrOpenSettings() async {
    settingsOpened++;
    return request();
  }
}
