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
    listenSelf((previous, next) {
      if (previous != null) _logChanges(previous, next);
      _save(next);
    });
    return ref.watch(storedAppSettingsProvider);
  }

  /// Which settings changed and to what: names and values of the changed
  /// entries only, one level down from the groups.
  void _logChanges(model.AppSettings before, model.AppSettings after) {
    try {
      final a = before.toJson();
      final b = after.toJson();
      for (final group in b.keys) {
        if (a[group] == b[group]) continue;
        final old = a[group];
        final now = b[group];
        if (old is Map && now is Map) {
          for (final key in now.keys) {
            if (old[key] != now[key]) {
              _logger.info('Setting $group.$key: ${old[key]} -> ${now[key]}');
            }
          }
        } else {
          _logger.info('Setting $group: $old -> $now');
        }
      }
    } catch (e, st) {
      _logger.fine('Could not tell which settings changed', e, st);
    }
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
