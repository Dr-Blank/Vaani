import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/shared/widgets/fill_then_overflow.dart';

const _topKey = Key('top');
const _bottomKey = Key('bottom');

Future<void> _pump(WidgetTester tester, {required double height}) =>
    tester.pumpWidget(
      Center(
        child: SizedBox(
          height: height,
          width: 100,
          child: const FillThenOverflow(
            child: Column(
              children: [
                SizedBox(key: _topKey, height: 100),
                Spacer(),
                SizedBox(key: _bottomKey, height: 100),
              ],
            ),
          ),
        ),
      ),
    );

void main() {
  testWidgets('content taller than the space is cut off without an error', (
    tester,
  ) async {
    await _pump(tester, height: 120);

    expect(tester.takeException(), isNull);
    final box = tester.getRect(find.byType(FillThenOverflow));
    expect(tester.getRect(find.byKey(_topKey)).top, box.top);
    expect(tester.getRect(find.byKey(_bottomKey)).top, box.top + 100);
  });

  testWidgets('spare room goes to the spacers', (tester) async {
    await _pump(tester, height: 500);

    final box = tester.getRect(find.byType(FillThenOverflow));
    expect(tester.getRect(find.byKey(_bottomKey)).bottom, box.bottom);
  });
}
