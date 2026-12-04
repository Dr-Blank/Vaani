import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/player/providers/player_form.dart';

/// Keeps [child] clear of the mini player while a book is loaded.
class MiniPlayerBottomPadding extends HookConsumerWidget {
  const MiniPlayerBottomPadding({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPlayerActive = ref.watch(isPlayerActiveProvider);
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(bottom: isPlayerActive ? playerMinHeight : 0),
      child: child,
    );
  }
}
