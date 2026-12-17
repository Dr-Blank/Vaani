import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart' show noRetry, statsRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani/shared/paging/pager.dart';
import 'package:vaani_domain/vaani_domain.dart';

export 'package:vaani/shared/paging/pager.dart' show Pages;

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

  /// [refresh], finishing once the server has answered; throws when it
  /// could not.
  Future<void> refreshFromServer() async {
    final repository = ref.read(statsRepositoryProvider.future);
    refresh();
    await (await repository).refresh();
  }
}

/// The loaded pages of past listening sessions.
typedef SessionPages = Pages<ListeningSession>;

/// Past listening sessions, newest first, page 0 at once and more as
/// [loadMore] asks. Not cached: offline it fails.
@Riverpod(retry: noRetry)
class ListeningSessions extends _$ListeningSessions {
  static const pageSize = 20;
  final _pager = Pager<ListeningSession>(idOf: (session) => session.id);

  @override
  Future<SessionPages> build() async {
    _pager.reset();
    final repository = await ref.watch(statsRepositoryProvider.future);
    return _pager.showFirst(
      await repository.sessions(page: 0, limit: pageSize),
    );
  }

  /// The next page; see [Pager.loadMore].
  Future<void> loadMore({bool retry = false}) => _pager.loadMore(
    retry: retry,
    refreshing: state.isLoading,
    fetch: _fetch,
    emit: (pages) {
      if (ref.mounted) state = AsyncData(pages);
    },
  );

  Future<Paged<ListeningSession>> _fetch(int page) async {
    final repository = await ref.read(statsRepositoryProvider.future);
    return repository.sessions(page: page, limit: pageSize);
  }

  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}
