import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/widgets/cloud_refresh_indicator.dart';

void main() {
  late Completer<void> server;

  Future<void> pull(WidgetTester tester) async {
    server = Completer();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CloudRefreshIndicator(
            onRefresh: () => server.future,
            child: ListView(
              children: [for (var i = 0; i < 30; i++) Text('row $i')],
            ),
          ),
        ),
      ),
    );
    await tester.fling(find.text('row 0'), const Offset(0, 400), 1000);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('the spinner stays while the server is asked, then a cloud '
      'with a tick shows for a moment and goes', (tester) async {
    await pull(tester);
    await tester.pump(const Duration(seconds: 5));
    expect(find.byType(RefreshProgressIndicator), findsOneWidget);
    expect(find.byIcon(Icons.cloud_done), findsNothing);

    server.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.cloud_done), findsOneWidget);
    expect(find.byType(RefreshProgressIndicator), findsNothing);

    await tester.pump(refreshOutcomeDuration);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.cloud_done), findsNothing);
  });

  testWidgets('a failed refresh ends in a crossed cloud', (tester) async {
    await pull(tester);

    server.completeError(Exception('offline'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.cloud_off), findsOneWidget);

    await tester.pump(refreshOutcomeDuration);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.cloud_off), findsNothing);
  });
}
