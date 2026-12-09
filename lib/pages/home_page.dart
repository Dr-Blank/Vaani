import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/home/providers/home_shelves_provider.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart'
    show appSettingsProvider;
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/widgets/load_error.dart';

import '../shared/widgets/shelves/home_shelf.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final views = ref.watch(homeShelvesProvider);
    final noShelves = useQuip(Quips.noShelves);
    final scrollController = useScrollController();
    final appSettings = ref.watch(appSettingsProvider);
    final homePageSettings = appSettings.homePageSettings;
    void refresh() => ref.read(homeShelvesProvider.notifier).refresh();
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          child: Text(
            'Vaani',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          onTap: () {
            // scroll to the top of the page
            scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            refresh();
          },
        ),
      ),
      body: Container(
        child: views.when(
          data: (data) {
            if (data.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(noShelves),
                    // try again button
                    ElevatedButton(
                      onPressed: () async {
                        await ref
                            .read(activeLibraryProvider.notifier)
                            .choose(null);
                        refresh();
                      },
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              );
            }
            final shelvesToDisplay = data.map((shelf) {
              // check if showPlayButton is enabled for the shelf
              // using the id of the shelf
              final showPlayButton = switch (shelf.id) {
                'continue-listening' =>
                  homePageSettings.showPlayButtonOnContinueListeningShelf,
                'continue-series' =>
                  homePageSettings.showPlayButtonOnContinueSeriesShelf,
                'listen-again' =>
                  homePageSettings.showPlayButtonOnListenAgainShelf,
                _ => homePageSettings.showPlayButtonOnAllRemainingShelves,
              };
              return HomeShelf(
                title: shelf.label,
                shelf: shelf,
                showPlayButton: showPlayButton,
              );
            }).toList();
            return RefreshIndicator(
              onRefresh: () async {
                refresh();
                // A failure shows as the page's error state.
                await ref
                    .read(homeShelvesProvider.future)
                    .then((_) {}, onError: (Object _) {});
              },
              child: ListView.separated(
                itemBuilder: (context, index) => shelvesToDisplay[index],
                separatorBuilder: (context, index) => Divider(
                  color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
                  indent: 16,
                  endIndent: 16,
                ),
                itemCount: shelvesToDisplay.length,
                controller: scrollController,
              ),
            );
          },
          loading: () => const HomePageSkeleton(),
          error: (error, stack) => LoadError(
            error: error,
            onRetry: refresh,
            actions: [
              OutlinedButton.icon(
                onPressed: () => context.pushNamed(Routes.userManagement.name),
                icon: const Icon(Icons.manage_accounts_outlined),
                label: const Text('Accounts'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePageSkeleton extends StatelessWidget {
  const HomePageSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
