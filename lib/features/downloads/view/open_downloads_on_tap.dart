import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/router/router.dart';

final _logger = Logger('Downloads');

/// Opens the Downloads page in [router] when a download's notification is
/// tapped, also when that tap started the app. One for the whole app.
class OpenDownloadsOnTap extends HookConsumerWidget {
  const OpenDownloadsOnTap({
    super.key,
    required this.router,
    required this.child,
  });

  final GoRouter router;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fetcher = ref.watch(fileFetcherProvider);
    // Keeps it loading: _open waits for it.
    ref.listen(activeAccountProvider, (_, _) {});
    useEffect(() => fetcher.notificationTaps.listen((_) => _open(ref)).cancel, [
      fetcher,
    ]);
    return child;
  }

  Future<void> _open(WidgetRef ref) async {
    // Also gives an app this tap started the time to show its first page.
    final account = await ref.read(activeAccountProvider.future);
    if (!ref.context.mounted || account == null) return;
    _logger.info('Opening downloads from the notification');
    // The full-screen player would cover the page.
    if (ref.read(playerHeightProvider) > playerMinHeight) {
      audioBookMiniplayerController.animateToHeight(state: PanelState.MIN);
    }
    if (router.routerDelegate.currentConfiguration.isEmpty) {
      router.goNamed(Routes.downloads.name);
    } else if (router.state.topRoute?.name != Routes.downloads.name) {
      // Completes only once the page is left.
      unawaited(router.pushNamed(Routes.downloads.name));
    }
  }
}
