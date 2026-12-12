import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/widgets/state_message.dart';

/// The end of a list that loads more pages as it scrolls: a spinner while
/// there is more, Retry after a page failed, nothing at the end.
class PageFooter extends StatelessWidget {
  const PageFooter({
    super.key,
    required this.hasMore,
    required this.loadingMore,
    required this.error,
    required this.onRetry,
  });

  final bool hasMore;
  final bool loadingMore;
  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return InlineStateMessage(
        icon: Icons.cloud_off,
        title: const TextSpan(text: "Couldn't load more"),
        action: TextButton(onPressed: onRetry, child: const Text('Retry')),
      );
    }
    if (hasMore || loadingMore) {
      return const SizedBox(
        height: 56,
        child: Center(
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
