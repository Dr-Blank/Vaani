import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/features/onboarding/view/callback_page.dart';
import 'package:vaani/router/router.dart' show Routes;
import 'package:vaani_domain/vaani_domain.dart';

final _account = Account(
  id: const AccountId('acc'),
  kind: BackendKind.audiobookshelf,
  serverUrl: Uri.parse('https://abs.test'),
  userId: 'u1',
  username: 'ann',
);

/// Completes every redirect with [outcome]: an account or an error.
class _FakeSignIn extends SignIn {
  _FakeSignIn(this.outcome);

  final Object outcome;
  final completed = <Uri>[];

  @override
  AsyncValue<Account?> build() => const AsyncData(null);

  @override
  Future<Account?> completeInBrowser(Uri redirect) async {
    completed.add(redirect);
    state = switch (outcome) {
      final Account account => AsyncData(account),
      final error => AsyncError(error, StackTrace.empty),
    };
    return state.value;
  }
}

void main() {
  final redirect = Uri.parse('vaani://login/callback?code=c&state=s');

  Future<_FakeSignIn> pumpCallback(WidgetTester tester, Object outcome) async {
    final signIn = _FakeSignIn(outcome);
    final router = GoRouter(
      initialLocation: '/callback',
      routes: [
        GoRoute(
          path: '/callback',
          builder: (_, _) => CallbackPage(redirect: redirect),
        ),
        GoRoute(
          path: '/home',
          name: Routes.home.name,
          builder: (_, _) => const Text('home'),
        ),
        GoRoute(
          path: '/login',
          name: Routes.onboarding.name,
          builder: (_, _) => const Text('onboarding'),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [signInProvider.overrideWith(() => signIn)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
    return signIn;
  }

  testWidgets('a successful redirect finishes the sign-in and goes home', (
    tester,
  ) async {
    final signIn = await pumpCallback(tester, _account);

    expect(signIn.completed, [redirect]);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('an expired sign-in says so and leads back to sign-in', (
    tester,
  ) async {
    await pumpCallback(tester, const BrowserSignInLostException());

    expect(find.textContaining('This sign-in expired'), findsOneWidget);

    await tester.tap(find.text('Back to sign-in'));
    await tester.pumpAndSettle();

    expect(find.text('onboarding'), findsOneWidget);
  });
}
