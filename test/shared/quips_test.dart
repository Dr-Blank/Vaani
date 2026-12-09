import 'dart:math';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/quips.dart';

void main() {
  test('every list has something to pick', () {
    for (final quips in [
      Quips.unknownLength,
      Quips.unknownSize,
      Quips.unknownFormat,
      Quips.unknownPublished,
      Quips.noDescription,
      Quips.noChapters,
      Quips.noShelves,
      Quips.noSearchResults,
    ]) {
      expect(quips, isNotEmpty);
    }
  });

  test('picks every quip of a list, given enough tries', () {
    final random = Random(1);
    final seen = {
      for (var i = 0; i < 500; i++) pickQuip(Quips.unknownLength, random),
    };
    expect(seen, Quips.unknownLength.toSet());
  });

  testWidgets('a widget keeps its quip across rebuilds', (tester) async {
    final shown = <String>[];
    final rebuild = ValueNotifier(0);
    addTearDown(rebuild.dispose);
    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: rebuild,
        builder: (context, _, _) => HookBuilder(
          builder: (context) {
            shown.add(useQuip(Quips.unknownLength));
            return const SizedBox();
          },
        ),
      ),
    );
    for (var i = 0; i < 20; i++) {
      rebuild.value++;
      await tester.pump();
    }

    expect(shown, hasLength(21));
    expect(shown.toSet(), hasLength(1));
  });
}
