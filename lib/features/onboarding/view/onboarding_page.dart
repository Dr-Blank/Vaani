import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/onboarding/providers/sign_in.dart';
import 'package:vaani/features/onboarding/view/sign_in_error.dart';
import 'package:vaani/features/onboarding/view/sign_in_form.dart';
import 'package:vaani/shared/server_url.dart';
import 'package:vaani/shared/utils.dart';

/// Finds a server by its address and signs in to it.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, this.server});

  /// The address to start with, such as a server that already has an
  /// account on this device.
  final String? server;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Navigator.of(context).canPop() ? AppBar() : null,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SafeArea(child: OnboardingBody(server: server)),
          ),
        ),
      ),
    );
  }
}

class OnboardingBody extends HookWidget {
  const OnboardingBody({
    super.key,
    this.server,
    this.checkDelay = const Duration(milliseconds: 600),
  });

  /// The address to start with.
  final String? server;

  /// How long typing must pause before the address is checked.
  final Duration checkDelay;

  @override
  Widget build(BuildContext context) {
    final address = useTextEditingController(text: server);
    // The address being checked, as typed.
    final checked = useState(_address(server ?? ''));
    final invalid = useState(false);
    final pause = useRef<Timer?>(null);
    useEffect(
      () =>
          () => pause.value?.cancel(),
      const [],
    );

    void connect() {
      pause.value?.cancel();
      checked.value = _address(address.text);
      invalid.value = checked.value == null;
    }

    // Checks the address once typing pauses, so the sign-in shows up
    // without a tap. Text that is no address yet stays unflagged.
    void changed(String text) {
      pause.value?.cancel();
      invalid.value = false;
      checked.value = null;
      pause.value = Timer(checkDelay, () => checked.value = _address(text));
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Welcome to Vaani',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text('Enter the address of your Audiobookshelf server'),
        const SizedBox(height: 24),
        TextField(
          controller: address,
          keyboardType: TextInputType.url,
          autocorrect: false,
          autofillHints: const [AutofillHints.url],
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => connect(),
          onChanged: changed,
          decoration: InputDecoration(
            labelText: 'Server address',
            hintText: 'abs.example.com',
            border: const OutlineInputBorder(),
            errorText: invalid.value ? 'Not a server address' : null,
            prefixIcon: _ServerStatus(address: checked.value),
            suffixIcon: IconButton(
              tooltip: 'Connect',
              icon: const Icon(Icons.arrow_forward),
              onPressed: connect,
            ),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedSwitcher(
          duration: 300.ms,
          child: switch (checked.value) {
            final address? => _ServerSignIn(
              key: ValueKey(address),
              address: address,
            ),
            null => const _NoServerYet(),
          },
        ),
      ],
    );
  }

  /// [text] trimmed, or null when it can't be a server address.
  static String? _address(String text) =>
      parseServerUrl(text) == null ? null : text.trim();
}

/// Whether a server answers at [address]: the same check the sign-in below
/// it waits for.
class _ServerStatus extends ConsumerWidget {
  const _ServerStatus({required this.address});

  final String? address;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final (tooltip, icon) = switch (address) {
      null => (
        'Server status',
        Icon(Icons.cloud_outlined, color: colors.onSurfaceVariant),
      ),
      final address => switch (ref.watch(serverAtProvider(address))) {
        AsyncData(value: _?) => (
          'Server found',
          Icon(Icons.cloud_done_outlined, color: colors.primary),
        ),
        AsyncData() || AsyncError() => (
          'No server found',
          Icon(Icons.cloud_off_outlined, color: colors.error),
        ),
        _ => (
          'Checking the server',
          const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
      },
    };
    return Tooltip(message: tooltip, child: icon);
  }
}

class _ServerSignIn extends ConsumerWidget {
  const _ServerSignIn({super.key, required this.address});

  final String address;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(serverAtProvider(address))) {
      AsyncData(value: final server?) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Plain http the user did not type is always pointed out.
          if (isPlainHttpOffLan(server.url) ||
              server.url.isScheme('http') && !hasScheme(address))
            const _PlainHttpWarning(),
          SignInForm(server: server),
        ],
      ),
      AsyncData() => const Text(
        'No Audiobookshelf server answers at this address.',
        textAlign: TextAlign.center,
      ),
      AsyncError(:final error) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(signInErrorText(error), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => ref.invalidate(serverProbeProvider),
            child: const Text('Try again'),
          ),
        ],
      ),
      // The status icon in the address field shows the check under way.
      _ => const SizedBox.shrink(),
    };
  }
}

class _PlainHttpWarning extends StatelessWidget {
  const _PlainHttpWarning();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.errorContainer,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(Icons.lock_open, color: colors.onErrorContainer),
        title: Text(
          'This connection is not encrypted',
          style: TextStyle(color: colors.onErrorContainer),
        ),
        subtitle: Text(
          'Your password and sign-in token travel in plain text over the '
          'internet. Use https if your server offers it.',
          style: TextStyle(color: colors.onErrorContainer),
        ),
      ),
    );
  }
}

class _NoServerYet extends StatelessWidget {
  const _NoServerYet();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () =>
          handleLaunchUrl(Uri.parse('https://www.audiobookshelf.org')),
      child: const Text("Don't have a server? Learn how to set one up"),
    );
  }
}
