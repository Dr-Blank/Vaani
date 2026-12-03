// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';

void main() {
  testWidgets('ThemeProvider and ThemeSwitcher update material_ui Theme', (
    tester,
  ) async {
    final initialTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
    );
    final nextTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
    );

    Color? observedPrimary;

    await tester.pumpWidget(
      MaterialApp(
        theme: initialTheme,
        home: ThemeProvider(
          initTheme: initialTheme,
          duration: const Duration(milliseconds: 100),
          child: ThemeSwitchingArea(
            child: Scaffold(
              body: ThemeSwitcher(
                builder: (context) {
                  observedPrimary = Theme.of(context).colorScheme.primary;
                  return ElevatedButton(
                    onPressed: () {
                      ThemeSwitcher.of(context).changeTheme(theme: nextTheme);
                    },
                    child: const Text('Switch'),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    expect(observedPrimary, initialTheme.colorScheme.primary);

    await tester.tap(find.text('Switch'));
    await tester.pump();
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();

    expect(observedPrimary, nextTheme.colorScheme.primary);
  });

  testWidgets(
    'MaterialUiCompatibilityBridge forwards theme to legacy widgets',
    (tester) async {
      final modernTheme = ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      );

      Color? legacyPrimary;

      await tester.pumpWidget(
        MaterialApp(
          theme: modernTheme,
          builder: (context, child) {
            // ignore: deprecated_member_use
            return MaterialUiCompatibilityBridge(
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: Builder(
            builder: (context) {
              legacyPrimary = legacy.Theme.of(context).colorScheme.primary;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(legacyPrimary, modernTheme.colorScheme.primary);
    },
  );
}
