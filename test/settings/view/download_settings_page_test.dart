import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/settings/view/app_settings_page.dart';
import 'package:vaani/settings/view/download_settings_page.dart';

import '../../data/fakes.dart';

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

void main() {
  late FakeNotificationPermission permission;

  Future<void> pump(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(1000, 4000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          notificationPermissionProvider.overrideWithValue(permission),
        ],
        child: MaterialApp(home: page),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder dot() => find.byWidgetPredicate((w) => w is Badge && w.isLabelVisible);

  testWidgets('the download settings row has a dot while notifications are '
      'not allowed', (tester) async {
    permission = FakeNotificationPermission();
    await pump(tester, const AppSettingsPage());
    expect(dot(), findsOneWidget);
  });

  testWidgets('allowed, the row has no dot', (tester) async {
    permission = FakeNotificationPermission(granted: true);
    await pump(tester, const AppSettingsPage());
    expect(find.text('Download Settings'), findsOneWidget);
    expect(dot(), findsNothing);
  });

  testWidgets('tapping the notice asks, and once allowed it goes away', (
    tester,
  ) async {
    permission = FakeNotificationPermission()..answers.addAll([false, true]);
    await pump(tester, const DownloadSettingsPage());

    await tester.tap(find.text('Allow notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Allow notifications'), findsOneWidget);

    await tester.tap(find.text('Allow notifications'));
    await tester.pumpAndSettle();
    expect(permission.settingsOpened, 2);
    expect(find.text('Allow notifications'), findsNothing);
    expect(find.text('Download over Wi-Fi only'), findsOneWidget);
  });
}
