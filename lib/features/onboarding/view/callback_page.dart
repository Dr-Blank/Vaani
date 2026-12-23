import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/features/onboarding/view/notifications_page.dart';
import 'package:vaani/features/onboarding/view/sign_in_error.dart';
import 'package:vaani/router/router.dart';

/// Where the browser comes back to after a browser sign-in; finishes it and
/// goes home.
class CallbackPage extends HookConsumerWidget {
  const CallbackPage({super.key, required this.redirect});

  final Uri redirect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signIn = ref.watch(signInProvider);
    useEffect(() {
      Future.microtask(
        () => ref.read(signInProvider.notifier).completeInBrowser(redirect),
      );
      return null;
    }, [redirect]);
    ref.listen(signInProvider, (_, next) {
      if (next case AsyncData(value: _?)) leaveSignIn(context, ref);
    });

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: switch (signIn) {
            AsyncError(:final error) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(signInErrorText(error), textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.goNamed(Routes.onboarding.name),
                  child: const Text('Back to sign-in'),
                ),
              ],
            ),
            _ => const CircularProgressIndicator(),
          },
        ),
      ),
    );
  }
}
