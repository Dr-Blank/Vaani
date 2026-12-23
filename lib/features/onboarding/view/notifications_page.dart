import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/router/router.dart';

/// Where a finished sign-in goes: home, the first time by way of
/// [NotificationsPage] when notifications are not allowed yet.
Future<void> leaveSignIn(BuildContext context, WidgetRef ref) async {
  final explain = await ref
      .read(notificationAccessProvider.notifier)
      .shouldExplain();
  if (!context.mounted) return;
  context.goNamed(explain ? Routes.allowNotifications.name : Routes.home.name);
}

/// Says what notifications are for, then has the system ask.
class NotificationsPage extends HookConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final busy = useState(false);

    Future<void> answer({required bool ask}) async {
      busy.value = true;
      await ref
          .read(notificationAccessProvider.notifier)
          .answerAtSignIn(ask: ask);
      if (context.mounted) context.goNamed(Routes.home.name);
    }

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.notifications_active_outlined,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Keep an eye on downloads',
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Allow notifications to see how far a book has '
                    'downloaded, and to pause or cancel it without opening '
                    'Vaani.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: busy.value ? null : () => answer(ask: true),
                    child: const Text('Allow notifications'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: busy.value ? null : () => answer(ask: false),
                    child: const Text('Not now'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
