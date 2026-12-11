import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/explore/providers/recent_searches_provider.dart';
import 'package:vaani/features/explore/providers/search_suggestions_provider.dart';
import 'package:vaani/features/explore/view/search_rows.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/genre_icon.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/load_error.dart' show describeLoadError;
import 'package:vaani/shared/widgets/person_avatar.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show LibraryFilterValues, NetworkException, SearchResults;

/// Rows per kind in the "All" suggestions before "See all".
const suggestionsPerKind = 3;

/// Tag and genre chips in the "All" suggestions.
const namesShown = 8;

/// The body of the search view: recent searches before typing, live
/// matches after.
class SearchSuggestionsView extends HookConsumerWidget {
  const SearchSuggestionsView({
    super.key,
    required this.controller,
    required this.submit,
    required this.open,
  });

  final SearchController controller;

  /// Opens the full results for a query.
  final void Function(String query) submit;
  final OpenResult open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = useListenableSelector(controller, () => controller.text);
    final suggestions = ref.watch(searchSuggestionsProvider);
    final kind = useState(SearchKind.all);
    final query = text.trim();
    // A new search (after the field was cleared) starts on "All". Not reset
    // per keystroke: narrowing "dun" to "dune" keeps the kind picked.
    useEffect(() {
      kind.value = SearchKind.all;
      return null;
    }, [query.isEmpty]);

    if (query.isEmpty) {
      return _Recents(controller: controller, submit: submit);
    }

    final results = suggestions.query == query ? suggestions.results : null;
    final shownResults = results ?? suggestions.results;
    final kinds = shownResults == null
        ? const <SearchKind>[]
        : SearchKind.found(shownResults);
    final selected = kinds.contains(kind.value) ? kind.value : SearchKind.all;

