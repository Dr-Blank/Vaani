import 'package:material_ui/material_ui.dart';

/// Gives [child] at least the available height, or its own natural height if
/// that is taller, with the extra running off the bottom, clipped.
///
/// For layouts that pass through sizes too small for their content during an
/// animation: a column with spacers fills the space when there is room and is
/// cut off at the bottom when there is not, with no overflow error.
class FillThenOverflow extends StatelessWidget {
  const FillThenOverflow({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => ClipRect(
        child: OverflowBox(
          alignment: Alignment.topCenter,
          minHeight: constraints.maxHeight,
          maxHeight: double.infinity,
          child: IntrinsicHeight(child: child),
        ),
      ),
    );
  }
}
