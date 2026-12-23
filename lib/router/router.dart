import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:vaani/features/browse/view/author_page.dart';
import 'package:vaani/features/browse/view/browsed_books.dart' show FilterKind;
import 'package:vaani/features/browse/view/filtered_books_page.dart';
import 'package:vaani/features/browse/view/names_list_page.dart';
import 'package:vaani/features/browse/view/series_page.dart';
import 'package:vaani/features/downloads/view/downloads_page.dart';
import 'package:vaani/features/explore/view/explore_page.dart';
import 'package:vaani/features/explore/view/search_result_page.dart';
import 'package:vaani/features/explore/view/search_rows.dart' show SearchKind;
import 'package:vaani/features/item_viewer/view/library_item_page.dart';
import 'package:vaani/features/library_browser/view/library_browser_page.dart';
import 'package:vaani/features/logging/view/logs_page.dart';
import 'package:vaani/features/onboarding/view/callback_page.dart';
import 'package:vaani/features/onboarding/view/notifications_page.dart';
import 'package:vaani/features/onboarding/view/onboarding_page.dart';
import 'package:vaani/features/you/view/server_manager.dart';
import 'package:vaani/features/you/view/listening_history_page.dart';
import 'package:vaani/features/you/view/you_page.dart';
import 'package:vaani/main.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show Author, AuthorId, BookSummary, ItemId, Series, SeriesDetail, SeriesId;
import 'package:vaani/pages/home_page.dart';
import 'package:vaani/settings/view/app_settings_page.dart';
import 'package:vaani/settings/view/auto_sleep_timer_settings_page.dart';
import 'package:vaani/settings/view/download_settings_page.dart';
import 'package:vaani/settings/view/notification_settings_page.dart';
import 'package:vaani/settings/view/player_settings_page.dart';
import 'package:vaani/settings/view/shake_detector_settings_page.dart';
import 'package:vaani/settings/view/theme_settings_page.dart';
import 'package:vaani/settings/view/home_page_settings_page.dart';

import 'scaffold_with_nav_bar.dart';
import 'transitions/slide.dart';

part 'constants.dart';
part 'entity_routes.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> sectionHomeNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'HomeNavigator');

// GoRouter configuration
class MyAppRouter {
  const MyAppRouter({this.initialLocation});

  /// Where the app starts; home unless given.
  final String? initialLocation;

  GoRouter get config => GoRouter(
    initialLocation: initialLocation ?? Routes.home.localPath,
    debugLogDiagnostics: true,
    routes: [
      // sign in page
      GoRoute(
        path: Routes.onboarding.localPath,
        name: Routes.onboarding.name,
        // Only the app passes a server, never a link from outside: a link
        // must not make the app contact a host and ask for a password.
        builder: (context, state) =>
            OnboardingPage(server: state.extra as String?),
        routes: [
          // open id callback
          GoRoute(
            path: Routes.openIDCallback.pathName,
            name: Routes.openIDCallback.name,
            pageBuilder: handleCallback,
          ),
        ],
      ),
      GoRoute(
        path: Routes.allowNotifications.localPath,
        name: Routes.allowNotifications.name,
        pageBuilder: defaultPageBuilder(const NotificationsPage()),
      ),
      // callback for open id
      // need to duplicate  because of https://github.com/flutter/flutter/issues/100624
      GoRoute(
        path: Routes.openIDCallback.localPath,
        // name: Routes.openIDCallback.name,
        // builder: handleCallback,
        pageBuilder: handleCallback,
      ),
      // The main app shell
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              // Return the widget that implements the custom shell (in this case
              // using a BottomNavigationBar). The StatefulNavigationShell is passed
              // to be able access the state of the shell and to navigate to other
              // branches in a stateful way.
              return ScaffoldWithNavBar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          // The route branch for the first tab of the bottom navigation bar.
          StatefulShellBranch(
            navigatorKey: sectionHomeNavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                path: Routes.home.localPath,
                name: Routes.home.name,
                // builder: (context, state) => const HomePage(),
                pageBuilder: defaultPageBuilder(const HomePage()),
                routes: _entityRoutes(),
              ),
              GoRoute(
                path: Routes.libraryItem.localPath,
                name: Routes.libraryItem.name,
                // builder: (context, state) {
                //   final itemId = state
                //       .pathParameters[Routes.libraryItem.pathParamName]!;
                //   return LibraryItemPage(
                //       itemId: itemId, extra: state.extra);
                // },
                pageBuilder: (context, state) {
                  final itemId =
                      state.pathParameters[Routes.libraryItem.pathParamName]!;
                  final child = LibraryItemPage(
                    itemId: itemId,
                    extra: state.extra,
                  );
                  return buildPageWithDefaultTransition(
                    context: context,
                    state: state,
                    child: child,
                  );
                },
              ),
              // downloads page
              GoRoute(
                path: Routes.downloads.localPath,
                name: Routes.downloads.name,
                pageBuilder: defaultPageBuilder(const DownloadsPage()),
              ),
            ],
          ),

