import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/shared/widgets/vaani_logo.dart';
import 'package:vaani_domain/vaani_domain.dart' show AccountId;

/// Shows a splash instead of [child] while the signed-in account's backend
/// opens for the first time, so screens don't start without it. Gives up
/// after [patience] or on the first failure: offline, the app opens anyway
/// on what it has cached.
class BackendGate extends HookConsumerWidget {
  const BackendGate({
    super.key,
    required this.child,
    this.patience = const Duration(seconds: 3),
  });

  final Widget child;
  final Duration patience;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(activeAccountProvider);
    final accountId = account.value?.id;
    final timedOut = useState(false);
    useEffect(() {
      timedOut.value = false;
      final timer = Timer(patience, () => timedOut.value = true);
      return timer.cancel;
    }, [accountId]);
    // The account whose backend has opened or failed once. Later reloads,
    // such as retries while offline, don't bring the splash back.
    final settled = useRef<AccountId?>(null);

    // After the account changes the backend is loading but still carries the
    // result from before, such as the error while signed out, so that result
    // says nothing. A failure being retried has failed for this account.
    if (accountId != null) {
      final backend = ref.watch(backendProvider);
      if (backend is! AsyncLoading || backend.retrying) {
        settled.value = accountId;
      }
    }
    final waiting =
        !timedOut.value &&
        (account.isLoading && !account.hasValue ||
            accountId != null && settled.value != accountId);
    return waiting ? const _Splash() : child;
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: VaaniLogo(size: 96)));
  }
}