    void seeAll(SearchKind kind) => open(
      (origin) => origin.pushNamed(
        Routes.search.name,
        queryParameters: {
          'q': query,
          if (kind != SearchKind.all) 'tab': kind.name,
        },
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 2,
          child: suggestions.loading ? const LinearProgressIndicator() : null,
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: kinds.length > 2
              ? SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      for (final k in kinds)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(k.label),
                            selected: k == selected,
                            onSelected: (_) => kind.value = k,
                          ),
                        ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        Expanded(
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              ListTile(
                leading: const Icon(Icons.search),
                title: Text.rich(
                  queryEcho(context, before: 'Search for ', query: query),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => submit(query),
              ),
              if (suggestions.error case final error?
                  when suggestions.query == query)
                ..._failed(context, ref, error, query)
              else if (shownResults != null)
                ..._matches(
                  context,
                  shownResults,
                  selected,
                  query,
                  seeAll,
                  settled: results != null && !suggestions.loading,
                ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _matches(
    BuildContext context,
    SearchResults results,
    SearchKind selected,
    String query,
    void Function(SearchKind) seeAll, {
    required bool settled,
  }) {
    if (SearchKind.found(results).length == 1) {
      if (!settled) return const [];
      return [
        InlineStateMessage(
          icon: Icons.search_off,
          title: queryEcho(context, before: 'No matches for ', query: query),
          body: 'Try fewer or other words.',
        ),
      ];
    }
    if (selected != SearchKind.all) {
      final count = selected.countIn(results);
      return [
        ...searchRows(
          results,
          selected,
          query: query,
          open: open,
          compact: true,
          heroTagSuffix: 'suggest',
        ),
        SeeAllRow(
          label: TextSpan(
            text:
                'See all ${selected.noun}'
                '${count >= suggestionLimit ? '' : ' ($count)'}',
          ),
          onTap: () => seeAll(selected),
        ),
      ];
    }
    final names = results.tags.length + results.genres.length;
    return [
      for (final kind in SearchKind.found(results).skip(1))
        if (kind != SearchKind.tags && kind != SearchKind.genres) ...[
          SectionHeader(
            title: kind.label,
            count: _count(kind.countIn(results)),
            compact: true,
            onSeeAll: () => seeAll(kind),
            seeAllLabel: 'See all ${kind.noun}',
          ),
          ...searchRows(
            results,
            kind,
            query: query,
            open: open,
            compact: true,
            limit: suggestionsPerKind,
            heroTagSuffix: 'suggest',
          ),
        ],
      if (names > 0) ...[
        SectionHeader(
          title: results.genres.isEmpty
              ? 'Tags'
              : results.tags.isEmpty
              ? 'Genres'
              : 'Tags and genres',
          count: _count(names),
          compact: true,
          // more than the chips show: the results list them all
          onSeeAll: names > namesShown ? () => seeAll(SearchKind.all) : null,
          seeAllLabel: 'See all tags and genres',
        ),
        nameChips(results, query: query, open: open, limit: namesShown),
      ],
    ];
  }

  /// The server did not answer. Offline, names already cached still match.
  List<Widget> _failed(
    BuildContext context,
    WidgetRef ref,
    Object error,
    String query,
  ) {
    final (:icon, :title, :hint) = describeLoadError(error);
    final retry = TextButton(
      onPressed: ref.read(searchSuggestionsProvider.notifier).retry,
      child: const Text('Retry'),
    );
    final values = ref.watch(activeFilterValuesProvider).value;
    final local = error is NetworkException && values != null
        ? _localMatches(values, query)
        : const <(String, SearchKind)>[];
    return [
      InlineStateMessage(
        icon: icon,
        title: TextSpan(text: title),
        body: local.isEmpty ? hint : 'Showing names saved on this device.',
        action: retry,
      ),
      for (final (name, kind) in local)
        EntityListTile(
          leading: switch (kind) {
            SearchKind.narrators => PersonAvatar(
              name: name,
              size: 48,
              badge: Icons.mic,
            ),
            SearchKind.tags => const IconDisc(icon: Icons.sell_outlined),
            _ => IconDisc(icon: genreIcon(name)),
          },
          name: name,
          secondary: switch (kind) {
            SearchKind.narrators => 'Narrator',
            SearchKind.tags => 'Tag',
            _ => 'Genre',
          },
          query: query,
          compact: true,
          onTap: () => open(
            (o) => switch (kind) {
              SearchKind.narrators => o.openNarrator(name),
              SearchKind.tags => o.openTag(name),
              _ => o.openGenre(name),
            },
          ),
        ),
    ];
  }
}

/// Narrators, genres and tags whose names contain [query], at most
/// [suggestionLimit] of each.
List<(String, SearchKind)> _localMatches(
  LibraryFilterValues values,
  String query,
) {
  Iterable<(String, SearchKind)> match(List<String> names, SearchKind kind) =>
      names
          .where((name) => matchRanges(name, query).isNotEmpty)
          .take(suggestionLimit)
          .map((name) => (name, kind));
  return [
    ...match(values.narrators, SearchKind.narrators),
    ...match(values.genres, SearchKind.genres),
    ...match(values.tags, SearchKind.tags),
  ];
}

/// Suggestions are cut at [suggestionLimit], so a full kind may have more.
String _count(int count) =>
    count >= suggestionLimit ? '$suggestionLimit+' : '$count';

class _Recents extends ConsumerWidget {
  const _Recents({required this.controller, required this.submit});

  final SearchController controller;
  final void Function(String query) submit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recents = ref.watch(recentSearchesProvider).value ?? const [];
    final notifier = ref.read(recentSearchesProvider.notifier);
    if (recents.isEmpty) {
      return const InlineStateMessage(
        icon: Icons.search,
        title: TextSpan(text: 'Books, authors, series, narrators and tags'),
      );
    }
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        const SectionHeader(title: 'Recent searches', compact: true),
        for (final query in recents)
          Dismissible(
            key: ValueKey(query),
            onDismissed: (_) => notifier.remove(query),
            background: ColoredBox(
              color: Theme.of(context).colorScheme.errorContainer,
            ),
            child: ListTile(
              leading: const Icon(Icons.history),
              title: Text(query, maxLines: 1, overflow: TextOverflow.ellipsis),
              onTap: () => submit(query),
              trailing: IconButton(
                tooltip: 'Edit $query',
                icon: const Icon(Icons.north_west),
                onPressed: () => controller.value = TextEditingValue(
                  text: query,
                  selection: TextSelection.collapsed(offset: query.length),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
