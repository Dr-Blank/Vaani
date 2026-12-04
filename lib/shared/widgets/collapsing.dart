import 'package:material_ui/material_ui.dart';

/// Shrinks [child] along [axis] and fades it as [collapsed] goes from 0 to 1.
///
/// The child keeps its natural size and is clipped, so it slides out instead
/// of squeezing: down for [Axis.vertical], right for [Axis.horizontal]. Any
/// inset the child pads itself with collapses with it.
class Collapsing extends StatelessWidget {
  const Collapsing({
    super.key,
    required this.collapsed,
    this.axis = Axis.vertical,
    required this.child,
  });

  /// 0 shows the child fully, 1 hides it.
  final double collapsed;
  final Axis axis;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final visible = (1 - collapsed).clamp(0.0, 1.0);
    return ClipRect(
      child: switch (axis) {
        Axis.vertical => Align(
          alignment: Alignment.topCenter,
          heightFactor: visible,
          child: Opacity(opacity: visible, child: child),
        ),
        Axis.horizontal => Align(
          alignment: Alignment.centerLeft,
          widthFactor: visible,
          child: Opacity(opacity: visible, child: child),
        ),
      },
    );
  }
}
