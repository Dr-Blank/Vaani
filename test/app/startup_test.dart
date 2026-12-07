import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/app/startup.dart';

import '../data/fakes.dart';

void main() {
  testWidgets('a locked keyring shows a retry that opens the app once it '
      'works', (tester) async {
    final db = memoryDatabase();
    addTearDown(db.close);
    var attempts = 0;
    Future<AppStores> open() async {
      if (attempts++ == 0) throw Exception('keyring locked');
      return (database: db, downloads: Directory.systemTemp);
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
}
