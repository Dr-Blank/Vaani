import 'dart:math' show max;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart' show activeLibraryProvider;
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart' show FilterKind;
import 'package:vaani/features/explore/view/search_rows.dart'
    show FilterChipLink;
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/providers/search_controller.dart';
import 'package:vaani/features/explore/providers/search_suggestions_provider.dart';
import 'package:vaani/features/explore/view/search_suggestions_view.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart'
    show currentLibraryProvider, librariesProvider;
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/genre_icon.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/text/line_height.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart' show LibraryFilterValues;

/// Genres on the Explore page before "All genres".
const exploreGenreCount = 9;

/// Tags on the Explore page before "All tags".
const exploreTagCount = 12;

/// Content wider than this is centred, so rows stay readable on tablets.
const _maxContentWidth = 960.0;

/// Search, recent searches, and ways into the library by genre and tag.
class ExplorePage extends HookConsumerWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final library = ref.watch(activeLibraryProvider);
    final values = ref.watch(activeFilterValuesProvider);
    final recents = ref.watch(recentSearchesProvider).value ?? const [];
    // A new mix of genres and tags on each load and pull to refresh, to
    // wander into something new; steady in between, so they don't move
    // under a thumb.
    final shuffles = useState(0);
    final genres = values.value?.genres ?? const <String>[];
    final tags = values.value?.tags ?? const <String>[];
    final shuffledGenres = useMemoized(() => [...genres]..shuffle(), [
      genres,
      shuffles.value,
    ]);
    final shuffledTags = useMemoized(() => [...tags]..shuffle(), [
      tags,
      shuffles.value,
    ]);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final side = ((constraints.maxWidth - _maxContentWidth) / 2).clamp(
            0.0,
            double.infinity,
          );
          final padding = EdgeInsets.symmetric(horizontal: side);
          return RefreshIndicator(
            onRefresh: () async {
              shuffles.value++;
              ref.read(activeFilterValuesProvider.notifier).refresh();
              await ref
                  .read(activeFilterValuesProvider.future)
                  .catchError((_) => null);
            },
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  title: const Text('Explore'),
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(72),
                    child: Padding(
                      padding:
                          padding + const EdgeInsets.fromLTRB(16, 4, 16, 12),
                      child: const ExploreSearchBar(),
                    ),
                  ),
                ),
                if (library == null)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: StateMessage(
                      icon: Icons.library_books_outlined,
                      title: TextSpan(text: 'No library chosen'),
                      body:
                          'Pick a library in Library to search and browse it.',
                    ),
                  )
                else ...[
                  if (recents.isNotEmpty)
                    SliverPadding(
                      padding: padding,
                      sliver: SliverToBoxAdapter(
                        child: _RecentChips(recents: recents),
                      ),
                    ),
                  ..._browseSlivers(
                    context,
                    ref,
                    values,
                    shuffledGenres,
                    shuffledTags,
                    padding,
                  ),
                ],
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _browseSlivers(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<LibraryFilterValues?> values,
    List<String> genres,
    List<String> tags,
    EdgeInsets padding,
  ) {
    final loaded = values.value;
    if (loaded == null) {
      if (values case AsyncError(:final error)) {
        return [
          SliverFillRemaining(
            hasScrollBody: false,
            child: LoadError(
              error: error,
              onRetry: () =>
                  ref.read(activeFilterValuesProvider.notifier).refresh(),
            ),
          ),
        ];
      }
      return [SliverPadding(padding: padding, sliver: const _GenreSkeleton())];
    }
    if (loaded.genres.isEmpty && loaded.tags.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: StateMessage(
            icon: Icons.category_outlined,
            title: const TextSpan(text: 'No genres or tags'),
            body: pickQuip(Quips.nothingToBrowse),
          ),
        ),
      ];
    }
    final shownGenres = genres.length > exploreGenreCount + 1
        ? genres.take(exploreGenreCount).toList()
        : genres;
    final shownTags = tags.length > exploreTagCount + 1
        ? tags.take(exploreTagCount).toList()
        : tags;
    return [
      if (genres.isNotEmpty) ...[
        SliverPadding(
          padding: padding,
          sliver: SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Genres',
              count: '${genres.length}',
              // all on show: the full list would add nothing
              onSeeAll: shownGenres == genres ? null : context.openGenres,
              seeAllLabel: 'See all genres',
            ),
          ),
        ),
        SliverPadding(
          padding: padding + const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid.builder(
            gridDelegate: _genreGrid(context),
            itemCount: shownGenres.length + (shownGenres == genres ? 0 : 1),
            itemBuilder: (context, i) => i < shownGenres.length
                ? GenreTile(
                    label: shownGenres[i],
                    icon: genreIcon(shownGenres[i]),
                    onTap: () => context.openGenre(shownGenres[i]),
                    iconHero: FilterKind.genre.iconHero(shownGenres[i]),
                  )
                : GenreTile(
                    label: 'All genres',
                    icon: Icons.apps,
                    onTap: context.openGenres,
                  ),
          ),
        ),
      ],
      if (tags.isNotEmpty) ...[
        SliverPadding(
          padding: padding + const EdgeInsets.only(top: 16),
          sliver: SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Tags',
              count: '${tags.length}',
              onSeeAll: shownTags == tags ? null : context.openTags,
              seeAllLabel: 'See all tags',
            ),
          ),
        ),
        SliverPadding(
          padding: padding + const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tag in shownTags)
                  FilterChipLink(
                    kind: FilterKind.tag,
                    name: tag,
                    onPressed: () => context.openTag(tag),
                  ),
                if (shownTags != tags)
                  ActionChip(
                    avatar: const Icon(Icons.apps, size: 18),
                    label: Text('All ${tags.length} tags'),
                    onPressed: context.openTags,
                  ),
              ],
            ),
          ),
        ),
      ],
    ];
  }
}

