import 'package:collection/collection.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/router/router.dart' show Routes;
import 'package:vaani/shared/widgets/load_error.dart' show describeLoadError;

/// The accounts on this device: switch between them, sign out, add one.
class ServerManagerPage extends ConsumerWidget {
  const ServerManagerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(allAccountsProvider);
    final activeId = ref.watch(
      activeAccountProvider.select((a) => a.value?.id),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Accounts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.pushNamed(Routes.onboarding.name),
        icon: const Icon(Icons.person_add),
        label: const Text('Add account'),
      ),
      body: switch (accounts) {
        AsyncData(value: final accounts) => ListView(
          children: [
            for (final MapEntry(key: server, value: accounts)
                in accounts.groupListsBy((a) => a.serverUrl).entries) ...[
              ListTile(
                title: Text(
                  _address(server),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                dense: true,
              ),
              for (final account in accounts)
                _AccountTile(
                  account: account,
                  isActive: account.id == activeId,
                ),
              ListTile(
                leading: const Icon(Icons.person_add_alt),
                title: const Text('Add account on this server'),
                onTap: () => context.pushNamed(
                  Routes.onboarding.name,
                  extra: server.toString(),
                ),
              ),
              const Divider(),
            ],
          ],
        ),
        AsyncError(:final error) => Center(
          child: Text(describeLoadError(error).title),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _AccountTile extends ConsumerWidget {
  const _AccountTile({required this.account, required this.isActive});

  final Account account;
  final bool isActive;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.read(accountActionsProvider.notifier);
    return ListTile(
      selected: isActive,
      leading: Icon(isActive ? Icons.person : Icons.person_outline),
      title: Text(account.username),
      onTap: isActive
          ? null
          : () async {
              if (await _attempt(
                    context,
                    "Couldn't switch to ${account.username}",
                    () => actions.switchTo(account.id),
                  ) &&
                  context.mounted) {
                context.goNamed(Routes.home.name);
              }
            },
      trailing: IconButton(
        tooltip: 'Sign out',
        icon: const Icon(Icons.logout),
        onPressed: () async {
          if (await _confirmSignOut(context, account) && context.mounted) {
            await _attempt(
              context,
              "Couldn't sign out ${account.username}",
              () => actions.signOut(account.id),
            );
          }
        },
      ),
    );
  }

  /// Runs [action]; on failure tells the user [failed] and returns false.
  static Future<bool> _attempt(
    BuildContext context,
    String failed,
    Future<void> Function() action,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      return true;
    } on Exception catch (e, st) {
      _logger.warning(failed, e, st);
      messenger.showSnackBar(SnackBar(content: Text('$failed. Try again.')));
      return false;
    }
  }
}

final _logger = Logger('Accounts');

String _address(Uri url) =>
    '${url.host}${url.hasPort ? ':${url.port}' : ''}${url.path}';

Future<bool> _confirmSignOut(BuildContext context, Account account) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign out ${account.username}?'),
        content: Text(
          'Vaani forgets this account on ${account.serverUrl.host} and deletes '
          'its downloads from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    ) ??
    false;
