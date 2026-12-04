import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/widgets/collapsing.dart';

const _bodyKey = Key('body');
const _systemNavBarInset = 24.0;

Future<void> _pumpNavBar(WidgetTester tester, {required double collapsed}) =>
    tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(
            padding: EdgeInsets.only(bottom: _systemNavBarInset),
            viewPadding: EdgeInsets.only(bottom: _systemNavBarInset),
          ),
          child: Scaffold(
            body: const SizedBox.expand(key: _bodyKey),
            bottomNavigationBar: Collapsing(
              collapsed: collapsed,
              child: NavigationBar(
                height: 64,
                destinations: const [
                  NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                  NavigationDestination(
                    icon: Icon(Icons.search),
                    label: 'Find',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

Future<void> _pumpButtonsRow(
  WidgetTester tester, {
  required double collapsed,
}) => tester.pumpWidget(
  MaterialApp(
    home: Center(
      child: SizedBox(
        width: 100,
        child: Row(
          children: [
            const Expanded(child: SizedBox(key: _bodyKey)),
            Collapsing(
              collapsed: collapsed,
              axis: Axis.horizontal,
              child: const SizedBox(width: 120, height: 48),
            ),
          ],
        ),
      ),
    ),
  ),
);

void main() {
  group('vertical, as the bottom bar', () {
    testWidgets('collapsed bar gives the body the full screen, system inset '
        'included', (tester) async {
      await _pumpNavBar(tester, collapsed: 1);

      final screen = tester.getRect(find.byType(Scaffold));
      expect(tester.getRect(find.byKey(_bodyKey)).bottom, screen.bottom);
    });

    testWidgets('shown bar sits above the system inset', (tester) async {
      await _pumpNavBar(tester, collapsed: 0);

      final screen = tester.getRect(find.byType(Scaffold));
      expect(
        tester.getRect(find.byKey(_bodyKey)).bottom,
        screen.bottom - 64 - _systemNavBarInset,
      );
    });
  });

  group('horizontal, as trailing buttons', () {
    testWidgets('wider than the row does not overflow once collapsed', (
      tester,
    ) async {
      await _pumpButtonsRow(tester, collapsed: 1);

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byKey(_bodyKey)).width, 100);
    });

    testWidgets('half collapsed takes half its width', (tester) async {
      await _pumpButtonsRow(tester, collapsed: 0.5);

      expect(tester.getSize(find.byType(Collapsing)).width, 60);
    });
  });
}
