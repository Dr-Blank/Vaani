import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:vaani/app/backend_gate.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/app/reconnect.dart';
import 'package:vaani/app/startup.dart';
import 'package:vaani/db/storage.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart';
import 'package:vaani/features/logging/core/logger.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
import 'package:vaani/features/playback_reporting/providers/playback_reporter_provider.dart';
import 'package:vaani/features/player/core/init.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart'
    show audiobookPlayerProvider, simpleAudiobookPlayerProvider;
import 'package:vaani/features/shake_detection/providers/shake_detector.dart';
import 'package:vaani/features/sleep_timer/providers/sleep_timer_provider.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/theme/providers/system_theme_provider.dart';
import 'package:vaani/theme/providers/theme_from_cover_provider.dart';
import 'package:vaani/theme/theme.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

final appLogger = Logger('vaani');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Configure the root Logger
  await initLogging();

  // initialize the storage
  await initStorage();

  // initialize audio player
  await configurePlayer(loadOrCreateAppSettings().notificationSettings);

  // run the app
  runApp(const AppStartup(child: _EagerInitialization(child: MyApp())));
}

var routerConfig = const MyAppRouter().config;

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final needOnboarding = switch (ref.watch(activeAccountProvider)) {
      AsyncData(value: null) => true,
      _ => false,
    };

    if (needOnboarding) {
      routerConfig.goNamed(Routes.onboarding.name);
    }
    final appSettings = ref.watch(appSettingsProvider);
    final themeSettings = appSettings.themeSettings;

    ColorScheme lightColorScheme = brandLightColorScheme;
    ColorScheme darkColorScheme = brandDarkColorScheme;

    final shouldUseHighContrast =
        themeSettings.highContrast || MediaQuery.of(context).highContrast;

    if (shouldUseHighContrast) {
      lightColorScheme = lightColorScheme.copyWith(surface: Colors.white);
      darkColorScheme = darkColorScheme.copyWith(surface: Colors.black);
    }

    if (themeSettings.useMaterialThemeFromSystem) {
      var themes = ref.watch(
        systemThemeProvider(highContrast: shouldUseHighContrast),
      );
      if (themes.value != null) {
        lightColorScheme = themes.value!.$1;
        darkColorScheme = themes.value!.$2;
      }
    }

    if (themeSettings.useCurrentPlayerThemeThroughoutApp) {
      try {
        final player = ref.watch(audiobookPlayerProvider);
        if (player.book != null) {
          final playingId = ItemId(player.book!.libraryItemId);
          final themeLight = ref.watch(
            themeOfLibraryItemProvider(
              playingId,
              highContrast: shouldUseHighContrast,
              brightness: Brightness.light,
            ),
          );
          final themeDark = ref.watch(
            themeOfLibraryItemProvider(
              playingId,
              highContrast: shouldUseHighContrast,
              brightness: Brightness.dark,
            ),
          );
          if (themeLight.value != null && themeDark.value != null) {
            lightColorScheme = themeLight.value!;
            darkColorScheme = themeDark.value!;
          }
        }
      } catch (e) {
        debugPrintStack(stackTrace: StackTrace.current, label: e.toString());
        appLogger.severe('not building with player theme');
        appLogger.severe(e.toString());
      }
    }
    final appThemeLight = ThemeData(
      useMaterial3: true,
      colorScheme: lightColorScheme.harmonized(),
    );
    final appThemeDark = ThemeData(
      useMaterial3: true,
      colorScheme: darkColorScheme.harmonized(),
      brightness: Brightness.dark,
      // TODO bottom sheet theme is not working
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: darkColorScheme.surface,
      ),
    );
    try {
      return MaterialApp.router(
        // debugShowCheckedModeBanner: false,
        theme: appThemeLight,
        darkTheme: appThemeDark,
        themeMode: themeSettings.themeMode,
        routerConfig: routerConfig,
        themeAnimationCurve: Curves.easeInOut,
        builder: (context, child) {
          // Bridge Theme & Localizations for third-party packages still on package:flutter/material.dart
          // ignore: deprecated_member_use
          return MaterialUiCompatibilityBridge(
            child: BackendGate(child: child ?? const SizedBox.shrink()),
          );
        },
      );
    } catch (e) {
      debugPrintStack(stackTrace: StackTrace.current, label: e.toString());
      appLogger.severe(e.toString());

      if (needOnboarding) {
        routerConfig.goNamed(Routes.onboarding.name);
      }
      return const SizedBox.shrink();
    }
  }
}

// https://riverpod.dev/docs/essentials/eager_initialization
// Eagerly initialize providers by watching them.
class _EagerInitialization extends ConsumerWidget {
  const _EagerInitialization({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Eagerly initialize providers by watching them.
    // By using "watch", the provider will stay alive and not be disposed.
    try {
      ref.watch(logRedactionProvider);
      ref.watch(simpleAudiobookPlayerProvider);
      ref.watch(sleepTimerProvider);
      ref.watch(playbackReporterProvider);
      ref.watch(simpleDownloadManagerProvider);
      ref.watch(shakeDetectorProvider);
      ref.watch(backgroundSyncProvider);
      ref.watch(backendReconnectProvider);
    } catch (e) {
      debugPrintStack(stackTrace: StackTrace.current, label: e.toString());
      appLogger.severe(e.toString());
    }

    return child;
  }
}
