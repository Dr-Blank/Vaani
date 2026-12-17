import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/paging/pager.dart';
import 'package:vaani_domain/vaani_domain.dart';

Paged<String> _page(int page, List<String> items, {int total = 4}) =>
    Paged(items: items, page: page, limit: 2, total: total);

void main() {
  late Pager<String> pager;
  late List<Pages<String>> emitted;

  setUp(() {
    pager = Pager<String>(idOf: (s) => s)..reset();
    emitted = [];
  });

  Future<void> more(
    Future<Paged<String>> Function(int page) fetch, {
    bool retry = false,
    bool refreshing = false,
  }) => pager.loadMore(
    fetch: fetch,
    emit: emitted.add,
    retry: retry,
    refreshing: refreshing,
  );

  test('adds the next page, showing an item that slid onto it once', () async {
    pager.showFirst(_page(0, ['a', 'b']));

    await more((page) async => _page(page, ['b', 'c']));

    expect(emitted.last.items, ['a', 'b', 'c']);
    expect(emitted.last.hasMore, isFalse);
    expect(emitted.last.loadingMore, isFalse);
  });

  test('after a failed page only retry asks again', () async {
    pager.showFirst(_page(0, ['a', 'b']));
    var asked = 0;
    Future<Paged<String>> failing(int page) async {
      asked++;
      throw const NetworkException('offline');
    }

    await more(failing);
    await more(failing);
    expect(asked, 1);
    expect(emitted.last.moreError, isA<NetworkException>());

    await more((page) async => _page(page, ['c', 'd']), retry: true);
    expect(emitted.last.items, ['a', 'b', 'c', 'd']);
    expect(emitted.last.moreError, isNull);
  });

  test('a page asked for before a reset is dropped', () async {
    pager.showFirst(_page(0, ['a', 'b']));
    final held = Completer<Paged<String>>();

    final late = more((_) => held.future);
    pager
      ..reset()
      ..showFirst(_page(0, ['x', 'y']));
    held.complete(_page(1, ['c', 'd']));
    await late;

    expect(emitted.last.loadingMore, isTrue, reason: 'only the start emitted');
    expect(pager.showFirst(_page(0, ['x', 'y'])).items, ['x', 'y']);
  });

  test('asks nothing while the list is refreshing', () async {
    pager.showFirst(_page(0, ['a', 'b']));
    var asked = 0;

    await more((page) async {
      asked++;
      return _page(page, ['c']);
    }, refreshing: true);

    expect(asked, 0);
    expect(emitted, isEmpty);
  });
}
