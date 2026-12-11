import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart' show activeLibraryProvider;
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart';
import 'package:vaani/features/browse/view/entity_header.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/person_avatar.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Every book of a narrator, genre or tag in the active library, paged and
/// sortable, newest first.
class FilteredBooksPage extends HookConsumerWidget {
  const FilteredBooksPage({super.key, required this.kind, required this.name});

  final FilterKind kind;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final library = ref.watch(activeLibraryProvider);
    final sort = useState(
      const ItemSort(field: SortField.addedAt, descending: true),
    );
    final noBooks = useQuip(Quips.noBooksHere);
    final query = library == null
        ? null
        : ItemQuery(
            libraryId: library,
            filter: kind.filter(name),
            sort: sort.value,
          );
    final pages = query == null
        ? null
        : ref.watch(browsedItemsProvider(query)).value;
    final count = totalLabel(pages);

    final header = <Widget>[
      EntityAppBar(
        name: name,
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
            tag: kind.iconHero(name),
            child: kind == FilterKind.narrator
                ? PersonAvatar(name: name, size: 96, badge: Icons.mic)
                : IconDisc(icon: kind.iconFor(name), size: 72),
          ),
          name: name,
          stats: [kind.label, ?count].join(' · '),
        ),
      ),
      SliverToBoxAdapter(
        child: SectionHeader(title: 'Books', count: count),
      ),
    ];

    return Scaffold(
      body: query == null
          ? CustomScrollView(slivers: header)
          : BrowsedBooksView(
              query: query,
              header: header,
              heroTagSuffix: kind.name,
              empty: StateMessage(
                icon: kind.icon,
                title: TextSpan(text: 'No books for $name'),
                body: noBooks,
              ),
            ),
    );
  }
}
