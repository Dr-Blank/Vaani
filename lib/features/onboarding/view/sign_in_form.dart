import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/features/onboarding/view/sign_in_error.dart';
import 'package:vaani/hacks/fix_autofill_losing_focus.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/utils.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Sign-in with the methods [server] offers. Goes home once signed in.
class SignInForm extends HookConsumerWidget {
  const SignInForm({super.key, required this.server});

  final ServerInfo server;

  static const _labels = {
    AuthMethod.password: 'Password',
    AuthMethod.oidc: 'OpenID',
    AuthMethod.apiKey: 'API key',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final methods = [
      for (final method in AuthMethod.values)
        if (server.authMethods.contains(method)) method,
    ];
    final chosen = useState(methods.firstOrNull);
    final signIn = ref.watch(signInProvider);
    ref.listen(signInProvider, (_, next) {
      if (next case AsyncData(value: _?)) context.goNamed(Routes.home.name);
    });

    if (methods.isEmpty) {
      return const Text("This server offers no sign-in Vaani can use.");
    }
    final busy = signIn.isLoading;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (methods.length > 1)
          Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final method in methods)
                ChoiceChip(
                  label: Text(_labels[method]!),
                  selected: chosen.value == method,
                  onSelected: busy ? null : (_) => chosen.value = method,
                ),
            ],
          ),
        const SizedBox(height: 16),
        switch (chosen.value!) {
          AuthMethod.password => _PasswordForm(server: server, busy: busy),
          AuthMethod.oidc => _BrowserSignIn(server: server, busy: busy),
          AuthMethod.apiKey => _ApiKeyForm(server: server, busy: busy),
        },
        if (signIn case AsyncError(:final error)) ...[
          const SizedBox(height: 16),
          Text(
            signInErrorText(error),
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }
}

class _PasswordForm extends HookConsumerWidget {
  const _PasswordForm({required this.server, required this.busy});

  final ServerInfo server;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final username = useTextEditingController();
    final password = useTextEditingController();
    final showPassword = useState(false);

    void submit() {
      if (busy) return;
      ref
          .read(signInProvider.notifier)
          .withPassword(
            server,
            username: username.text,
            password: password.text,
          );
    }

    return InactiveFocusScopeObserver(
      child: AutofillGroup(
        child: Column(
          children: [
            TextField(
              controller: username,
              autofocus: true,
              autofillHints: const [AutofillHints.username],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: password,
              autofillHints: const [AutofillHints.password],
              obscureText: !showPassword.value,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => submit(),
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                suffixIcon: _PasswordVisibilityToggle(
                  visible: showPassword.value,
                  onToggle: () => showPassword.value = !showPassword.value,
                ),
                suffixIconConstraints: const BoxConstraints(maxHeight: 45),
              ),
            ),
            const SizedBox(height: 24),
            _SubmitButton(label: 'Sign in', busy: busy, onPressed: submit),
          ],
        ),
      ),
    );
  }
}

/// An eye that animates open and shut as the password is shown or hidden.
class _PasswordVisibilityToggle extends HookWidget {
  const _PasswordVisibilityToggle({
    required this.visible,
    required this.onToggle,
  });

  final bool visible;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final eye = useAnimationController(
      initialValue: 1,
      duration: const Duration(milliseconds: 500),
    );
    useEffect(() {
      visible ? eye.forward() : eye.reverse();
      return null;
    }, [visible]);

    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
        BlendMode.srcIn,
      ),
      child: Semantics(
        button: true,
        label: visible ? 'Hide password' : 'Show password',
        child: InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: onToggle,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Lottie.asset(
              'assets/animations/Animation - 1714930099660.json',
              controller: eye,
            ),
          ),
        ),
      ),
    );
  }
}

class _ApiKeyForm extends HookConsumerWidget {
  const _ApiKeyForm({required this.server, required this.busy});

  final ServerInfo server;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = useTextEditingController();

    void submit() {
      if (busy) return;
      ref.read(signInProvider.notifier).withApiKey(server, key.text);
    }

    return Column(
      children: [
        TextField(
          controller: key,
          autofocus: true,
          obscureText: true,
          onSubmitted: (_) => submit(),
          decoration: const InputDecoration(
            labelText: 'API key',
            helperText: 'Made by an admin under Settings → API Keys',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 24),
        _SubmitButton(label: 'Sign in', busy: busy, onPressed: submit),
      ],
    );
  }
}

class _BrowserSignIn extends ConsumerWidget {
  const _BrowserSignIn({required this.server, required this.busy});

  final ServerInfo server;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SubmitButton(
      label: server.oidcButtonText ?? 'Sign in with OpenID',
      busy: busy,
      onPressed: () async {
        final page = await ref
            .read(signInProvider.notifier)
            .startInBrowser(server);
        if (page != null) await handleLaunchUrl(page);
      },
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({
    required this.label,
    required this.busy,
    required this.onPressed,
  });

  final String label;
  final bool busy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(label),
    );
  }
}