          // Library page
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: Routes.libraryBrowser.localPath,
                name: Routes.libraryBrowser.name,
                pageBuilder: defaultPageBuilder(const LibraryBrowserPage()),
              ),
            ],
          ),
          // search/explore page
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: Routes.explore.localPath,
                name: Routes.explore.name,
                // builder: (context, state) => const ExplorePage(),
                pageBuilder: defaultPageBuilder(const ExplorePage()),
              ),
              // search page
              GoRoute(
                path: Routes.search.localPath,
                name: Routes.search.name,
                pageBuilder: (context, state) {
                  final params = state.uri.queryParameters;
                  final child = SearchResultPage(
                    // a new query is a new page, not new results in the old
                    key: ValueKey(params['q']),
                    query: params['q'] ?? '',
                    tab: SearchKind.values.asNameMap()[params['tab']],
                  );
                  return buildPageWithDefaultTransition(
                    context: context,
                    state: state,
                    child: child,
                  );
                },
              ),
            ],
          ),
          // you page
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: Routes.you.localPath,
                name: Routes.you.name,
                pageBuilder: defaultPageBuilder(const YouPage()),
                routes: [
                  GoRoute(
                    path: Routes.listeningHistory.pathName,
                    name: Routes.listeningHistory.name,
                    pageBuilder: defaultPageBuilder(
                      const ListeningHistoryPage(),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: Routes.settings.localPath,
                name: Routes.settings.name,
                // builder: (context, state) => const AppSettingsPage(),
                pageBuilder: defaultPageBuilder(const AppSettingsPage()),
                routes: [
                  GoRoute(
                    path: Routes.themeSettings.pathName,
                    name: Routes.themeSettings.name,
                    pageBuilder: defaultPageBuilder(const ThemeSettingsPage()),
                  ),
                  GoRoute(
                    path: Routes.autoSleepTimerSettings.pathName,
                    name: Routes.autoSleepTimerSettings.name,
                    pageBuilder: defaultPageBuilder(
                      const AutoSleepTimerSettingsPage(),
                    ),
                  ),
                  GoRoute(
                    path: Routes.notificationSettings.pathName,
                    name: Routes.notificationSettings.name,
                    pageBuilder: defaultPageBuilder(
                      const NotificationSettingsPage(),
                    ),
                  ),
                  GoRoute(
                    path: Routes.playerSettings.pathName,
                    name: Routes.playerSettings.name,
                    pageBuilder: defaultPageBuilder(const PlayerSettingsPage()),
                  ),
                  GoRoute(
                    path: Routes.shakeDetectorSettings.pathName,
                    name: Routes.shakeDetectorSettings.name,
                    pageBuilder: defaultPageBuilder(
                      const ShakeDetectorSettingsPage(),
                    ),
                  ),
                  GoRoute(
                    path: Routes.downloadSettings.pathName,
                    name: Routes.downloadSettings.name,
                    pageBuilder: defaultPageBuilder(
                      const DownloadSettingsPage(),
                    ),
                  ),
                  GoRoute(
                    path: Routes.homePageSettings.pathName,
                    name: Routes.homePageSettings.name,
                    pageBuilder: defaultPageBuilder(
                      const HomePageSettingsPage(),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: Routes.userManagement.localPath,
                name: Routes.userManagement.name,
                // builder: (context, state) => const UserManagementPage(),
                pageBuilder: defaultPageBuilder(const ServerManagerPage()),
              ),
            ],
          ),
        ],
      ),

      // loggers page
      GoRoute(
        path: Routes.logs.localPath,
        name: Routes.logs.name,
        // builder: (context, state) => const LogsPage(),
        pageBuilder: defaultPageBuilder(const LogsPage()),
      ),
    ],
  );

  Page handleCallback(BuildContext context, GoRouterState state) {
    appLogger.fine('Browser sign-in came back');
    return buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: CallbackPage(key: ValueKey(state.uri), redirect: state.uri),
    );
  }
}
