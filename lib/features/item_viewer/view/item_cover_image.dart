import 'dart:math';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

/// Logical width of the cover on the item page.
double itemCoverWidth(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return min(size.width * 0.4, size.height * 0.25);
}

/// The cover decoded at the size the item page shows it. Callers precaching
/// before navigation must use this so they hit the same [ImageCache] entry.
ImageProvider itemCoverImage(BuildContext context, Uint8List bytes) {
  final cacheWidth =
      (itemCoverWidth(context) * MediaQuery.devicePixelRatioOf(context)).ceil();
  return ResizeImage.resizeIfNeeded(cacheWidth, null, MemoryImage(bytes));
}

/// Full-screen, full-resolution cover that can be zoomed and panned.
class CoverViewer extends StatelessWidget {
  const CoverViewer({
    super.key,
    required this.bytes,
    required this.heroTag,
    required this.placeholder,
  });

  final Uint8List bytes;
  final String heroTag;

  /// Already decoded smaller cover, shown until the full image is ready.
  final ImageProvider placeholder;

  static Future<void> open(
    BuildContext context, {
    required Uint8List bytes,
    required String heroTag,
  }) {
    final placeholder = itemCoverImage(context, bytes);
    return Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.black,
        barrierDismissible: true,
        pageBuilder: (_, _, _) => CoverViewer(
          bytes: bytes,
          heroTag: heroTag,
          placeholder: placeholder,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: InteractiveViewer(
        maxScale: 5,
        child: Hero(
          tag: heroTag,
          child: SizedBox.expand(
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (frame != null || wasSynchronouslyLoaded) return child;
                return Image(image: placeholder, fit: BoxFit.contain);
              },
            ),
          ),
        ),
      ),
    );
  }
}
