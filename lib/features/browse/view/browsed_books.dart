import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' show BrowseLayout;
import 'package:vaani/shared/genre_icon.dart';
import 'package:vaani/shared/widgets/item_grid_tile.dart';
import 'package:vaani/shared/widgets/item_list_tile.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Kinds of name that filter a library's books.
enum FilterKind {
  narrator('Narrator', 'Narrators', Icons.mic_none),
  genre('Genre', 'Genres', Icons.category_outlined),
  tag('Tag', 'Tags', Icons.sell_outlined);

  const FilterKind(this.label, this.plural, this.icon);

  final String label;
  final String plural;
  final IconData icon;

  ItemFilter filter(String name) => switch (this) {
    narrator => ItemFilter.narrator(name),
    genre => ItemFilter.genre(name),
    tag => ItemFilter.tag(name),
  };

  IconData iconFor(String name) => this == genre ? genreIcon(name) : icon;

  /// Hero tag of [name]'s icon (avatar for a narrator), shared by every list
  /// that leads to its page and the page's header.
  String iconHero(String name) => this == narrator
      ? HeroTagPrefixes.narratorAvatar + name
      : '${HeroTagPrefixes.filterIcon}${this.name}/$name';
}

/// Sorts offered on book lists, with the words the sort sheet uses.
const sortLabels = {
  SortField.title: 'Title',
  SortField.authorName: 'Author',
  SortField.publishedYear: 'Published year',
  SortField.addedAt: 'Recently added',
  SortField.duration: 'Length',
};

/// Asks for a sort; null when dismissed.
Future<ItemSort?> showSortSheet(
  BuildContext context,
  ItemSort current, {
  Map<SortField, String> labels = sortLabels,
}) => showModalBottomSheet<ItemSort>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  builder: (context) {
    var field = current.field;
    var descending = current.descending;
    return StatefulBuilder(
      builder: (context, setState) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                'Sort by',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            RadioGroup<SortField>(
              groupValue: field,
              onChanged: (value) {
                if (value == null) return;
                Navigator.of(context)
                    .pop(ItemSort(field: value, descending: descending));
              },
              child: Column(
                children: [
                  for (final MapEntry(:key, :value) in labels.entries)
                    RadioListTile<SortField>(value: key, title: Text(value)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    label: Text('Ascending'),
                    icon: Icon(Icons.arrow_upward),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text('Descending'),
                    icon: Icon(Icons.arrow_downward),
                  ),
                ],
                selected: {descending},
                onSelectionChanged: (value) {
                  setState(() => descending = value.single);
                  Navigator.of(context)
                      .pop(ItemSort(field: field, descending: descending));
                },
              ),
            ),
          ],
        ),
      ),
    );
  },
);

/// Switches every book list between list and grid.
class LayoutToggleButton extends ConsumerWidget {
  const LayoutToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final grid = settings.browseLayout == BrowseLayout.grid;
    return IconButton(
      tooltip: grid ? 'Show as list' : 'Show as grid',
      icon: Icon(grid ? Icons.view_list_outlined : Icons.grid_view_outlined),
      onPressed: () => ref
          .read(appSettingsProvider.notifier)
          .update(
            settings.copyWith(
              browseLayout: grid ? BrowseLayout.list : BrowseLayout.grid,
            ),
          ),
    );
  }
}

/// Books matching [query], page after page as the listener scrolls, as a
/// list or a grid. [header] goes above them in the same scroll view.
class BrowsedBooksView extends HookConsumerWidget {
  const BrowsedBooksView({
    super.key,
    required this.query,
    this.header = const [],
    this.empty,
    this.heroTagSuffix = 'browse',
  });

  final ItemQuery query;
  final List<Widget> header;

  /// When nothing matches.
  final Widget? empty;
  final String heroTagSuffix;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pages = ref.watch(browsedItemsProvider(query));
    final notifier = ref.read(browsedItemsProvider(query).notifier);
    final grid = ref.watch(
      appSettingsProvider.select((s) => s.browseLayout == BrowseLayout.grid),
    );
    final padding = MediaQuery.sizeOf(context).width >= 600 ? 24.0 : 16.0;

    final value = pages.value;
    final List<Widget> body = switch (pages) {
      _ when value != null && value.items.isEmpty && !pages.isLoading => [
        SliverFillRemaining(hasScrollBody: false, child: empty),
      ],
      _ when value != null => [
        if (grid)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: padding),
            sliver: SliverGrid.builder(
              gridDelegate: itemGridDelegate(context),
              itemCount: value.items.length,
              itemBuilder: (context, i) => ItemGridTile(
                item: value.items[i],
                heroTagSuffix: heroTagSuffix,
              ),
            ),
          )
        else
          SliverList.builder(
            itemCount: value.items.length,
            itemBuilder: (context, i) => ItemListTile(
              item: value.items[i],
              heroTagSuffix: heroTagSuffix,
            ),
          ),
        SliverToBoxAdapter(
          child: _PageFooter(
            pages: value,
            onRetry: () => notifier.loadMore(retry: true),
          ),
        ),
      ],
      AsyncError(:final error) => [
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadError(error: error, onRetry: notifier.refresh),
        ),
      ],
      _ => [
        SliverList.list(
          children: [for (var i = 0; i < 6; i++) const SkeletonRow()],
        ),
      ],
    };

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 600) notifier.loadMore();
        return false;
      },
      child: RefreshIndicator(
        onRefresh: () async {
          notifier.refresh();
          // A failure shows as the list's error state.
          await ref
              .read(browsedItemsProvider(query).future)
              .then((_) {}, onError: (Object _) {});
        },
        child: CustomScrollView(
          slivers: [
            ...header,
            ...body,
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _PageFooter extends StatelessWidget {
  const _PageFooter({required this.pages, required this.onRetry});

  final BrowsePages pages;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (pages.moreError != null) {
      return InlineStateMessage(
        icon: Icons.cloud_off,
        title: const TextSpan(text: "Couldn't load more"),
        action: TextButton(onPressed: onRetry, child: const Text('Retry')),
      );
    }
    if (pages.hasMore || pages.loadingMore) {
      return const SizedBox(
        height: 56,
        child: Center(
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

/// "42 books" from a page's total, when the backend counts.
String? totalLabel(BrowsePages? pages) {
  final total = pages?.total;
  if (total == null) return null;
  return total == 1 ? '1 book' : '$total books';
}
