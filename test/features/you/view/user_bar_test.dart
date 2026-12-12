import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/you/view/you_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

Widget _app(Account? account) => ProviderScope(
  overrides: [
    activeAccountProvider.overrideWith((ref) => Stream.value(account)),
  ],
  child: const MaterialApp(
    home: Scaffold(
      body: Padding(padding: EdgeInsets.all(16), child: UserBar()),
    ),
  ),
);

void main() {
  final account = Account(
    id: const AccountId('a1'),
    kind: BackendKind.audiobookshelf,
    serverUrl: Uri.parse(
      'https://audiobookshelf.some-long-subdomain.example.com:13378/abs',
    ),
    userId: 'u1',
    username: 'a-very-long-username-that-does-not-fit-anywhere',
  );

  testWidgets('shows the stored username and server without a request', (
    tester,
  ) async {
    await tester.pumpWidget(_app(account));
    await tester.pump();

    expect(find.text(account.username), findsOneWidget);
    expect(find.text(account.serverUrl.toString()), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('long server URL and username fit a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(account));
    await tester.pump();

    expect(find.text(account.username), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty username still draws', (tester) async {
    await tester.pumpWidget(_app(account.copyWith(username: '')));
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('?'), findsOneWidget);
  });

  testWidgets('signed out shows nothing', (tester) async {
    await tester.pumpWidget(_app(null));
    await tester.pump();

    expect(find.byType(CircleAvatar), findsNothing);
  });
}
