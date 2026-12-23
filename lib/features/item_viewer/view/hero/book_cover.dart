import 'package:flutter_animate/flutter_animate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/main.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';
import 'package:vaani/shared/widgets/shelves/book_shelf.dart';
import 'package:vaani/theme/providers/theme_from_cover_provider.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// The item's cover; tapping opens it full size. With cover colours on, the
/// page takes the cover's theme.
class BookCover extends HookConsumerWidget {
  const BookCover({super.key, required this.itemId, required this.heroTag});

  final ItemId itemId;
  final String heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coverImage = ref.watch(coverImageProvider(itemId));
    final themeData = Theme.of(context);
    final themeSettings = ref.watch(appSettingsProvider).themeSettings;

    ColorScheme? coverColorScheme;
    if (themeSettings.useMaterialThemeOnItemPage) {
      coverColorScheme = ref
          .watch(
            themeOfLibraryItemProvider(
              itemId,
              brightness: Theme.of(context).brightness,
              highContrast:
                  themeSettings.highContrast ||
                  MediaQuery.of(context).highContrast,
            ),
          )
          .value;
    }

    return ThemeSwitcher(
      builder: (context) {
        if (themeSettings.useMaterialThemeOnItemPage) {
          Future.delayed(150.ms, () {
            if (!context.mounted) return;
            try {
              ThemeSwitcher.of(context).changeTheme(
                theme: coverColorScheme != null
                    ? ThemeData.from(
                        colorScheme: coverColorScheme,
                        textTheme: themeData.textTheme,
                      )
                    : themeData,
              );
            } catch (e, st) {
              appLogger.severe('Error changing theme', e, st);
            }
          });
        }
        return coverImage.when(
          data: (image) {
            if (image.isEmpty) {
              return const Icon(Icons.error);
            }
            return GestureDetector(
              onTap: () =>
                  CoverViewer.open(context, bytes: image, heroTag: heroTag),
              child: Image(
                image: itemCoverImage(context, image),
                fit: BoxFit.cover,
              ),
            );
          },
          loading: () => const Center(child: BookCoverSkeleton()),
          error: (error, stack) => const Center(child: Icon(Icons.error)),
        );
      },
    );
  }
}
