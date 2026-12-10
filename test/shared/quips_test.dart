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

  group('pickFittingQuip', () {
    const quips = ['tiny', 'a fair bit longer', 'mid size'];
    double width(String quip) => quip.length * 10.0;

    test('picks only quips that fit, and every one of them', () {
      final seen = {
        for (var roll = 0.0; roll < 1; roll += 0.01)
          pickFittingQuip(quips, roll: roll, maxWidth: 80, width: width),
      };
      expect(seen, {'tiny', 'mid size'});
    });

    test('with room for all, any quip can be picked', () {
      final seen = {
        for (var roll = 0.0; roll < 1; roll += 0.01)
          pickFittingQuip(quips, roll: roll, maxWidth: 1000, width: width),
      };
      expect(seen, quips.toSet());
    });

    test('the same roll and room give the same quip', () {
      String pick() =>
          pickFittingQuip(quips, roll: 0.7, maxWidth: 80, width: width);
      expect(pick(), pick());
    });

    test('when none fits, picks the narrowest', () {
      for (final roll in [0.0, 0.5, 0.99]) {
        expect(
          pickFittingQuip(quips, roll: roll, maxWidth: 10, width: width),
          'tiny',
        );
      }
    });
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
