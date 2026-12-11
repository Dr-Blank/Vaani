import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart';
import 'package:vaani/features/browse/view/entity_header.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart'
    show itemProgressProvider;
import 'package:vaani/features/item_viewer/view/actions/play_button.dart'
    show playOrPauseItem;
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' show BrowseLayout;
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani/shared/quips.dart';
import 'package:vaani/shared/widgets/clamped_text.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/item_grid_tile.dart';
import 'package:vaani/shared/widgets/item_list_tile.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/section_header.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Sorts a series offers; "Series order" is the server's own order.
const _seriesSorts = {
  null: 'Series order',
  SortField.title: 'Title',
  SortField.duration: 'Length',
};

/// The one author who leads every book of a series that names one; null
/// when they differ or none is named.
AuthorRef? soleAuthor(List<BookSummary> books) {
  final leads = [for (final b in books) ?b.authors.firstOrNull];
  final names = {for (final a in leads) a.name};
  return names.length == 1 ? leads.first : null;
}

/// How far a series' covers have fanned out: 0 while the page slides in
/// (the stack flies in as a hero, closed), then up to 1 once it is there.
/// At once with animations off.
double useFanOnArrival(BuildContext context) {
  final controller = useAnimationController(
    duration: const Duration(milliseconds: 450),
  );
  final curve = useMemoized(
    () => CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
    [controller],
  );
  final still = MediaQuery.disableAnimationsOf(context);
  final arrival = ModalRoute.of(context)?.animation;
  useEffect(() {
    if (still) {
      controller.value = 1;
      return null;
    }
    if (arrival == null) {
      controller.forward();
      return null;
    }
    void landed(AnimationStatus status) {
      if (status.isCompleted) controller.forward();
    }

    arrival.addStatusListener(landed);
    // Asked after the first frame: on the page's first build the slide-in
    // has not started and its animation still reads as complete.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted && arrival.isCompleted) controller.forward();
    });
    return () => arrival.removeStatusListener(landed);
  }, [arrival, still]);
  return useAnimation(curve);
}

/// The sequence of [book] in the series [id], e.g. "1" or "2.5".
String? sequenceIn(BookSummary book, SeriesId id) =>
    book.series.where((s) => s.id == id).firstOrNull?.sequence;

/// A series: covers, stats, a start/continue button, then its books in
/// order. Series are small, so the whole list loads at once and sorts here.
class SeriesPage extends HookConsumerWidget {
  const SeriesPage({
    super.key,
    required this.id,
    this.series,
    this.name,
    this.books,
  });

  final SeriesId id;
  final Series? series;
  final String? name;

  /// The books as the opening page knew them, shown until the series loads.
  final List<BookSummary>? books;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(seriesDetailsProvider(id));
    final known = detail.value?.series ?? series;
    final displayName = known?.name ?? name ?? '';
    final books = detail.value?.books ?? this.books ?? const <BookSummary>[];
    final fan = useFanOnArrival(context);
    final sort = useState<ItemSort?>(null);
    final noBooks = useQuip(Quips.noBooksHere);
    final grid = ref.watch(
      appSettingsProvider.select((s) => s.browseLayout == BrowseLayout.grid),
    );

    final progress = {
      for (final book in books)
        book.id:
            ref.watch(itemProgressProvider(book.id)).value ?? book.progress,
    };
    final sorted = _sorted(books, sort.value);
    final finished = progress.values.where((p) => p?.isFinished ?? false);
    final total = books.fold(
      Duration.zero,
      (sum, b) => sum + (b.duration ?? Duration.zero),
    );
    final author = soleAuthor(books);
    final next = books
        .where((b) => !(progress[b.id]?.isFinished ?? false))
        .firstOrNull;

    final stats = [
      ?bookCount(books.isEmpty ? known?.numBooks ?? 0 : books.length),
      if (total > Duration.zero) total.smartBinaryFormat,
      if (finished.isNotEmpty) '${finished.length} finished',
    ].join(' · ');

    final action = books.isEmpty
        ? null
        : switch (next) {
            null => (label: 'Listen again', book: books.first),
            _
                when finished.isEmpty &&
                    (progress[next.id]?.fraction ?? 0) == 0 &&
                    next == books.first =>
              (label: 'Start series', book: next),
            _ => (
              label: switch (sequenceIn(next, id)) {
                final s? => 'Continue · Book $s',
                null => 'Continue',
              },
              book: next,
            ),
          };

