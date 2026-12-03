import 'package:flutter/widgets.dart';

/// Minimizes the expanded player on back, ahead of any branch page pop.
class MinimizePlayerOnBack extends StatelessWidget {
  const MinimizePlayerOnBack({
    super.key,
    required this.expanded,
    required this.onMinimize,
    required this.child,
  });

  final bool expanded;
  final VoidCallback onMinimize;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // PopScope makes the framework claim back from the system; the listener
    // then runs before the router so pages under the player are not popped.
    return PopScope(
      canPop: !expanded,
      child: BackButtonListener(
        onBackButtonPressed: () async {
          // A sheet opened from the player sits above this route; close it first.
          final isTopRoute = ModalRoute.of(context)?.isCurrent ?? true;
          if (!expanded || !isTopRoute) return false;
          onMinimize();
          return true;
        },
        child: child,
      ),
    );
  }
}
