import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:vaani_domain/vaani_domain.dart' show Paged;

part 'pager.freezed.dart';

final _logger = Logger('Pager');

/// The loaded pages of a list that loads more as it scrolls.
@freezed
abstract class Pages<T> with _$Pages<T> {
  const factory Pages({
    required List<T> items,

    /// Null when the backend does not count.
    int? total,
    required bool hasMore,
    @Default(false) bool loadingMore,

    /// Why the last page failed; the pages before it stay.
    Object? moreError,
  }) = _Pages<T>;
}

/// Keeps the pages of one list for a notifier: page 0 comes from its build,
/// later pages from [loadMore]. Call [reset] at the start of every build.
class Pager<T> {
  Pager({required this.idOf});

  /// Pages are offsets: an item added or removed while paging slides others
  /// across a page edge, so the same item can come twice; it shows once.
  final Object? Function(T item) idOf;

  Paged<T>? _first;
  final _later = <T>[];
  var _nextPage = 1;
  var _laterHasMore = true;
  var _loadingMore = false;
  Object? _moreError;

  /// Goes up on every [reset]: a page asked for before a refresh must not
  /// land in the list that refresh loads.
  var _generation = 0;

  void reset() {
    _generation++;
    _first = null;
    _later.clear();
    _nextPage = 1;
    _laterHasMore = true;
    _loadingMore = false;
    _moreError = null;
  }

  /// Page 0 as it is now. It may change (the server's after the cached one)
  /// while later pages load; those stay.
  Pages<T> showFirst(Paged<T> page) {
    _first = page;
    return _pages();
  }

  Pages<T> _pages() {
    final first = _first!;
    final seen = <Object?>{};
    return Pages(
      items: [
        for (final item in [...first.items, ..._later])
          if (seen.add(idOf(item))) item,
      ],
      total: first.total,
      hasMore: _nextPage == 1 ? first.hasMore : _laterHasMore,
      loadingMore: _loadingMore,
      moreError: _moreError,
    );
  }

  /// Fetches page [_nextPage] and hands each new state to [emit]. Does
  /// nothing while [refreshing] (the pages shown are the old ones), when
  /// there is no more, while a page loads, or after a failed page unless
  /// [retry] (the Retry button): scrolling would otherwise ask every frame.
  Future<void> loadMore({
    required Future<Paged<T>> Function(int page) fetch,
    required void Function(Pages<T> pages) emit,
    bool retry = false,
    bool refreshing = false,
  }) async {
    if (refreshing || _first == null || _loadingMore) return;
    if (!_pages().hasMore) return;
    if (_moreError != null && !retry) return;
    final generation = _generation;
    _loadingMore = true;
    _moreError = null;
    emit(_pages());
    try {
      final page = await fetch(_nextPage);
      if (generation != _generation) return;
      _later.addAll(page.items);
      _nextPage++;
      _laterHasMore = page.hasMore && page.items.isNotEmpty;
      _loadingMore = false;
      emit(_pages());
    } on Object catch (error, st) {
      // Not only Exceptions: anything left uncaught here would leave the
      // list loading forever.
      _logger.warning('Could not load page $_nextPage', error, st);
      if (generation != _generation) return;
      _loadingMore = false;
      _moreError = error;
      emit(_pages());
    }
  }
}
