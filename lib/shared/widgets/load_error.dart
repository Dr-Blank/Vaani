import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/repositories/account_repository.dart'
    show SignInRequiredException;
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani_domain/vaani_domain.dart';

/// What went wrong while loading, in words a listener can act on.
({IconData icon, String title, String hint}) describeLoadError(Object error) =>
    switch (error) {
      NetworkException() => (
        icon: Icons.cloud_off,
        title: "Can't reach your server",
        hint: 'Check your connection or that the server is running.',
      ),
      UnauthorizedException() || SignInRequiredException() => (
        icon: Icons.lock_outline,
        title: 'Signed out',
        hint: 'Sign in again from Accounts.',
      ),
      NoLibrariesException() => (
        icon: Icons.library_books_outlined,
        title: 'No libraries on this server',
        hint:
            'Ask the server admin to add a library or give your account '
            'access to one.',
      ),
      ServerException() => (
        icon: Icons.dns_outlined,
        title: 'The server had a problem',
        hint: 'Try again in a moment.',
      ),
      _ => (
        icon: Icons.error_outline,
        title: 'Something went wrong',
        hint: 'Try again, or switch to another account.',
      ),
    };

/// Full-page state for content that failed to load and has nothing cached:
/// what went wrong, a retry, and any [actions] that lead elsewhere.
class LoadError extends StatelessWidget {
  const LoadError({
    super.key,
    required this.error,
    required this.onRetry,
    this.actions = const [],
  });

  final Object error;
  final VoidCallback onRetry;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final (:icon, :title, :hint) = describeLoadError(error);
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              hint,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try again'),
                ),
                ...actions,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