    final header = <Widget>[
      EntityAppBar(
        name: displayName,
        actions: [
          IconButton(
            tooltip: 'Sort',
            icon: const Icon(Icons.sort),
            onPressed: () async {
              final chosen = await showModalBottomSheet<(SortField?,)>(
                context: context,
                useRootNavigator: true,
                showDragHandle: true,
                builder: (context) => SafeArea(
                  child: RadioGroup<SortField?>(
                    groupValue: sort.value?.field,
                    onChanged: (v) => Navigator.of(context).pop((v,)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final MapEntry(:key, :value)
                            in _seriesSorts.entries)
                          RadioListTile<SortField?>(
                            value: key,
                            title: Text(value),
                          ),
                      ],
                    ),
                  ),
                ),
              );
              if (chosen == null) return;
              sort.value = chosen.$1 == null
                  ? null
                  : ItemSort(field: chosen.$1!);
            },
          ),
          const LayoutToggleButton(),
        ],
      ),
      SliverToBoxAdapter(
        child: EntityHeader(
          media: Hero(
            tag: HeroTagPrefixes.seriesCovers + id.value,
            child: SeriesCoverStack(
              books: [for (final b in books) b.id],
              size: 184,
              fan: fan,
            ),
          ),
          name: displayName,
          stats: stats.isEmpty ? null : stats,
          below: [
            if (author != null) ...[
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () =>
                      context.openAuthor(id: author.id, name: author.name),
                  child: Text(author.name),
                ),
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 12),
              Center(
                child: FilledButton.icon(
                  onPressed: () => playOrPauseItem(
                    ProviderScope.containerOf(context, listen: false),
                    action.book.id,
                    startAt: progress[action.book.id]?.isFinished ?? false
                        ? Duration.zero
                        : progress[action.book.id]?.position,
                  ),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(action.label),
                ),
              ),
            ],
            if (known?.description?.trim() case final d? when d.isNotEmpty) ...[
              const SizedBox(height: 16),
              ClampedText(d),
            ],
          ],
        ),
      ),
      SliverToBoxAdapter(
        child: SectionHeader(
          title: 'Books',
          count: books.isEmpty ? null : '${books.length}',
        ),
      ),
    ];

    final List<Widget> body = switch (detail) {
      _ when books.isNotEmpty && grid => [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid.builder(
            gridDelegate: itemGridDelegate(context),
            itemCount: sorted.length,
            itemBuilder: (context, i) => ItemGridTile(
              item: sorted[i],
              heroTagSuffix: 'series',
              badge: switch (sequenceIn(sorted[i], id)) {
                final s? => '#$s',
                null => null,
              },
            ),
          ),
        ),
      ],
      _ when books.isNotEmpty => [
        SliverList.builder(
          itemCount: sorted.length,
          itemBuilder: (context, i) => ItemListTile(
            item: sorted[i],
            heroTagSuffix: 'series',
            leading: _Sequence(sequenceIn(sorted[i], id)),
          ),
        ),
      ],
      AsyncError(:final error) => [
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadError(
            error: error,
            onRetry: ref.read(seriesDetailsProvider(id).notifier).refresh,
          ),
        ),
      ],
      AsyncData() => [
        SliverFillRemaining(
          hasScrollBody: false,
          child: StateMessage(
            icon: Icons.collections_bookmark_outlined,
            title: const TextSpan(text: 'No books in this series'),
            body: noBooks,
          ),
        ),
      ],
      _ => [
        SliverList.list(
          children: [for (var i = 0; i < 6; i++) const SkeletonRow()],
        ),
      ],
    };

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(seriesDetailsProvider(id).notifier).refresh();
          // A failure shows as the page's error state.
          await ref
              .read(seriesDetailsProvider(id).future)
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

  List<BookSummary> _sorted(List<BookSummary> books, ItemSort? sort) {
    if (sort == null) return books;
    int compare(BookSummary a, BookSummary b) => switch (sort.field) {
      SortField.title => (a.sortTitle ?? a.title).toLowerCase().compareTo(
        (b.sortTitle ?? b.title).toLowerCase(),
      ),
      SortField.duration => (a.duration ?? Duration.zero).compareTo(
        b.duration ?? Duration.zero,
      ),
      // Not offered: summaries carry no year to sort by.
      _ => books.indexOf(a).compareTo(books.indexOf(b)),
    };
    final list = [...books]..sort(compare);
    return sort.descending ? list.reversed.toList() : list;
  }
}

class _Sequence extends StatelessWidget {
  const _Sequence(this.sequence);

  final String? sequence;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 40,
      child: Text(
        sequence == null ? '' : '#$sequence',
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
