import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart'
    as model;
import 'package:vaani/features/per_book_settings/models/nullable_player_settings.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

void main() {
  late VaaniDatabase db;
  late ProviderContainer container;
  const book = 'li1';
  const fast = model.BookSettings(
    bookId: book,
    playerSettings: NullablePlayerSettings(preferredDefaultSpeed: 1.5),
  );

  ProviderContainer start() => ProviderContainer.test(
    overrides: [vaaniDatabaseProvider.overrideWithValue(db)],
  )..listen(activeAccountProvider, (_, _) {});

  setUp(() {
    db = memoryDatabase();
    addTearDown(db.close);
    container = start();
  });

  Future<model.BookSettings> settings() =>
      container.read(bookSettingsProvider(book).future);

  Future<void> activate(String account) async {
    await container
        .read(accountRepositoryProvider)
        .setActive(await addAccount(db, account));
    await pumpEventQueue();
  }

  test('a saved choice is read back after a restart', () async {
    await activate('one');
    await settings();
    await container.read(bookSettingsProvider(book).notifier).save(fast);
    container.dispose();
    container = start();

    expect(await settings(), fast);
  });

  test("another account doesn't get this account's choice", () async {
    await activate('one');
    await settings();
    await container.read(bookSettingsProvider(book).notifier).save(fast);

    await activate('two');

    expect(await settings(), const model.BookSettings(bookId: book));
  });

  test('a change made while the stored choice is still loading builds on '
      'it', () async {
    await activate('one');
    await settings();
    await container.read(bookSettingsProvider(book).notifier).save(fast);
    container.dispose();
    container = start();

    // Not waited for: the stored choice is still being read.
    await container
        .read(bookSettingsProvider(book).notifier)
        .edit((s) => s.copyWith.playerSettings(preferredDefaultVolume: 0.5));

    final edited = await settings();
    expect(edited.playerSettings.preferredDefaultSpeed, 1.5);
    expect(edited.playerSettings.preferredDefaultVolume, 0.5);
  });

  test('signed out: nothing chosen, and nothing is kept', () async {
    await settings();
    await container.read(bookSettingsProvider(book).notifier).save(fast);

    expect(await db.select(db.itemSettings).get(), isEmpty);
  });
}
