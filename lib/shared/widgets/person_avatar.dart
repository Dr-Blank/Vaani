import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/cover_image.dart' show photoProvider;
import 'package:vaani_domain/vaani_domain.dart' show ImageRef;

/// Up to two initials for [name]: first and last word, skipping words in
/// parentheses and middle initials. "Ursula K. Le Guin" → "UG".
String initials(String name) {
  final words = name
      .replaceAll(RegExp(r'\([^)]*\)'), ' ')
      .split(RegExp(r'\s+'))
      .where(
        (w) =>
            w.isNotEmpty && RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(w),
      )
      .toList();
  if (words.isEmpty) return '?';
  String first(String word) => word.characters
      .firstWhere(
        (c) => RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(c),
        orElse: () => word.characters.first,
      )
      .toUpperCase();
  if (words.length == 1) return first(words.single);
  return first(words.first) + first(words.last);
}

/// A round avatar: the server's photo when there is one, else initials on a
/// colour chosen from the name, so each person keeps their colour.
class PersonAvatar extends HookConsumerWidget {
  const PersonAvatar({
    super.key,
    required this.name,
    this.image,
    this.size = 48,
    this.badge,
  });

  final String name;
  final ImageRef? image;
  final double size;

  /// A small icon at the bottom right, e.g. a mic for narrators.
  final IconData? badge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final palette = [
      (scheme.primaryContainer, scheme.onPrimaryContainer),
      (scheme.secondaryContainer, scheme.onSecondaryContainer),
      (scheme.tertiaryContainer, scheme.onTertiaryContainer),
    ];
    final (background, foreground) =
        palette[name.codeUnits.fold(0, (a, b) => (a * 31 + b) & 0xffff) %
            palette.length];
    final monogram = Container(
      key: const ValueKey('monogram'),
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Text(
        initials(name),
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: foreground,
          fontSize: size * 0.4,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
    final photo = image == null ? null : ref.watch(photoProvider(image!)).value;
    final Widget face = photo == null || photo.isEmpty
        ? monogram
        : ClipOval(
            key: const ValueKey('photo'),
            child: Image.memory(
              photo,
              width: size,
              height: size,
              fit: BoxFit.cover,
              cacheWidth: (size * MediaQuery.devicePixelRatioOf(context))
                  .ceil(),
              errorBuilder: (_, _, _) => monogram,
            ),
          );
    final animated = MediaQuery.disableAnimationsOf(context)
        ? face
        : AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: face,
          );
    return Semantics(
      image: true,
      label: name,
      excludeSemantics: true,
      child: SizedBox(
        width: size,
        height: size,
        child: badge == null
            ? animated
            : Stack(
                clipBehavior: Clip.none,
                children: [
                  animated,
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      padding: EdgeInsets.all(size * 0.06),
                      decoration: BoxDecoration(
                        color: scheme.tertiaryContainer,
                        shape: BoxShape.circle,
                        border: Border.all(color: scheme.surface, width: 2),
                      ),
                      child: Icon(
                        badge,
                        size: size * 0.26,
                        color: scheme.onTertiaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
