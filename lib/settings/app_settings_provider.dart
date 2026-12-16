import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;

part 'app_settings_provider.g.dart';

final _logger = Logger('AppSettingsProvider');

/// The stored settings, or the defaults when none are stored or they can't
/// be read.
Future<model.AppSettings> loadAppSettings(SettingsRepository repo) async {
  try {
    if (await repo.app() case final json?) {
      return model.AppSettings.fromJson(json);
    }
  } catch (e, st) {
    _logger.warning('Stored settings unreadable; using the defaults', e, st);
  }
  return const model.AppSettings();
}

/// The settings read at startup (see [loadAppSettings]), passed in as an
/// override so that [AppSettings] can be read without waiting.
@Riverpod(keepAlive: true)
model.AppSettings storedAppSettings(Ref ref) =>
    throw UnimplementedError('override storedAppSettingsProvider at startup');

@Riverpod(keepAlive: true)
class AppSettings extends _$AppSettings {
  @override
  model.AppSettings build() {
    listenSelf((_, next) => _save(next));
    return ref.watch(storedAppSettingsProvider);
  }

  Future<void> _save(model.AppSettings settings) async {
    try {
      await ref.read(settingsRepositoryProvider).saveApp(settings.toJson());
    } catch (e, st) {
      _logger.severe('Could not save the settings', e, st);
    }
  }

  void update(model.AppSettings newSettings) {
    state = newSettings;
  }

  void reset() {
    state = const model.AppSettings();
  }
}

// SleepTimerSettings provider but only rebuilds when the sleep timer settings change
@Riverpod(keepAlive: true)
class SleepTimerSettings extends _$SleepTimerSettings {
  @override
  model.SleepTimerSettings build() {
    final settings = ref.read(appSettingsProvider).sleepTimerSettings;
    state = settings;
    ref.listen(appSettingsProvider, (a, b) {
      if (a?.sleepTimerSettings != b.sleepTimerSettings) {
        state = b.sleepTimerSettings;
      }
    });
    return state;
  }
}
