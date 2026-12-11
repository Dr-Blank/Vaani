import 'dart:typed_data';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart'
    show itemCoverImage;
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId, Progress;

/// Decodes [id]'s cover the way the item page shows it. Await before
/// opening the page: until it is decoded the page's cover has no size, so
/// the hero would fly to an empty box. Does nothing without a cover yet.
Future<void> precacheItemPageCover(
  BuildContext context,
  WidgetRef ref,
  ItemId id,
) async {
  final bytes = ref.read(coverImageProvider(id)).value;
  if (bytes == null || bytes.isEmpty) return;
  await precacheImage(itemCoverImage(context, bytes), context);
}

/// An item's cover in a square frame. Square-ish covers fill it; others
/// (ebook-style 2:3) are shown whole on a neutral backdrop instead of being
/// cropped through their title or stretched. With [progress], a started
/// book gets a thin bar along the bottom and a finished one a check badge.
class ItemCover extends HookConsumerWidget {
  const ItemCover({
    super.key,
    required this.id,
    required this.size,
    this.progress,
    this.heroTag,
  });

  final ItemId id;

  /// Side of the frame; null fills the width it is given.
  final double? size;
  final Progress? progress;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final cover = ref.watch(coverImageProvider(id));
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = size ?? constraints.maxWidth;
        final radius = side <= 64 ? 8.0 : 12.0;
        final image = switch (cover) {
          AsyncData(:final value) when value.isNotEmpty => _CoverImage(
            bytes: value,
            side: side,
          ),
          AsyncLoading() => Skeleton(width: side, height: side, radius: 0),
          _ => ColoredBox(
            color: scheme.surfaceContainerHighest,
            child: Center(
              child: Icon(
                Icons.headphones,
                size: side * 0.4,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        };
        final framed = ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: SizedBox.square(
            dimension: side,
            child: Stack(
              fit: StackFit.expand,
              children: [
                image,
                if (progress case final p? when !p.isFinished && p.fraction > 0)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: 3,
                      child: LinearProgressIndicator(
                        value: p.fraction,
                        color: scheme.primary,
                        backgroundColor: scheme.scrim.withValues(alpha: 0.4),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
        final withBadge = progress?.isFinished ?? false
            ? Stack(
                clipBehavior: Clip.none,
                children: [
                  framed,
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle,
                        size: side <= 64 ? 16 : 22,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                ],
              )
            : framed;
        return SizedBox.square(
          dimension: side,
          child: heroTag == null
              ? withBadge
              : Hero(tag: heroTag!, child: withBadge),
        );
      },
    );
  }
}

/// How a cover of [aspect] (width / height) fills a square frame: near
/// square fills it, anything else shows whole.
BoxFit coverFit(double? aspect) =>
    aspect == null || (aspect >= 0.9 && aspect <= 1.1)
    ? BoxFit.cover
    : BoxFit.contain;

class _CoverImage extends HookWidget {
  const _CoverImage({required this.bytes, required this.side});

  final Uint8List bytes;
  final double side;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cacheWidth = (side * MediaQuery.devicePixelRatioOf(context)).ceil();
    final provider = useMemoized(
      () => ResizeImage.resizeIfNeeded(cacheWidth, null, MemoryImage(bytes)),
      [bytes, cacheWidth],
    );
    final aspect = useState<double?>(null);
    // Read here, not in the effect: a hook's first run can't look up
    // inherited widgets.
    final configuration = createLocalImageConfiguration(context);
    useEffect(() {
      final stream = provider.resolve(configuration);
      final listener = ImageStreamListener(
        (info, _) => aspect.value = info.image.width / info.image.height,
        onError: (_, _) {},
      );
      stream.addListener(listener);
      return () => stream.removeListener(listener);
    }, [provider]);
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Image(
        image: provider,
        gaplessPlayback: true,
        fit: coverFit(aspect.value),
        errorBuilder: (_, _, _) => Icon(
          Icons.headphones,
          size: side * 0.4,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
