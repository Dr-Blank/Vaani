import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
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
@Riverpod(retry: _noRetry)
Future<ServerInfo?> serverProbe(Ref ref, Uri url) async =>
    (await ref.watch(backendRegistryProvider).probe(url))?.$2;

Duration? _noRetry(int retryCount, Object error) => null;

/// The server at a typed [address]. Without a scheme, https is tried first
/// and plain http only when no server answers over https.
@Riverpod(retry: _noRetry)
Future<ServerInfo?> serverAt(Ref ref, String address) async {
  final url = parseServerUrl(address);
  if (url == null) return null;
  final probe = serverProbeProvider(url).future;
  if (hasScheme(address)) return ref.watch(probe);
  try {
    if (await ref.watch(probe) case final server?) return server;
  } on TooOldException {
    rethrow;
  } on BackendException {
    // Nothing answered over https; plain http is tried next.
  }
  return ref.watch(serverProbeProvider(url.replace(scheme: 'http')).future);
}

typedef PendingBrowserSignIn = ({ServerInfo server, BrowserSignIn signIn});

/// Browser sign-ins waiting for the redirect back, by state. Kept while the
/// user is in the browser, even though no screen watches them.
@Riverpod(keepAlive: true)
class PendingBrowserSignIns extends _$PendingBrowserSignIns {
  @override
  Map<String, PendingBrowserSignIn> build() => const {};

  void add(ServerInfo server, BrowserSignIn signIn) =>
      state = {...state, signIn.state: (server: server, signIn: signIn)};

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
      if (ref.mounted) state = AsyncError(e, st);
      return null;
    }
  }

  /// Finishes the browser sign-in that [redirect] came back for.
  Future<Account?> completeInBrowser(Uri redirect) => _run(() {
    final pending = ref
        .read(pendingBrowserSignInsProvider.notifier)
        .take(redirect.queryParameters['state']);
    if (pending == null) {
      throw const UnauthorizedException('no sign-in waits for this redirect');
    }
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

  Future<Account?> _run(Future<Account> Function() signIn) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final account = await signIn();
      // Screens go home on success: the app must know the account by then,
      // or home starts once without it.
      await _untilActive(account.id);
      return account;
    });
    if (ref.mounted) state = result;
    return result.value;
  }

  Future<void> _untilActive(AccountId id) async {
    if (!ref.mounted) return;
    final active = Completer<void>();
    final sub = ref.listen(activeAccountProvider, (_, next) {
      if (next.value?.id == id && !active.isCompleted) active.complete();
    }, fireImmediately: true);
    try {
      await active.future;
    } finally {
      sub.close();
    }
  }
}
