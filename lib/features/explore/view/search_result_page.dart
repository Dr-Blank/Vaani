import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/browse/view/browsed_books.dart'
    show LayoutToggleButton;
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/providers/search_result_provider.dart';
import 'package:vaani/features/explore/view/search_rows.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' show BrowseLayout;
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/item_grid_tile.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart' show SearchResults;

/// Rows per kind on the "All" tab before "See all".
const resultsPerSection = 5;

/// From this width the "All" tab puts books beside everything else.
const twoPaneWidth = 840.0;

/// Everything that matches [query], a tab per kind with its count.
class SearchResultPage extends HookConsumerWidget {
  const SearchResultPage({super.key, required this.query, this.tab});

  final String query;

  /// The tab to open on; "All" when null or when it has no matches.
  final SearchKind? tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchResultProvider(query));
    final field = useTextEditingController(text: query);

    void search(String text) {
      final next = text.trim();
      if (next.isEmpty || next == query) return;
      ref.read(recentSearchesProvider.notifier).add(next);
      context.replaceNamed(Routes.search.name, queryParameters: {'q': next});
    }

    final searchField = TextField(
      controller: field,
      textInputAction: TextInputAction.search,
      onSubmitted: search,
      decoration: InputDecoration(
        hintText: 'Search',
        border: InputBorder.none,
        suffixIcon: ListenableBuilder(
          listenable: field,
          builder: (context, _) => field.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: 'Clear',
                  icon: const Icon(Icons.close),
                  onPressed: field.clear,
                ),
        ),
      ),
    );

    final appBar = AppBar(
      titleSpacing: 0,
      title: searchField,
      actions: const [LayoutToggleButton()],
    );

    return switch (results) {
      AsyncData(:final value) when SearchKind.found(value).length == 1 =>
        Scaffold(
          appBar: appBar,
          body: _NoResults(query: query),
        ),
      AsyncData(:final value) => _Results(
        appBar: appBar,
        query: query,
        results: value,
        tab: tab,
      ),
      AsyncError(:final error) => Scaffold(
        appBar: appBar,
        body: LoadError(
          error: error,
          onRetry: () => ref.invalidate(searchResultProvider(query)),
          actions: [
            OutlinedButton(
              onPressed: () => context.pushNamed(Routes.downloads.name),
              child: const Text('Downloads'),
            ),
          ],
        ),
      ),
      _ => Scaffold(
        appBar: appBar,
        body: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [for (var i = 0; i < 8; i++) const SkeletonRow()],
        ),
      ),
    };
  }
}

class _NoResults extends HookWidget {
  const _NoResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final quip = useQuip(Quips.noSearchResults);
    return StateMessage(
      icon: Icons.search_off,
      title: queryEcho(context, before: 'No results for ', query: query),
      body: quip,
      actions: [
        FilledButton.tonal(
          onPressed: context.openGenres,
          child: const Text('Browse genres'),
        ),
      ],
    );
  }
}

/// Counts are exact below [resultLimit]; at it, there may be more.
String resultCount(int count) =>
    count >= resultLimit ? '$resultLimit+' : '$count';

class _Results extends HookConsumerWidget {
  const _Results({
    required this.appBar,
    required this.query,
    required this.results,
    required this.tab,
  });

  final AppBar appBar;
  final String query;
  final SearchResults results;
  final SearchKind? tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kinds = SearchKind.found(results);
    final initial = tab == null
        ? 0
        : kinds.indexOf(tab!).clamp(0, kinds.length);
    final grid =
        ref.watch(appSettingsProvider.select((s) => s.browseLayout)) ==
        BrowseLayout.grid;

