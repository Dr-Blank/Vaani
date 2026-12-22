import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/downloads/free_space.dart';
import 'package:vaani/features/downloads/view/download_action.dart';

void main() {
  testWidgets('a download that does not fit says how much space it needs', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => runDownloadAction(
                  context,
                  'Could not download',
                  (_) async => throw const NotEnoughSpace(
                    needed: 3 * 1024 * 1024,
                    free: 1024 * 1024,
                  ),
                ),
                child: const Text('Download'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();

    expect(find.text('Not enough space'), findsOneWidget);
    expect(find.text('Needs 3 MB, 1 MB free.'), findsOneWidget);
    expect(find.text('Could not download'), findsNothing);
  });
}
