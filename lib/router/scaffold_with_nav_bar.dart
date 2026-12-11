import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart'
    show currentLibraryProvider;
import 'package:vaani/features/explore/providers/search_controller.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/features/player/view/audiobook_player.dart';
import 'package:vaani/features/player/view/mini_player_bottom_padding.dart';
import 'package:vaani/features/you/view/widgets/library_switch_chip.dart';
import 'package:vaani/main.dart';
import 'package:vaani/router/branch_history.dart';
import 'package:vaani/shared/widgets/collapsing.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/icons/abs_icons.dart' show AbsIcons;

const bottomBarHeight = 64;

/// Builds the "shell" for the app by building a Scaffold with a
/// BottomNavigationBar, where [child] is placed in the body of the Scaffold.
class ScaffoldWithNavBar extends HookConsumerWidget {
  /// Constructs an [ScaffoldWithNavBar].
  const ScaffoldWithNavBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>('ScaffoldWithNavBar'));

  /// The navigation shell and container for the branch Navigators.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerProgress = ref.watch(playerHeightProvider);
    final playerMaxHeight = MediaQuery.of(context).size.height;
    var percentExpandedMiniPlayer =
        (playerProgress - playerMinHeight) /
        (playerMaxHeight - playerMinHeight);
    // Clamp the value between 0 and 1
    percentExpandedMiniPlayer = percentExpandedMiniPlayer.clamp(0.0, 1.0);

    final history = ref.watch(branchHistoryProvider);

    return PopScope(
      canPop: !canGoBackBranch(history, navigationShell.currentIndex),
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        final target = ref
            .read(branchHistoryProvider.notifier)
            .back(navigationShell.currentIndex);
        appLogger.fine('Back to branch $target, history: $history');
        if (target != null) navigationShell.goBranch(target);
      },
      child: Scaffold(
        body: Stack(
          children: [
            MiniPlayerBottomPadding(child: navigationShell),
            // the expanded player covers the whole screen, so it needs the
            // system insets that Scaffold strips from its body
            MediaQuery(
              data: MediaQuery.of(context),
              child: const AudiobookPlayer(),
            ),
          ],
        ),
        bottomNavigationBar: Collapsing(
          collapsed: percentExpandedMiniPlayer,
          child: NavigationBar(
            elevation: 0.0,
            height: bottomBarHeight.toDouble(),

            // TODO: get destinations from the navigationShell
            // Here, the items of BottomNavigationBar are hard coded. In a real
            // world scenario, the items would most likely be generated from the
            // branches of the shell route, which can be fetched using
            // `navigationShell.route.branches`.
            destinations: _navigationItems.map((item) {
              final isDestinationLibrary = item.name == 'Library';
              var currentLibrary = ref.watch(currentLibraryProvider).value;
              final libraryIcon = AbsIcons.getIconByName(currentLibrary?.icon);
              final destinationWidget = NavigationDestination(
                icon: Icon(
                  isDestinationLibrary ? libraryIcon ?? item.icon : item.icon,
                ),
                selectedIcon: Icon(
                  isDestinationLibrary
                      ? libraryIcon ?? item.activeIcon
                      : item.activeIcon,
                ),
                label: isDestinationLibrary
                    ? currentLibrary?.name ?? item.name
                    : item.name,
                tooltip: item.tooltip,
              );
              if (isDestinationLibrary) {
                return GestureDetector(
                  onSecondaryTap: () => showLibrarySwitcher(context, ref),
                  onDoubleTap: () => showLibrarySwitcher(context, ref),
                  child: destinationWidget, // Wrap the actual NavigationDestination
                );
              } else {
                // Return the unwrapped destination for other items
                return destinationWidget;
              }
            }).toList(),
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (int index) => _onTap(context, index, ref),
          ),
        ),
      ),
    );
  }

  /// Navigate to the current location of the branch at the provided index when
  /// tapping an item in the BottomNavigationBar.
  void _onTap(BuildContext context, int index, WidgetRef ref) {
    // When navigating to a new branch, it's recommended to use the goBranch
    // method, as doing so makes sure the last navigation state of the
    // Navigator for the branch is restored.
    navigationShell.goBranch(
      index,
      // A common pattern when using bottom navigation bars is to support
      // navigating to the initial location when tapping the item that is
      // already active. This example demonstrates how to support this behavior,
      // using the initialLocation parameter of goBranch.
      initialLocation: index == navigationShell.currentIndex,
    );

    ref.read(branchHistoryProvider.notifier).visit(index);

    // Check if the current branch is the same as the branch that was tapped.
    if (index == navigationShell.currentIndex) {
      appLogger.fine('Tapped the current branch');

      // Explore again: back to its first page (goBranch above) and into the
      // search field; once more closes the search view.
      if (index == 2) {
        final search = ref.read(globalSearchControllerProvider);
        if (search.isOpen) {
          search.closeView(search.text);
        } else {
          // After goBranch has popped to Explore: opened now, the view would
          // sit on the page being popped and go with it.
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => openSearchView(search),
          );
        }
      }

      // open settings page if the current branch is you
      if (index == 3) {
        // do not open settings page if it is already open
        if (GoRouterState.of(context).topRoute?.name != Routes.settings.name) {
          GoRouter.of(context).pushNamed(Routes.settings.name);
        }
      }
    }
  }
}

// list of constants with names and icons so that they can be used in the bottom navigation bar
// and reused for nav rail and other places
const _navigationItems = [
  _NavigationItem(
    name: 'Home',
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
  ),
  // Library
  _NavigationItem(
    name: 'Library',
    icon: Icons.book_outlined,
    activeIcon: Icons.book,
    tooltip: 'Browse your library',
  ),
  _NavigationItem(
    name: 'Explore',
    icon: Icons.search_outlined,
    activeIcon: Icons.search,
    tooltip: 'Search and Explore',
  ),
  _NavigationItem(
    name: 'You',
    icon: Icons.account_circle_outlined,
    activeIcon: Icons.account_circle,
    tooltip: 'Your Profile and Settings',
  ),
];

class _NavigationItem {
  const _NavigationItem({
    required this.name,
    required this.icon,
    required this.activeIcon,
    this.tooltip,
  });

  final String name;
  final IconData icon;
  final IconData activeIcon;
  final String? tooltip;
}
