import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart'
    as model;
import 'package:vaani/features/per_book_settings/models/nullable_player_settings.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/backup_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;

import '../data/fakes.dart';
import '../data/seed.dart';

void main() {
  const dark = model.AppSettings(
    themeSettings: model.ThemeSettings(themeMode: ThemeMode.dark),
  );
  final fast = model.BookSettings(
    bookId: alpha.value,
    playerSettings: const NullablePlayerSettings(preferredDefaultSpeed: 1.5),
  );

  ProviderContainer start(VaaniDatabase db) {
    final container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        storedAppSettingsProvider.overrideWithValue(const model.AppSettings()),
      ],
    )..listen(activeAccountProvider, (_, _) {});
    return container;
  }

  Future<String> backupOfUsedDevice() async {
    final db = memoryDatabase();
    addTearDown(db.close);
    final app = start(db);
    await app
        .read(accountRepositoryProvider)
        .setActive(await addAccount(db, 'one'));
    await pumpEventQueue();
    app.read(appSettingsProvider.notifier).update(dark);
    await app.read(bookSettingsProvider(alpha.value).future);
    await app.read(bookSettingsProvider(alpha.value).notifier).save(fast);
    await pumpEventQueue();
    return app
        .read(backupActionsProvider.notifier)
        .export(includeCredentials: false);
  }

  test('a restore shows at once in the running app', () async {
    final text = await backupOfUsedDevice();
    final db = memoryDatabase();
    addTearDown(db.close);
    final app = start(db);
    // Read before the restore, so a stale copy would be kept.
    expect(
      await app.read(bookSettingsProvider(alpha.value).future),
      model.BookSettings(bookId: alpha.value),
    );

    await app.read(backupActionsProvider.notifier).restore(text);
    await pumpEventQueue();

    expect(app.read(appSettingsProvider), dark);
    expect(await app.read(bookSettingsProvider(alpha.value).future), fast);
  });

  test('settings the app cannot read change nothing', () async {
    final text = await backupOfUsedDevice();
    final json = jsonDecode(text) as Map<String, dynamic>;
    json['settings'] = {'themeSettings': 'not settings'};
    final db = memoryDatabase();
    addTearDown(db.close);
    final app = start(db);

    await expectLater(
      app.read(backupActionsProvider.notifier).restore(jsonEncode(json)),
      throwsA(isA<FormatException>()),
    );

    expect(await db.select(db.accounts).get(), isEmpty);
    expect(app.read(appSettingsProvider), const model.AppSettings());
  });
}
