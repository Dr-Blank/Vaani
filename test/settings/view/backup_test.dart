import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/settings/view/backup.dart';

void main() {
  /// Opens the export dialog; the returned future completes when it closes.
  Future<Future<bool?>> openExport(WidgetTester tester) async {
    late Future<bool?> result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => result = showDialog<bool>(
              context: context,
              builder: (_) => const ExportBackupDialog(),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return result;
  }

  testWidgets('export leaves sign-ins out unless asked, and warns when they '
      'go in', (tester) async {
    final result = await openExport(tester);

    expect(find.textContaining('not encrypted'), findsNothing);

    await tester.tap(find.text('Include sign-ins'));
    await tester.pump();
    expect(find.textContaining('not encrypted'), findsOneWidget);

    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });

  testWidgets('export without sign-ins', (tester) async {
    final result = await openExport(tester);

    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    expect(await result, isFalse);
  });

  testWidgets('cancel exports nothing', (tester) async {
    final result = await openExport(tester);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  test('file name carries the date', () {
    expect(
      backupFileName(DateTime(2026, 3, 5)),
      'vaani-backup-2026-03-05.json',
    );
  });
}