/// The search field. Opens the search view, which shows recent searches and
/// live suggestions; submitting opens the full results.
class ExploreSearchBar extends HookConsumerWidget {
  const ExploreSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(globalSearchControllerProvider);
    final library = ref.watch(activeLibraryProvider);
    final several = (ref.watch(librariesProvider).value?.length ?? 0) > 1;
    final libraryName = ref.watch(currentLibraryProvider).value?.name;
    final hint = several && libraryName != null
        ? 'Search in $libraryName'
        : 'Search books, authors, series…';

    void openView() {
      if (library != null) openSearchView(controller);
    }

    void submit(String text) {
      final query = text.trim();
      if (query.isEmpty) return;
      ref.read(recentSearchesProvider.notifier).add(query);
      if (controller.isOpen) controller.closeView(query);
      context.pushNamed(Routes.search.name, queryParameters: {'q': query});
    }

    void open(void Function(BuildContext origin) navigate) {
      ref.read(recentSearchesProvider.notifier).add(controller.text);
      if (controller.isOpen) controller.closeView(controller.text);
      navigate(context);
    }

    return SearchAnchor(
      searchController: controller,
      isFullScreen: MediaQuery.sizeOf(context).width < 600,
      viewHintText: hint,
      textInputAction: TextInputAction.search,
      dividerColor: Colors.transparent,
      viewOnChanged: ref.read(searchSuggestionsProvider.notifier).type,
      viewOnSubmitted: submit,
      viewOnOpen: () =>
          ref.read(searchSuggestionsProvider.notifier).type(controller.text),
      viewBuilder: (_) => SearchSuggestionsView(
        controller: controller,
        submit: submit,
        open: open,
      ),
      suggestionsBuilder: (_, _) => const [],
      builder: (context, controller) => SearchBar(
        controller: controller,
        enabled: library != null,
        hintText: library == null ? 'Choose a library to search' : hint,
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.surfaceContainerHigh,
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 16),
        ),
        leading: const Icon(Icons.search),
        onTap: openView,
        onChanged: (_) => openView(),
      ),
    );
  }
}

class _RecentChips extends ConsumerWidget {
  const _RecentChips({required this.recents});

  final List<String> recents;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(recentSearchesProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent searches',
          trailing: TextButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final cleared = await notifier.clear();
              messenger
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: const Text('Recent searches cleared'),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () => notifier.restore(cleared),
                    ),
                  ),
                );
            },
            child: const Text('Clear all'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final query in recents)
                InputChip(
                  avatar: const Icon(Icons.history, size: 18),
                  label: Text(query),
                  onPressed: () {
                    notifier.add(query);
                    context.pushNamed(
                      Routes.search.name,
                      queryParameters: {'q': query},
                    );
                  },
                  onDeleted: () => notifier.remove(query),
                  deleteButtonTooltipMessage: 'Remove $query',
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Genre tile height: 64, or two label lines and padding when the text is
/// large enough to need more.
double genreTileExtent(BuildContext context) {
  final line = lineHeight(context, Theme.of(context).textTheme.titleSmall);
  return max(64, 2 * line + 16);
}

SliverGridDelegate _genreGrid(BuildContext context) =>
    SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 200,
      mainAxisExtent: genreTileExtent(context),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
    );

/// A genre as a tonal tile with its icon.
class GenreTile extends StatelessWidget {
  const GenreTile({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.iconHero,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  /// Tag under which the icon flies to the genre's page.
  final Object? iconHero;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              if (iconHero case final tag?)
                Hero(
                  tag: tag,
                  child: Icon(icon, color: scheme.primary),
                )
              else
                Icon(icon, color: scheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenreSkeleton extends StatelessWidget {
  const _GenreSkeleton();

  @override
  Widget build(BuildContext context) => SliverMainAxisGroup(
    slivers: [
      const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Skeleton.text(width: 96, height: 16),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid.builder(
          gridDelegate: _genreGrid(context),
          itemCount: exploreGenreCount + 1,
          itemBuilder: (_, _) => const Skeleton(radius: 12),
        ),
      ),
    ],
  );
}
