import 'package:material_ui/material_ui.dart';

/// The height one line of [style] takes at the user's text size, for boxes
/// that must hold a set number of lines without clipping.
double lineHeight(BuildContext context, TextStyle? style) =>
    MediaQuery.textScalerOf(context).scale(style?.fontSize ?? 14) *
    (style?.height ?? 1.2);
