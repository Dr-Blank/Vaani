import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/text/line_height.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart' show activeLibraryProvider;
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart';
import 'package:vaani/features/browse/view/entity_header.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/widgets/clamped_text.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/person_avatar.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// An author: photo, bio, series, then every book, paged and sortable.
/// [author] or [name] (what the opener knew) shows while the rest loads.
class AuthorPage extends HookConsumerWidget {
  const AuthorPage({super.key, required this.id, this.author, this.name});

  final AuthorId id;
  final Author? author;
  final String? name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(authorDetailsProvider(id));
    final known = detail.value?.author ?? author;
    final displayName = known?.name ?? name ?? '';
    final library = known?.libraryId ?? ref.watch(activeLibraryProvider);
    final sort = useState(const ItemSort(field: SortField.publishedYear));
    final noBooks = useQuip(Quips.noBooksHere);
    final series = detail.value?.series ?? const <SeriesDetail>[];
    final description = known?.description?.trim();

    final query = library == null
        ? null
        : ItemQuery(
            libraryId: library,
            filter: ItemFilter.author(AuthorRef(id: id, name: displayName)),
            sort: sort.value,
          );
    final pages = query == null
        ? null
        : ref.watch(browsedItemsProvider(query)).value;
    final stats = [
      ?totalLabel(pages) ?? bookCount(known?.numBooks ?? 0),
      if (series.isNotEmpty)
        series.length == 1 ? '1 series' : '${series.length} series',
    ].join(' · ');

    final header = <Widget>[
      EntityAppBar(
        name: displayName,
        actions: [
          IconButton(
            tooltip: 'Sort',
            icon: const Icon(Icons.sort),
            onPressed: () async {
              final chosen = await showSortSheet(context, sort.value);
              if (chosen != null) sort.value = chosen;
            },
          ),
          const LayoutToggleButton(),
        ],
      ),
      SliverToBoxAdapter(
        child: EntityHeader(
          media: Hero(
            tag: HeroTagPrefixes.authorAvatar + id.value,
            child: PersonAvatar(
              name: displayName,
              image: known?.image,
              size: 128,
            ),
          ),
          name: displayName,
          stats: stats.isEmpty ? null : stats,
          below: [
            if (description != null && description.isNotEmpty) ...[
              const SizedBox(height: 16),
              ClampedText(description),
            ],
          ],
        ),
      ),
      if (series.isNotEmpty) ...[
        SliverToBoxAdapter(
          child: SectionHeader(title: 'Series', count: '${series.length}'),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: seriesShelfHeight(context),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: series.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, i) => SeriesShelfTile(series: series[i]),
            ),
          ),
        ),
      ],
      SliverToBoxAdapter(
        child: SectionHeader(title: 'Books', count: totalLabel(pages)),
      ),
    ];

    return Scaffold(
      body: query == null
          ? CustomScrollView(slivers: header)
          : BrowsedBooksView(
              query: query,
              header: header,
              heroTagSuffix: 'author',
              empty: StateMessage(
                icon: Icons.menu_book_outlined,
                title: const TextSpan(text: 'No books by this author'),
                body: noBooks,
              ),
            ),
    );
  }
}

/// Room for a [SeriesShelfTile]: the cover stack, the gap, its name and
/// book count at the user's text size.
double seriesShelfHeight(BuildContext context) {
  final text = Theme.of(context).textTheme;
  return _seriesCover +
      8 +
      lineHeight(context, text.bodyLarge) +
      lineHeight(context, text.bodySmall) +
      2;
}

const _seriesCover = 120.0;

/// A series of the author, in the row above their books.
class SeriesShelfTile extends StatelessWidget {
  const SeriesShelfTile({super.key, required this.series});

  final SeriesDetail series;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: _seriesCover,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () =>
            context.openSeries(series: series.series, books: series.books),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: HeroTagPrefixes.seriesCovers + series.series.id.value,
              child: SeriesCoverStack(
                books: [for (final b in series.books) b.id],
                size: _seriesCover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              series.series.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyLarge,
            ),
            if (bookCount(series.books.length) case final count?)
              Text(
                count,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
