import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

/// Text cut to [maxLines], with "More" only when it really overflows at the
/// current width and text size. Tapping the text expands it too.
class ClampedText extends HookWidget {
  const ClampedText(this.text, {super.key, this.maxLines = 4, this.style});

  final String text;
  final int maxLines;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final expanded = useState(false);
    final theme = Theme.of(context);
    final style = this.style ?? theme.textTheme.bodyMedium;
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          maxLines: maxLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;
        painter.dispose();
        final body = Text(
          text,
          style: style,
          maxLines: expanded.value ? null : maxLines,
          overflow: expanded.value ? null : TextOverflow.ellipsis,
        );
        if (!overflows) return body;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => expanded.value = !expanded.value,
              child: AnimatedSize(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                alignment: Alignment.topCenter,
                child: body,
              ),
            ),
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(48, 40),
              ),
              onPressed: () => expanded.value = !expanded.value,
              child: Text(expanded.value ? 'Less' : 'More'),
            ),
          ],
        );
      },
    );
  }
}
