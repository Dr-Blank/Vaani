import 'package:material_ui/material_ui.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/browse/view/browsed_books.dart' show FilterKind;
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/genre_icon.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/item_list_tile.dart';
import 'package:vaani/shared/widgets/person_avatar.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// What a search can find, in the order sections and tabs show them.
enum SearchKind {
  all('All', 'results'),
  books('Books', 'books'),
  authors('Authors', 'authors'),
  series('Series', 'series'),
  narrators('Narrators', 'narrators'),
  podcasts('Podcasts', 'podcasts'),
  tags('Tags', 'tags'),
  genres('Genres', 'genres');

  const SearchKind(this.label, this.noun);

  final String label;

  /// Lower case, for "See all 12 books".
  final String noun;

  /// How many of this kind [results] holds; zero for [all].
  int countIn(SearchResults results) => switch (this) {
    all => 0,
    books => results.books.length,
    authors => results.authors.length,
    series => results.series.length,
    narrators => results.narrators.length,
    podcasts => results.podcasts.length,
    tags => results.tags.length,
    genres => results.genres.length,
  };

  /// Kinds with at least one match, [all] first.
  static List<SearchKind> found(SearchResults results) => [
    all,
    for (final kind in values.skip(1))
      if (kind.countIn(results) > 0) kind,
  ];
}

/// Opens a search result: closes whatever is in front first (the search
/// view), remembers the query, then navigates from [origin].
typedef OpenResult = void Function(void Function(BuildContext origin) open);

/// The rows of one [kind] in [results], at most [limit]. Tags and genres
/// come back as one chip wrap.
List<Widget> searchRows(
  SearchResults results,
  SearchKind kind, {
  required String query,
  required OpenResult open,
  required bool compact,
  int? limit,
  String heroTagSuffix = 'search',
}) {
  Iterable<T> cut<T>(List<T> list) => limit == null ? list : list.take(limit);
  return switch (kind) {
    SearchKind.all => const [],
    SearchKind.books || SearchKind.podcasts => [
      for (final item in cut<ItemSummary>(
        kind == SearchKind.books ? results.books : results.podcasts,
      ))
        Builder(
          builder: (context) => ItemListTile(
            item: item,
            query: query,
            compact: compact,
            heroTagSuffix: heroTagSuffix,
            onOpened: () => open((_) {}),
          ),
        ),
    ],
    SearchKind.authors => [
      for (final author in cut(results.authors))
        EntityListTile(
          leading: PersonAvatar(
            name: author.name,
            image: author.image,
            size: compact ? 48 : 56,
          ),
          leadingHero: HeroTagPrefixes.authorAvatar + author.id.value,
          name: author.name,
          secondary: bookCount(author.numBooks),
          query: query,
          compact: compact,
          onTap: () => open((o) => o.openAuthor(author: author)),
        ),
    ],
    SearchKind.series => [
      for (final series in cut(results.series))
        EntityListTile(
          leading: SeriesCoverStack(
            books: [for (final b in series.books) b.id],
            size: compact ? 48 : 56,
          ),
          name: series.series.name,
          secondary: _seriesLine(series),
          query: query,
          compact: compact,
          leadingHero: HeroTagPrefixes.seriesCovers + series.series.id.value,
          onTap: () => open(
            (o) => o.openSeries(series: series.series, books: series.books),
          ),
        ),
    ],
    SearchKind.narrators => [
      for (final narrator in cut(results.narrators))
        EntityListTile(
          leading: PersonAvatar(
            name: narrator.name,
            size: compact ? 48 : 56,
            badge: Icons.mic,
          ),
          leadingHero: FilterKind.narrator.iconHero(narrator.name),
          name: narrator.name,
          secondary: ['Narrator', ?bookCount(narrator.numBooks)].join(' · '),
          query: query,
          compact: compact,
          onTap: () => open((o) => o.openNarrator(narrator.name)),
        ),
    ],
    SearchKind.tags || SearchKind.genres => [
      for (final name in cut(
        kind == SearchKind.tags ? results.tags : results.genres,
      ))
        EntityListTile(
          leading: IconDisc(
            icon: kind == SearchKind.tags
                ? Icons.sell_outlined
                : genreIcon(name),
          ),
          leadingHero: _filterOf(kind).iconHero(name),
          name: name,
          query: query,
          compact: compact,
          onTap: () => open(
            (o) =>
                kind == SearchKind.tags ? o.openTag(name) : o.openGenre(name),
          ),
        ),
    ],
  };
}

/// Tags then genres as chips, for the "All" view where a row each would
/// crowd out the books.
Widget nameChips(
  SearchResults results, {
  required String query,
  required OpenResult open,
  int limit = 8,
}) => Padding(
  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
  child: Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (name, isTag) in [
        for (final t in results.tags) (t, true),
        for (final g in results.genres) (g, false),
      ].take(limit))
        FilterChipLink(
          kind: isTag ? FilterKind.tag : FilterKind.genre,
          name: name,
          label: highlightMatch(name, query),
          onPressed: () =>
              open((o) => isTag ? o.openTag(name) : o.openGenre(name)),
        ),
    ],
  ),
);

FilterKind _filterOf(SearchKind kind) =>
    kind == SearchKind.tags ? FilterKind.tag : FilterKind.genre;

/// A genre or tag as a chip whose icon flies to its page.
class FilterChipLink extends StatelessWidget {
  const FilterChipLink({
    super.key,
    required this.kind,
    required this.name,
    required this.onPressed,
    this.label,
  });

  final FilterKind kind;
  final String name;
  final VoidCallback onPressed;

  /// In place of the plain name, e.g. with the query in bold.
  final InlineSpan? label;

  @override
  Widget build(BuildContext context) => ActionChip(
    avatar: Hero(
      tag: kind.iconHero(name),
      child: Icon(kind.iconFor(name), size: 18),
    ),
    label: Text.rich(label ?? TextSpan(text: name)),
    onPressed: onPressed,
  );
}

String _seriesLine(SeriesDetail series) {
  final authors = {for (final b in series.books) b.authors.firstOrNull?.name}
      .nonNulls
      .toSet();
  return [
    ?bookCount(
      series.books.isEmpty ? series.series.numBooks : series.books.length,
    ),
    if (authors.length == 1) authors.single,
  ].join(' · ');
}
