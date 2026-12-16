import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;

import '../data/fakes.dart';

void main() {
  late VaaniDatabase db;

  setUp(() {
    db = memoryDatabase();
    addTearDown(db.close);
  });

  /// The app as started on [db]: settings read once, then passed in.
  Future<ProviderContainer> start() async {
    final container = ProviderContainer(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        storedAppSettingsProvider.overrideWithValue(
          await loadAppSettings(SettingsRepository(db)),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('nothing stored starts with the defaults', () async {
    final app = await start();

    expect(app.read(appSettingsProvider), const model.AppSettings());
  });

  test('a change is still there after a restart', () async {
    final first = await start();
    final changed = first
        .read(appSettingsProvider)
        .copyWith
        .themeSettings(themeMode: ThemeMode.dark)
        .copyWith
        .playerSettings(preferredDefaultSpeed: 1.75, speedOptions: [1, 3]);
    first.read(appSettingsProvider.notifier).update(changed);
    await pumpEventQueue();
    first.dispose();

    final second = await start();

    expect(second.read(appSettingsProvider), changed);
  });

  test('settings that no longer read start with the defaults', () async {
    await SettingsRepository(db).saveApp({'themeSettings': 'not settings'});

    final app = await start();

    expect(app.read(appSettingsProvider), const model.AppSettings());
  });
}
