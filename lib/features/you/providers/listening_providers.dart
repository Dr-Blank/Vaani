import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart' show noRetry, statsRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani_domain/vaani_domain.dart';

part 'listening_providers.freezed.dart';
part 'listening_providers.g.dart';

/// The account's listening stats: cached first, then the server's.
@Riverpod(retry: noRetry)
class ListeningStatsView extends _$ListeningStatsView {
  @override
  Stream<ListeningStats> build() async* {
    final repository = await ref.watch(statsRepositoryProvider.future);
    yield* repository.watch();
  }

  /// Asks the server again, reopening a backend that gave up.
  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// The loaded pages of past listening sessions.
@freezed
abstract class SessionPages with _$SessionPages {
  const factory SessionPages({
    required List<ListeningSession> sessions,
    required bool hasMore,
    @Default(false) bool loadingMore,

    /// Why the last page failed; the pages before it stay.
    Object? moreError,
  }) = _SessionPages;
}

/// Past listening sessions, newest first, page 0 at once and more as
/// [loadMore] asks. Not cached: offline it fails.
@Riverpod(retry: noRetry)
class ListeningSessions extends _$ListeningSessions {
  static const pageSize = 20;
  var _nextPage = 1;

  /// Goes up on every build: a page asked for before a refresh must not
  /// land in the list that refresh loads.
  var _generation = 0;

  @override
  Future<SessionPages> build() async {
    _nextPage = 1;
    _generation++;
    final repository = await ref.watch(statsRepositoryProvider.future);
    final page = await repository.sessions(page: 0, limit: pageSize);
    return SessionPages(sessions: page.items, hasMore: page.hasMore);
  }

  /// The next page. After one failed, only a [retry] (the Retry button)
  /// asks again; scrolling would otherwise ask on every frame.
  Future<void> loadMore({bool retry = false}) async {
    // While a refresh loads, the pages shown are the old ones.
    if (state.isLoading) return;
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    if (current.moreError != null && !retry) return;
    final generation = _generation;
    state = AsyncData(current.copyWith(loadingMore: true, moreError: null));
    try {
      final repository = await ref.read(statsRepositoryProvider.future);
      final page = await repository.sessions(page: _nextPage, limit: pageSize);
      if (!ref.mounted || generation != _generation) return;
      _nextPage++;
      // Pages are offsets: a session added while paging slides others
      // across a page edge, and the same one would show twice.
      final seen = {for (final s in current.sessions) s.id};
      state = AsyncData(
        current.copyWith(
          sessions: [
            ...current.sessions,
            for (final s in page.items)
              if (seen.add(s.id)) s,
          ],
          hasMore: page.hasMore,
          loadingMore: false,
          moreError: null,
        ),
      );
    } on Object catch (e) {
      if (!ref.mounted || generation != _generation) return;
      state = AsyncData(current.copyWith(loadingMore: false, moreError: e));
    }
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}
