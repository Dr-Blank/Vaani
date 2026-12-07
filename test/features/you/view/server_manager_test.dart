import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/you/view/server_manager.dart';
import 'package:vaani/router/router.dart' show Routes;
import 'package:vaani_domain/vaani_domain.dart';

Account _account(String id, String server) => Account(
  id: AccountId(id),
  kind: BackendKind.audiobookshelf,
  serverUrl: Uri.parse(server),
  userId: id,
  username: 'user-$id',
);

void main() {
  final home = _account('a', 'https://abs.example.com');
  final friend = _account('b', 'https://abs.example.com');
  final other = _account('c', 'https://other.example.org');

  Future<void> pumpAccounts(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const ServerManagerPage()),
        GoRoute(
          path: '/login',
          name: Routes.onboarding.name,
          builder: (_, state) =>
              Text('sign in at ${state.uri.queryParameters['server']}'),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          allAccountsProvider.overrideWith(
            (ref) => Stream.value([home, friend, other]),
          ),
          activeAccountProvider.overrideWith((ref) => Stream.value(home)),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('accounts are listed under their server', (tester) async {
    await pumpAccounts(tester);

    expect(find.text('abs.example.com'), findsOneWidget);
    expect(find.text('other.example.org'), findsOneWidget);
    expect(find.text('Add account on this server'), findsNWidgets(2));
    final top = tester.getTopLeft(find.text('other.example.org')).dy;
    expect(tester.getTopLeft(find.text('user-b')).dy, lessThan(top));
    expect(tester.getTopLeft(find.text('user-c')).dy, greaterThan(top));
  });

  testWidgets('adding an account on a server starts sign-in at its address', (
    tester,
  ) async {
    await pumpAccounts(tester);

    await tester.tap(find.text('Add account on this server').last);
    await tester.pumpAndSettle();

    expect(find.text('sign in at https://other.example.org'), findsOneWidget);
  });
}
