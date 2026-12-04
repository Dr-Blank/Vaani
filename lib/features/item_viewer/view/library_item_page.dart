import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/features/item_viewer/cached_book_details.dart';
import 'package:vaani/features/item_viewer/view/library_item_sliver_app_bar.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';
import 'package:vaani/shared/widgets/expandable_description.dart';

import 'library_item_actions.dart';
import 'library_item_hero_section.dart';
import 'library_item_metadata.dart';

class LibraryItemPage extends HookConsumerWidget {
  const LibraryItemPage({super.key, required this.itemId, this.extra});

  final String itemId;
  final Object? extra;
  static const double _showFabThreshold = 300.0;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final additionalItemData = extra is LibraryItemExtras
        ? extra as LibraryItemExtras
        : null;
    final cached = CachedBookDetails.from(additionalItemData?.book);
    final scrollController = useScrollController();
    final showFab = useState(false);

    // Effect to listen to scroll changes and update FAB visibility
    useEffect(() {
      void listener() {
        if (!scrollController.hasClients) {
          return; // Ensure controller is attached
        }
        final shouldShow = scrollController.offset > _showFabThreshold;
        // Update state only if it changes and widget is still mounted
        if (showFab.value != shouldShow && context.mounted) {
          showFab.value = shouldShow;
        }
      }

      scrollController.addListener(listener);
      // Initial check in case the view starts scrolled (less likely but safe)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients && context.mounted) {
          listener();
        }
      });

      // Cleanup: remove the listener when the widget is disposed
      return () => scrollController.removeListener(listener);
    }, [scrollController]); // Re-run effect if scrollController changes

    // --- FAB Scroll-to-Top Logic ---
    void scrollToTop() {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0.0, // Target offset (top)
          duration: 300.ms,
          curve: Curves.easeInOut,
        );
      }
    }

    return ThemeProvider(
      initTheme: Theme.of(context),
      duration: 200.ms,
      child: ThemeSwitchingArea(
        child: Scaffold(
          floatingActionButton: AnimatedSwitcher(
            duration: 250.ms,
            // A common transition for FABs (fade + scale)
            transitionBuilder: (Widget child, Animation<double> animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: showFab.value
                ? FloatingActionButton(
                    // Key is important for AnimatedSwitcher to differentiate
                    key: const ValueKey('fab-scroll-top'),
                    onPressed: scrollToTop,
                    tooltip: 'Scroll to top',
                    child: const Icon(Icons.arrow_upward),
                  )
                : const SizedBox.shrink(key: ValueKey('fab-empty')),
          ),
          body: CustomScrollView(
            controller: scrollController,
            slivers: [
              LibraryItemSliverAppBar(
                id: itemId,
                scrollController: scrollController,
              ),
              SliverPadding(
                // same 16dp inset as the sections below
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                sliver: LibraryItemHeroSection(
                  itemId: itemId,
                  extraMap: additionalItemData,
                ),
              ),
              // a horizontal display with dividers of metadata
              SliverToBoxAdapter(
                child: LibraryItemMetadata(id: itemId, cached: cached),
              ),
              // a row of actions like play, download, share, etc
              SliverToBoxAdapter(child: LibraryItemActions(id: itemId)),
              // a expandable section for book description
              SliverToBoxAdapter(
                child: LibraryItemDescription(
                  id: itemId,
                  cachedDescription: cached?.description,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LibraryItemDescription extends HookConsumerWidget {
  const LibraryItemDescription({
    super.key,
    required this.id,
    this.cachedDescription,
  });

  final String id;

  /// Shelf copy of the description, shown until the full item arrives.
  final String? cachedDescription;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(libraryItemProvider(id)).value;
    final description = item != null
        ? item.media.metadata.description ?? 'Sorry, no description found'
        : cachedDescription;
    if (description == null) {
      return const _DescriptionPlaceholder();
    }
    return ExpandableDescription(title: 'About the Book', content: description);
  }
}

/// Header and three blank lines laid out like [ExpandableDescription], so the
/// real text lands where the placeholder was.
class _DescriptionPlaceholder extends StatelessWidget {
  const _DescriptionPlaceholder();

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final textTheme = themeData.textTheme;
    final lineColor = themeData.colorScheme.onSurface.withValues(alpha: 0.08);
    Widget line(double widthFactor) => FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        decoration: BoxDecoration(
          color: lineColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(' ', style: textTheme.bodyMedium, maxLines: 1),
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(style: textTheme.titleMedium, 'About the Book'),
                const Icon(Icons.expand_more_rounded),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(children: [line(1), line(1), line(0.6)]),
          ),
        ],
      ),
    );
  }
}
