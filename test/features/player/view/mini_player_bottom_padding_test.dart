import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/features/player/view/mini_player_bottom_padding.dart';

const _contentKey = Key('content');

Future<void> _pump(WidgetTester tester, {required bool playerActive}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [isPlayerActiveProvider.overrideWithValue(playerActive)],
      child: const MaterialApp(
        home: MiniPlayerBottomPadding(child: SizedBox.expand(key: _contentKey)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('content ends above the mini player while a book is loaded', (
    tester,
  ) async {
    await _pump(tester, playerActive: true);

    final screenHeight =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    expect(
      tester.getRect(find.byKey(_contentKey)).bottom,
      screenHeight - playerMinHeight,
    );
  });

  testWidgets('content reaches the bottom when nothing is playing', (
    tester,
  ) async {
    await _pump(tester, playerActive: false);

    final screenHeight =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    expect(tester.getRect(find.byKey(_contentKey)).bottom, screenHeight);
  });
}
