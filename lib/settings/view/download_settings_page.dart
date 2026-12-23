import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/view/simple_settings_page.dart';

class DownloadSettingsPage extends ConsumerWidget {
  const DownloadSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appSettings = ref.watch(appSettingsProvider);
    final settings = appSettings.downloadSettings;
    final update = ref.read(appSettingsProvider.notifier).update;
    // Not shown until it is known.
    final notifications = ref.watch(notificationAccessProvider).value ?? true;

    return SimpleSettingsPage(
      title: const Text('Download Settings'),
      sections: [
        if (!notifications)
          CustomSettingsSection(
            child: _AllowNotificationsCard(
              onTap: ref.read(notificationAccessProvider.notifier).enable,
            ),
          ),
        SettingsSection(
          margin: const EdgeInsetsDirectional.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
          tiles: [
            SettingsTile.switchTile(
              title: const Text('Download over Wi-Fi only'),
              leading: const Icon(Icons.wifi_rounded),
              description: const Text(
                'Wait for Wi-Fi instead of using mobile data',
              ),
              initialValue: settings.requiresWiFi,
              onToggle: (value) => update(
                appSettings.copyWith.downloadSettings(requiresWiFi: value),
              ),
            ),
            SettingsTile.switchTile(
              title: const Text('Remove finished books'),
              leading: const Icon(Icons.auto_delete_outlined),
              description: const Text(
                "Delete a book's download once you have listened to the end",
              ),
              initialValue: settings.removeWhenFinished,
              onToggle: (value) => update(
                appSettings.copyWith.downloadSettings(
                  removeWhenFinished: value,
                ),
              ),
            ),
            SettingsTile.switchTile(
              title: const Text('Resume paused downloads'),
              leading: const Icon(Icons.play_circle_outline_rounded),
              description: const Text(
                'Resume paused downloads when the app opens',
              ),
              initialValue: settings.resumePausedOnStart,
              onToggle: (value) => update(
                appSettings.copyWith.downloadSettings(
                  resumePausedOnStart: value,
                ),
              ),
            ),
            SettingsTile.switchTile(
              title: const Text('Retry failed downloads'),
              leading: const Icon(Icons.refresh_rounded),
              description: const Text(
                'Retry failed downloads automatically when the network is back',
              ),
              initialValue: settings.retryFailedAutomatically,
              onToggle: (value) => update(
                appSettings.copyWith.downloadSettings(
                  retryFailedAutomatically: value,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// A hint, not a setting, so it is shaded and stands apart from them.
class _AllowNotificationsCard extends StatelessWidget {
  const _AllowNotificationsCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSecondaryContainer;
    return Card.filled(
      color: theme.colorScheme.secondaryContainer,
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        iconColor: color,
        textColor: color,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: const Icon(Icons.notifications_off_outlined),
        title: const Text('Allow notifications'),
        subtitle: const Text(
          'Follow downloads, and pause or cancel them, from outside the app',
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
