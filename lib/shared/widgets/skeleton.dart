import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart' show Shimmer;

/// A placeholder block shaped like the content that will replace it. Shimmers
/// unless the platform asks for less motion.
class Skeleton extends StatelessWidget {
  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.radius = 8,
    this.circle = false,
  });

  /// A line of text at [width].
  const Skeleton.text({super.key, this.width, this.height = 12})
    : radius = 4,
      circle = false;

  final double? width;
  final double? height;
  final double radius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final block = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(radius),
      ),
    );
    if (MediaQuery.disableAnimationsOf(context)) return block;
    return Shimmer.fromColors(
      baseColor: scheme.surfaceContainerHigh,
      highlightColor: scheme.surfaceContainerHighest,
      child: block,
    );
  }
}

/// A list row while it loads: media on the left, two text lines.
class SkeletonRow extends StatelessWidget {
  const SkeletonRow({super.key, this.media = 56, this.circle = false});

  final double media;
  final bool circle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Row(
      children: [
        Skeleton(width: media, height: media, circle: circle),
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FractionallySizedBox(
                widthFactor: 0.7,
                child: Skeleton.text(height: 14),
              ),
              SizedBox(height: 8),
              FractionallySizedBox(widthFactor: 0.4, child: Skeleton.text()),
            ],
          ),
        ),
      ],
    ),
  );
}
