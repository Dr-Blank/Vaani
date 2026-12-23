import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/data/downloads/notification_permission.dart';
import 'package:vaani/settings/app_settings_provider.dart';

part 'notification_access.g.dart';

final _logger = Logger('NotificationAccess');

@Riverpod(keepAlive: true)
NotificationPermission notificationPermission(Ref ref) =>
    const NotificationPermission();

/// Whether the app may show notifications. Checked again when the app comes
/// back, as it can change in the system's settings.
@Riverpod(keepAlive: true)
class NotificationAccess extends _$NotificationAccess {
  @override
  Future<bool> build() async {
    final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);
    try {
      return await ref.watch(notificationPermissionProvider).isGranted();
    } on Exception catch (e, st) {
      // Unknown, so nobody is nagged about it.
      _logger.warning('Could not read the notification permission', e, st);
      return true;
    }
  }

  /// Whether the sign-in still has to explain and ask.
  Future<bool> shouldExplain() async =>
      !ref
          .read(appSettingsProvider)
          .downloadSettings
          .askedNotificationsAtSignIn &&
      !await future;

  /// Asks after the explanation at sign-in, or with [ask] false only notes
  /// that it was shown.
  Future<void> answerAtSignIn({required bool ask}) async {
    final settings = ref.read(appSettingsProvider);
    ref
        .read(appSettingsProvider.notifier)
        .update(
          settings.copyWith.downloadSettings(askedNotificationsAtSignIn: true),
        );
    if (ask) await _ask((permission) => permission.request());
  }

  /// Asks when the first download starts, and never at a later one.
  Future<void> askAtFirstDownload() async {
    if (await future) return;
    final settings = ref.read(appSettingsProvider);
    if (settings.downloadSettings.askedNotificationsAtDownload) return;
    ref
        .read(appSettingsProvider.notifier)
        .update(
          settings.copyWith.downloadSettings(
            askedNotificationsAtDownload: true,
          ),
        );
    await _ask((permission) => permission.request());
  }

  /// Asks because the user wants it, in the system's settings if need be.
  Future<void> enable() =>
      _ask((permission) => permission.requestOrOpenSettings());

  Future<void> _ask(
    Future<bool> Function(NotificationPermission permission) ask,
  ) async {
    try {
      final granted = await ask(ref.read(notificationPermissionProvider));
      _logger.info('Notifications ${granted ? 'allowed' : 'not allowed'}');
      state = AsyncData(granted);
    } on Exception catch (e, st) {
      _logger.warning('Could not ask for notifications', e, st);
    }
  }
}
