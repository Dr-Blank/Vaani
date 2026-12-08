import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'reconnect.g.dart';

/// Fires when the app comes back to the foreground or a network comes up:
/// moments when a server that could not be reached may answer again.
@Riverpod(keepAlive: true)
Raw<Stream<void>> reconnectChances(Ref ref) {
  final chances = StreamController<void>.broadcast();
  final lifecycle = AppLifecycleListener(onResume: () => chances.add(null));
  final network = Connectivity().onConnectivityChanged
      .where((results) => results.any((r) => r != ConnectivityResult.none))
      .listen((_) => chances.add(null));
  ref.onDispose(() {
    lifecycle.dispose();
    unawaited(network.cancel());
    unawaited(chances.close());
  });
  return chances.stream;
}

/// Opens the backend again on each [reconnectChances]. Listen to it from the
/// app root.
@Riverpod(keepAlive: true)
void backendReconnect(Ref ref) {
  final chances = ref
      .watch(reconnectChancesProvider)
      .listen((_) => reopenIfGaveUp(ref));
  ref.onDispose(chances.cancel);
}

/// Opens the backend again if it has given up on an unreachable server; an
/// open backend, one still retrying, or one refused is left alone.
void reopenIfGaveUp(Ref ref) {
  if (ref.read(backendProvider) case AsyncError(
    error: NetworkException() || ServerException(),
  )) {
    ref.invalidate(backendProvider);
  }
}
