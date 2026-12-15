import 'dart:async';

import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/constants.dart';
import 'package:vaani/shared/server_url.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'sign_in.g.dart';

/// Where a browser sign-in comes back to; the server must allow this URI.
final browserSignInRedirect = Uri.parse(
  '${AppMetadata.appScheme}://${Routes.openIDCallback.fullPath.substring(1)}',
);

/// The server at [url], or null when no backend this build knows answers
/// there. Throws [TooOldException] for a server too old to sign in to.
/// Not retried by itself: a failure over https moves on to http, and the
/// screen offers to try again.
@Riverpod(retry: noRetry)
Future<ServerInfo?> serverProbe(Ref ref, Uri url) async {
  // Not an account yet, so nothing else hides its address in logs.
  ref.read(logRedactorProvider).addServer(url);
  try {
    return (await ref.watch(backendRegistryProvider).probe(url))?.$2;
  } catch (e, st) {
    _logger.warning('Server check failed', e, st);
    rethrow;
  }
}

/// The screens show a plain message; the cause is only in the log.
final _logger = Logger('SignIn');

/// The server at a typed [address]. Without a scheme, https is tried first
/// and plain http only when no server answers over https or the connection
/// is refused. A failed secure connection or a timeout is not retried over
/// http: someone on the network could cause them to force plain http.
@Riverpod(retry: noRetry)
Future<ServerInfo?> serverAt(Ref ref, String address) async {
  final url = parseServerUrl(address);
  if (url == null) return null;
  final probe = serverProbeProvider(url).future;
  if (hasScheme(address)) return ref.watch(probe);
  try {
    if (await ref.watch(probe) case final server?) return server;
  } on ConnectionRefusedException {
    // Nothing listens for https there; plain http is tried next.
  }
  return ref.watch(serverProbeProvider(url.replace(scheme: 'http')).future);
}

typedef PendingBrowserSignIn = ({ServerInfo server, BrowserSignIn signIn});

/// A redirect came back for a browser sign-in this run of the app did not
/// start, such as one started before the app was closed.
class BrowserSignInLostException implements Exception {
  const BrowserSignInLostException();

  @override
  String toString() => 'BrowserSignInLostException';
}

/// Browser sign-ins waiting for the redirect back, by state. Kept while the
/// user is in the browser, even though no screen watches them.
@Riverpod(keepAlive: true)
class PendingBrowserSignIns extends _$PendingBrowserSignIns {
  @override
  Map<String, PendingBrowserSignIn> build() => const {};

  /// Only the newest sign-in can still come back: earlier ones were left in
  /// the browser, so they are cancelled.
  void add(ServerInfo server, BrowserSignIn signIn) {
    for (final pending in state.values) {
      pending.signIn.cancel();
    }
    state = {signIn.state: (server: server, signIn: signIn)};
  }

  PendingBrowserSignIn? take(String? key) {
    final pending = state[key];
    if (pending != null) state = {...state}..remove(key);
    return pending;
  }
}

/// Signs in to a server found with [serverProbe]. The state is the account
/// signed into, the sign-in under way, or why it failed.
@riverpod
class SignIn extends _$SignIn {
  @override
  AsyncValue<Account?> build() => const AsyncData(null);

  Future<Account?> withPassword(
    ServerInfo server, {
    required String username,
    required String password,
  }) => _run(
    () => ref
        .read(accountRepositoryProvider)
        .signIn(
          server.backendKind,
          server.url,
          username: username,
          password: password,
        ),
  );

  Future<Account?> withApiKey(ServerInfo server, String key) => _run(
    () => ref
        .read(accountRepositoryProvider)
        .signInWithApiKey(server.backendKind, server.url, key.trim()),
  );

  /// Starts a browser sign-in and returns the page to open, or null when it
  /// could not start. Finish it with [completeInBrowser].
  Future<Uri?> startInBrowser(ServerInfo server) async {
    state = const AsyncLoading();
    try {
      final signIn = await ref
          .read(accountRepositoryProvider)
          .startBrowserSignIn(
            server.backendKind,
            server.url,
            redirectUri: browserSignInRedirect,
          );
      ref.read(pendingBrowserSignInsProvider.notifier).add(server, signIn);
      if (ref.mounted) state = const AsyncData(null);
      return signIn.authorizeUrl;
    } catch (e, st) {
      _logger.warning('Browser sign-in could not start', e, st);
      if (ref.mounted) state = AsyncError(e, st);
      return null;
    }
  }

  /// Finishes the browser sign-in that [redirect] came back for. The same
  /// redirect delivered again keeps the account it signed into.
  Future<Account?> completeInBrowser(Uri redirect) async {
    final state = redirect.queryParameters['state'];
    if (_completed case (final done, final account) when done == state) {
      return account;
    }
    final account = await _run(() {
      final pending = ref
          .read(pendingBrowserSignInsProvider.notifier)
          .take(state);
      if (pending == null) throw const BrowserSignInLostException();
      final server = pending.server;
      return ref
          .read(accountRepositoryProvider)
          .completeBrowserSignIn(
            server.backendKind,
            server.url,
            pending.signIn,
            redirect,
          );
    });
    if (account != null && state != null) _completed = (state, account);
    return account;
  }

  /// The browser sign-in last completed, by its state.
  (String, Account)? _completed;

  /// Runs one sign-in at a time: a second tap while one runs is ignored.
  Future<Account?> _run(Future<Account> Function() signIn) async {
    if (state.isLoading) return null;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final account = await signIn();
      // Screens go home on success: the app must know the account by then,
      // or home starts once without it.
      await _untilActive(account.id);
      return account;
    });
    if (result case AsyncError(:final error, :final stackTrace)) {
      _logger.warning('Sign-in failed', error, stackTrace);
    }
    if (ref.mounted) state = result;
    return result.value;
  }

  /// Waits at most [_activeTimeout], so the sign-in can't hang when the
  /// screen goes away or the account never shows up as active.
  Future<void> _untilActive(AccountId id) async {
    if (!ref.mounted) return;
    final active = Completer<void>();
    final sub = ref.listen(activeAccountProvider, (_, next) {
      if (next.value?.id == id && !active.isCompleted) active.complete();
    }, fireImmediately: true);
    try {
      await active.future.timeout(_activeTimeout, onTimeout: () {});
    } finally {
      sub.close();
    }
  }

  static const _activeTimeout = Duration(seconds: 5);
}