    return DefaultTabController(
      key: ValueKey(kinds.length),
      length: kinds.length,
      initialIndex: initial,
      child: Builder(
        builder: (context) =>
            _scaffold(context, kinds, DefaultTabController.of(context), grid),
      ),
    );
  }

  Widget _scaffold(
    BuildContext context,
    List<SearchKind> kinds,
    TabController tabs,
    bool grid,
  ) {
    void showKind(SearchKind kind) => tabs.animateTo(kinds.indexOf(kind));

    return Scaffold(
      appBar: AppBar(
        titleSpacing: appBar.titleSpacing,
        title: appBar.title,
        actions: appBar.actions,
        bottom: kinds.length > 2
            ? TabBar(
                controller: tabs,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  for (final kind in kinds)
                    Tab(
                      text: kind == SearchKind.all
                          ? kind.label
                          : '${kind.label} '
                                '${resultCount(kind.countIn(results))}',
                    ),
                ],
              )
            : null,
      ),
      body: TabBarView(
        controller: tabs,
        children: [
          for (final kind in kinds)
            if (kind == SearchKind.all)
              _AllTab(query: query, results: results, showKind: showKind)
            else
              _KindTab(query: query, results: results, kind: kind, grid: grid),
        ],
      ),
    );
  }
}

/// The best few of every kind; each section leads to its tab.
class _AllTab extends StatelessWidget {
  const _AllTab({
    required this.query,
    required this.results,
    required this.showKind,
  });

  final String query;
  final SearchResults results;
  final void Function(SearchKind) showKind;

  @override
  Widget build(BuildContext context) {
    List<Widget> section(SearchKind kind) {
      final count = kind.countIn(results);
      if (count == 0) return const [];
      final more = count > resultsPerSection;
      final names = kind == SearchKind.tags || kind == SearchKind.genres;
      return [
        SectionHeader(
          title: kind.label,
          count: resultCount(count),
          onSeeAll: more || names ? () => showKind(kind) : null,
          seeAllLabel: 'See all ${kind.noun}',
          seeAllText: !more,
        ),
        ...searchRows(
          results,
          kind,
          query: query,
          open: _openFrom(context),
          compact: false,
          limit: resultsPerSection,
        ),
        if (more)
          SeeAllRow(
            label: TextSpan(text: 'See all ${resultCount(count)} ${kind.noun}'),
            onTap: () => showKind(kind),
          ),
        const SizedBox(height: 8),
      ];
    }

    const media = [SearchKind.books, SearchKind.podcasts];
    final others = SearchKind.values
        .skip(1)
        .where((k) => !media.contains(k))
        .toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= twoPaneWidth) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: ListView(
                  children: [for (final k in media) ...section(k)],
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                flex: 2,
                child: ListView(
                  children: [for (final k in others) ...section(k)],
                ),
              ),
            ],
          );
        }
        return ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            for (final k in [...media, ...others]) ...section(k),
          ],
        );
      },
    );
  }
}

/// Every match of one kind; books also as a grid.
class _KindTab extends StatelessWidget {
  const _KindTab({
    required this.query,
    required this.results,
    required this.kind,
    required this.grid,
  });

  final String query;
  final SearchResults results;
  final SearchKind kind;
  final bool grid;

  @override
  Widget build(BuildContext context) {
    final full = kind.countIn(results) >= resultLimit;
    final footer = full
        ? const SliverToBoxAdapter(child: _LimitFooter())
        : const SliverToBoxAdapter(child: SizedBox(height: 24));
    final items = kind == SearchKind.books
        ? results.books
        : kind == SearchKind.podcasts
        ? results.podcasts
        : null;
    if (grid && items != null) {
      return CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid.builder(
              gridDelegate: itemGridDelegate(context),
              itemCount: items.length,
              itemBuilder: (context, i) =>
                  ItemGridTile(item: items[i], heroTagSuffix: 'search'),
            ),
          ),
          footer,
        ],
      );
    }
    final rows = searchRows(
      results,
      kind,
      query: query,
      open: _openFrom(context),
      compact: false,
    );
    return CustomScrollView(
      slivers: [
        SliverList.list(children: rows),
        footer,
      ],
    );
  }
}

/// Results open straight from the page: there is no view to close first.
OpenResult _openFrom(BuildContext context) =>
    (navigate) => navigate(context);

class _LimitFooter extends StatelessWidget {
  const _LimitFooter();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Text(
        'Showing the top $resultLimit. Add a word to narrow it down.',
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
