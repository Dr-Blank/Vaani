import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

void main() {
  late VaaniDatabase db;
  late AccountId account;
  late MemoryBackend backend;
  late TestClock clock;

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    account = await addAccount(db);
    backend = MemoryBackend(librarySeed());
    clock = TestClock();
  });

  ProgressRepository repo() =>
      ProgressRepository(db, account, () async => backend, clock: clock.call);

  Future<bool> pending(ItemId item) async => (await (db.select(
    db.localProgress,
  )..where((p) => p.itemId.equals(item.value))).getSingle()).pending;

  test('a change made offline reaches the server on the next sync', () async {
    backend.offline = true;
    final progress = repo();
    final change = progressAt(alpha, const Duration(minutes: 7), t0);

    await progress.save(change);
    await pumpEventQueue();
    expect(await progress.get(alpha), change);
    expect(await pending(alpha), true);

    backend.offline = false;
    await progress.sync();

    expect(await backend.progress.get(alpha), change);
    expect(await pending(alpha), false);
  });

  test('a newer change on the server beats an older one here', () async {
    backend.offline = true;
    final progress = repo();
    await progress.save(progressAt(alpha, const Duration(minutes: 7), t0));
    final newer = progressAt(
      alpha,
      const Duration(minutes: 40),
      t0.add(const Duration(hours: 1)),
    );
    backend.offline = false;
    await backend.progress.update(newer);

    await progress.sync();

    expect(await progress.get(alpha), newer);
    expect(await backend.progress.get(alpha), newer);
    expect(await pending(alpha), false);
  });

  test('on a tie the device wins', () async {
    final server = progressAt(alpha, const Duration(minutes: 40), t0);
    await backend.progress.update(server);
    backend.offline = true;
    final progress = repo();
    final local = progressAt(alpha, const Duration(minutes: 7), t0);
    await progress.save(local);
    backend.offline = false;

    await progress.sync();

    expect(await backend.progress.get(alpha), local);
  });

  test('a sync takes what changed on the server', () async {
    final server = progressAt(beta, const Duration(minutes: 3), t0);
    await backend.progress.update(server);

    await repo().sync();

    expect(await repo().get(beta), server);
  });

  test('an older pushed update does not replace a newer one here', () async {
    final progress = repo();
    final local = progressAt(alpha, const Duration(minutes: 9), t0);
    await progress.save(local);

    await progress.applyRemote(
      progressAt(alpha, const Duration(minutes: 1), t0.subtract(_minute)),
    );
    expect(await progress.get(alpha), local);

    final newer = progressAt(
      alpha,
      const Duration(minutes: 20),
      t0.add(_minute),
    );
    await progress.applyRemote(newer);
    expect(await progress.get(alpha), newer);
  });

  test('progress of an item gone from the server is dropped, the rest is '
      'sent', () async {
    backend.offline = true;
    final progress = repo();
    await progress.save(progressAt(const ItemId('gone'), _minute, t0));
    await progress.save(progressAt(alpha, _minute, t0));
    backend.offline = false;

    await progress.sync();

    expect((await backend.progress.get(alpha))?.position, _minute);
    expect(await pending(alpha), false);
    expect(await pending(const ItemId('gone')), false);
  });

  test('a position the server got through playback is not sent again, but '
      'an earlier pending change stays pending', () async {
    final progress = repo();
    backend.offline = true;
    await progress.save(progressAt(alpha, _minute, t0));

    await progress.savePosition(
      alpha,
      null,
      position: const Duration(minutes: 2),
      duration: const Duration(hours: 1),
      pending: false,
    );

    expect(await pending(alpha), true);
    expect((await progress.get(alpha))?.position, const Duration(minutes: 2));
  });

  test('reaching the end marks the item finished', () async {
    final progress = repo();

    final saved = await progress.savePosition(
      alpha,
      null,
      position: const Duration(hours: 1),
      duration: const Duration(hours: 1),
      pending: false,
    );

    expect(saved.isFinished, true);
    expect(saved.finishedAt, t0);
    expect(saved.fraction, 1);
  });

  test('progress belongs to its account', () async {
    await repo().save(progressAt(alpha, _minute, t0));
    final other = ProgressRepository(
      db,
      await addAccount(db, 'acc2'),
      () async => backend,
    );

    expect(await other.get(alpha), isNull);
  });
}

const _minute = Duration(minutes: 1);
