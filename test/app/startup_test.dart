import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/app/startup.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/settings/app_settings_provider.dart'
    show appSettingsProvider;
import 'package:vaani/settings/models/app_settings.dart';
import 'package:vaani_domain/vaani_domain.dart' show BackendKind;

import '../data/fakes.dart';

void main() {
  testWidgets('a locked keyring shows a retry that opens the app once it '
      'works', (tester) async {
    final db = memoryDatabase();
    addTearDown(db.close);
    var attempts = 0;
    Future<AppStores> open() async {
      if (attempts++ == 0) throw Exception('keyring locked');
      return (
        database: db,
        downloads: Directory.systemTemp,
        settings: const AppSettings(),
      );
    }

    await tester.pumpWidget(
      AppStartup(
        open: open,
        child: Consumer(
          builder: (context, ref, _) => MaterialApp(
            home: Text(
              identical(ref.watch(vaaniDatabaseProvider), db) ? 'ready' : '?',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("Can't open Vaani's data"), findsOneWidget);
    expect(find.text('ready'), findsNothing);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('ready'), findsOneWidget);
    expect(attempts, 2);
  });

  testWidgets('the app reads the settings opened with the stores', (
    tester,
  ) async {
    final db = memoryDatabase();
    addTearDown(db.close);
    const dark = AppSettings(
      themeSettings: ThemeSettings(themeMode: ThemeMode.dark),
    );

    await tester.pumpWidget(
      AppStartup(
        open: () async =>
            (database: db, downloads: Directory.systemTemp, settings: dark),
        child: Consumer(
          builder: (context, ref, _) => MaterialApp(
            home: Text('${ref.watch(appSettingsProvider).themeSettings}'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('ThemeMode.dark'), findsOneWidget);
  });

  testWidgets('stored accounts are hidden from logs before the app shows', (
    tester,
  ) async {
    final db = memoryDatabase();
    addTearDown(db.close);
    await tester.runAsync(
      () => db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(
              id: 'a1',
              kind: BackendKind.memory,
              serverUrl: Uri.parse('https://abs.example.org'),
              userId: 'user-uuid-1',
              username: 'alice',
            ),
          ),
    );
    final redactor = LogRedactor(hideIdentity: true);
    String? seenAtStart;

    await tester.pumpWidget(
      AppStartup(
        open: () async => (
          database: db,
          downloads: Directory.systemTemp,
          settings: const AppSettings(),
        ),
        redactor: redactor,
        child: Builder(
          builder: (_) {
            seenAtStart ??= redactor.redact('alice on abs.example.org');
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.runAsync(() => pumpEventQueue());
    await tester.pumpAndSettle();

    expect(seenAtStart, '<user-1> on <host-1>');
  });
}
