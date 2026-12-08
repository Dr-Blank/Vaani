import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late SnapshotStore store;
  final logger = Logger('test');

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
  });

  Stream<String?> watchName() => store.watch(
    SnapshotKind.library,
    'l',
    (json) => (json! as Map<String, dynamic>)['name'] as String,
  );

  Future<void> putName(String name) =>
      store.put(SnapshotKind.library, 'l', {'name': name});

  test('shows the cached value, then the fetched one', () async {
    await putName('old');
    final refreshed = Completer<void>();

    final names = cachedThenFresh(watchName(), () async {
      await refreshed.future;
      await putName('new');
    }, logger);

    expect(names, emitsInOrder(['old', 'new']));
    refreshed.complete();
  });

  // Drift re-runs a watched query on any write to its table. Passed on, an
  // unrelated write rebuilt every watcher, and a watcher that refreshes on
  // rebuild (home shelves) looped until the test ran out of memory.
  test('writes that leave a snapshot as it was do not emit it again', () async {
    final names = <String?>[];
    final sub = watchName().listen(names.add);
    await putName('a');
    await pumpEventQueue();

    await store.put(SnapshotKind.library, 'other', {'name': 'b'});
    await putName('a');
    await pumpEventQueue();
    await sub.cancel();

    expect(names, [null, 'a']);
  });

  test('a failed refresh keeps the cached value and is not an error', () async {
    await putName('old');

    final names = cachedThenFresh(
      watchName(),
      () async => throw const NetworkException('offline'),
      logger,
    );

    final seen = <String>[];
    final sub = names.listen(seen.add, onError: (Object e) => fail('$e'));
    await pumpEventQueue();
    await sub.cancel();
    expect(seen, ['old']);
  });

  test('a failed refresh with nothing cached is an error', () {
    final names = cachedThenFresh(
      watchName(),
      () async => throw const NetworkException('offline'),
      logger,
    );

    expect(names, emitsError(isA<NetworkException>()));
  });

  test('a snapshot that no longer decodes counts as missing', () async {
    await store.put(SnapshotKind.library, 'l', {'renamed': 1});

    expect(
      await store.read(
        SnapshotKind.library,
        'l',
        (json) => Library.fromJson(json! as Map<String, dynamic>),
      ),
      isNull,
    );
  });

  test('snapshots belong to their account', () async {
    final other = SnapshotStore(db, await addAccount(db, 'acc2'));
    await putName('mine');

    expect(await other.has(SnapshotKind.library, 'l'), false);

    await (db.delete(db.accounts)..where((a) => a.id.equals('acc1'))).go();
    expect(await db.select(db.cachedSnapshots).get(), isEmpty);
  });

  test('calls for the same key share one run', () async {
    final inFlight = InFlight();
    var runs = 0;
    final gate = Completer<void>();
    Future<void> body() async {
      runs++;
      await gate.future;
    }

    final first = inFlight('k', body);
    final second = inFlight('k', body);
    gate.complete();
    await Future.wait([first, second]);
    await inFlight('k', body);

    expect(runs, 2);
  });
}
