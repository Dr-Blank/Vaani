import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/features/onboarding/view/notifications_page.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/settings/view/app_settings_page.dart';
import 'package:vaani/settings/view/download_settings_page.dart';

import '../test/data/fakes.dart';
import 'support/screenshot.dart';

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

void main() {
  for (final (name, granted, page) in const [
    ('notifications-onboarding', false, NotificationsPage()),
    ('notifications-app-settings', false, AppSettingsPage()),
    ('notifications-download-settings', false, DownloadSettingsPage()),
    ('notifications-download-settings-allowed', true, DownloadSettingsPage()),
  ]) {
    testWidgets(name, (tester) async {
      await screenshot(
        tester,
        name,
        page,
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          notificationPermissionProvider.overrideWithValue(
            FakeNotificationPermission(granted: granted),
          ),
        ],
      );
    });
  }
}
