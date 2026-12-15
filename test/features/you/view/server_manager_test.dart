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

class _FakeActions extends AccountActions {
  final switched = <AccountId>[];
  final signedOut = <AccountId>[];
  Exception? failure;

  @override
  void build() {}

  @override
  Future<void> switchTo(AccountId id) async {
    if (failure case final e?) throw e;
    switched.add(id);
  }

  @override
  Future<void> signOut(
    AccountId id, {
    Duration serverTimeout = const Duration(seconds: 10),
  }) async {
    if (failure case final e?) throw e;
    signedOut.add(id);
  }
}

void main() {
  final home = _account('a', 'https://abs.example.com');
  final friend = _account('b', 'https://abs.example.com');
  final other = _account('c', 'https://other.example.org');
  late _FakeActions actions;

  Future<void> pumpAccounts(WidgetTester tester) async {
    actions = _FakeActions();
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const ServerManagerPage()),
        GoRoute(
          path: '/home',
          name: Routes.home.name,
          builder: (_, _) => const Text('home'),
        ),
        GoRoute(
          path: '/login',
          name: Routes.onboarding.name,
          builder: (_, state) => Text('sign in at ${state.extra}'),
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
          accountActionsProvider.overrideWith(() => actions),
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

  testWidgets('tapping another account switches to it and goes home', (
    tester,
  ) async {
    await pumpAccounts(tester);

    await tester.tap(find.text('user-c'));
    await tester.pumpAndSettle();

    expect(actions.switched, [other.id]);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('a failed switch says so and stays', (tester) async {
    await pumpAccounts(tester);
    actions.failure = Exception('db');

    await tester.tap(find.text('user-c'));
    await tester.pumpAndSettle();

    expect(find.textContaining("Couldn't switch to user-c"), findsOneWidget);
    expect(find.text('home'), findsNothing);
  });

  Future<void> signOutOf(WidgetTester tester, String username) async {
    final tile = find.ancestor(
      of: find.text(username),
      matching: find.byType(ListTile),
    );
    await tester.tap(
      find.descendant(of: tile, matching: find.byTooltip('Sign out')),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('signing out asks first, then signs out', (tester) async {
    await pumpAccounts(tester);

    await signOutOf(tester, 'user-b');
    expect(find.text('Sign out user-b?'), findsOneWidget);
    expect(actions.signedOut, isEmpty);

    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();

    expect(actions.signedOut, [friend.id]);
  });

  testWidgets('a cancelled sign-out does nothing', (tester) async {
    await pumpAccounts(tester);

    await signOutOf(tester, 'user-b');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(actions.signedOut, isEmpty);
  });

  testWidgets('a failed sign-out says so', (tester) async {
    await pumpAccounts(tester);
    actions.failure = Exception('db');

    await signOutOf(tester, 'user-b');
    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();

    expect(find.textContaining("Couldn't sign out user-b"), findsOneWidget);
  });

  testWidgets('accounts that fail to load show a plain cause, not the error', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          allAccountsProvider.overrideWith(
            (ref) => Stream.error(Exception('db at /home/alice/vaani.db')),
          ),
          activeAccountProvider.overrideWith((ref) => Stream.value(null)),
        ],
        child: const MaterialApp(home: ServerManagerPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('alice'), findsNothing);
    expect(find.text('Something went wrong'), findsOneWidget);
  });
}
