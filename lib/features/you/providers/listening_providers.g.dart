// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listening_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The account's listening stats: cached first, then the server's.

@ProviderFor(ListeningStatsView)
final listeningStatsViewProvider = ListeningStatsViewProvider._();

/// The account's listening stats: cached first, then the server's.
final class ListeningStatsViewProvider
    extends $StreamNotifierProvider<ListeningStatsView, ListeningStats> {
  /// The account's listening stats: cached first, then the server's.
  ListeningStatsViewProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'listeningStatsViewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listeningStatsViewHash();

  @$internal
  @override
  ListeningStatsView create() => ListeningStatsView();
}

String _$listeningStatsViewHash() =>
    r'421e10c6017b39d1b18e48d99d8b8b086ae02ea8';

/// The account's listening stats: cached first, then the server's.

abstract class _$ListeningStatsView extends $StreamNotifier<ListeningStats> {
  Stream<ListeningStats> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ListeningStats>, ListeningStats>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ListeningStats>, ListeningStats>,
              AsyncValue<ListeningStats>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Past listening sessions, newest first, page 0 at once and more as
/// [loadMore] asks. Not cached: offline it fails.

@ProviderFor(ListeningSessions)
final listeningSessionsProvider = ListeningSessionsProvider._();

/// Past listening sessions, newest first, page 0 at once and more as
/// [loadMore] asks. Not cached: offline it fails.
final class ListeningSessionsProvider
    extends $AsyncNotifierProvider<ListeningSessions, SessionPages> {
  /// Past listening sessions, newest first, page 0 at once and more as
  /// [loadMore] asks. Not cached: offline it fails.
  ListeningSessionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'listeningSessionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listeningSessionsHash();

  @$internal
  @override
  ListeningSessions create() => ListeningSessions();
}

String _$listeningSessionsHash() => r'2d3e327dca3ea979e4c05152c8dc6f314905ff14';

/// Past listening sessions, newest first, page 0 at once and more as
/// [loadMore] asks. Not cached: offline it fails.

abstract class _$ListeningSessions extends $AsyncNotifier<SessionPages> {
  FutureOr<SessionPages> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SessionPages>, SessionPages>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SessionPages>, SessionPages>,
              AsyncValue<SessionPages>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
