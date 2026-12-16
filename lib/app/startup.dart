import 'dart:io';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/database_key.dart';
import 'package:vaani/data/local/open_database.dart';
import 'package:vaani/data/repositories/settings_repository.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/core/logger.dart' show logRedactor;
import 'package:vaani/features/logging/providers/log_redaction.dart'
    show seedLogRedactor;
import 'package:vaani/settings/app_settings_provider.dart'
    show loadAppSettings, storedAppSettingsProvider;
import 'package:vaani/settings/models/app_settings.dart' show AppSettings;

final _logger = Logger('startup');

/// What has to be open before any provider that reads data.
typedef AppStores = ({
  VaaniDatabase database,
  Directory downloads,
  AppSettings settings,
});

/// Opens the encrypted database and the downloads folder in the app support
/// directory, and reads the settings. Throws when the keyring holding the
/// database key can't be read; the key may only be locked for now, so
/// nothing is deleted.
Future<AppStores> openAppStores() async {
  final support = await getApplicationSupportDirectory();
  final file = File(p.join(support.path, databaseFileName));
  final key = await loadDatabaseKey(
    secrets: const PlatformSecretStore(),
    fallback: File('${file.path}.key'),
    database: file,
  );
  final database = await openVaaniDatabase(file, key);
  return (
    database: database,
    downloads: Directory(p.join(support.path, 'downloads')),
    settings: await loadAppSettings(SettingsRepository(database)),
  );
}

/// Opens [open] and then shows [child] with the stores in its
/// [ProviderScope]; while that fails, an error with a retry.
class AppStartup extends HookWidget {
  const AppStartup({
    super.key,
    required this.child,
    this.open = openAppStores,
    this.redactor,
  });

  final Widget child;
  final Future<AppStores> Function() open;

  /// Learns the stored accounts before [child] starts; the app's own by
  /// default.
  final LogRedactor? redactor;

  @override
  Widget build(BuildContext context) {
    final attempt = useState(0);
    final stores = useFuture(
      useMemoized(() async {
        try {
          final stores = await open();
          await seedLogRedactor(stores.database, redactor ?? logRedactor);
          return stores;
        } catch (e, st) {
          _logger.severe('Could not open the app data', e, st);
          rethrow;
        }
      }, [attempt.value]),
    );
    if (stores.data case final stores?) {
      return ProviderScope(
        overrides: [
          vaaniDatabaseProvider.overrideWithValue(stores.database),
          downloadsDirectoryProvider.overrideWithValue(stores.downloads),
          storedAppSettingsProvider.overrideWithValue(stores.settings),
        ],
        child: child,
      );
    }
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: stores.hasError
              ? _OpenFailed(onRetry: () => attempt.value++)
              : const CircularProgressIndicator(),
        ),
      ),
    );
  }
}

class _OpenFailed extends StatelessWidget {
  const _OpenFailed({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 48),
          const SizedBox(height: 16),
          Text(
            "Can't open Vaani's data",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Its key is kept in the system keyring. Unlock the keyring, '
            'then try again.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
