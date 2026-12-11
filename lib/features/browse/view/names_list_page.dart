import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/text/query_text.dart';
import 'package:vaani/shared/widgets/entity_list_tile.dart';
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani/shared/widgets/state_message.dart';

/// All genres or all tags of the active library, with a filter field. From
/// the cached filter data, so it works offline.
class NamesListPage extends HookConsumerWidget {
  const NamesListPage({super.key, required this.kind});

  final FilterKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final values = ref.watch(activeFilterValuesProvider);
    final filter = useState('');
    final all = switch (kind) {
      FilterKind.genre => values.value?.genres,
      FilterKind.tag => values.value?.tags,
      FilterKind.narrator => values.value?.narrators,
    };
    final names = [
      for (final name in [
        ...?all,
      ]..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase())))
        if (name.toLowerCase().contains(filter.value.trim().toLowerCase()))
          name,
    ];

    final Widget body = switch (values) {
      _ when all != null && names.isEmpty => SliverFillRemaining(
        hasScrollBody: false,
        child: StateMessage(
          icon: kind.icon,
          title: filter.value.trim().isEmpty
              ? TextSpan(text: 'No ${kind.plural.toLowerCase()} yet')
              : queryEcho(
                  context,
                  before: 'No ${kind.plural.toLowerCase()} match ',
                  query: filter.value,
                ),
        ),
      ),
      _ when all != null => SliverList.builder(
        itemCount: names.length,
        itemBuilder: (context, i) => EntityListTile(
          leading: IconDisc(icon: kind.iconFor(names[i])),
          leadingHero: kind.iconHero(names[i]),
          name: names[i],
          query: filter.value.trim().isEmpty ? null : filter.value,
          chevron: true,
          onTap: () => switch (kind) {
            FilterKind.genre => context.openGenre(names[i]),
            FilterKind.tag => context.openTag(names[i]),
            FilterKind.narrator => context.openNarrator(names[i]),
          },
        ),
      ),
      AsyncData(value: null) => const SliverFillRemaining(
        hasScrollBody: false,
        child: StateMessage(
          icon: Icons.library_books_outlined,
          title: TextSpan(text: 'No library chosen'),
          body: 'Pick a library in Library to browse it.',
        ),
      ),
      AsyncError(:final error) => SliverFillRemaining(
        hasScrollBody: false,
        child: LoadError(
          error: error,
          onRetry: ref.read(activeFilterValuesProvider.notifier).refresh,
        ),
      ),
      _ => SliverList.list(
        children: [
          for (var i = 0; i < 8; i++)
            const SkeletonRow(media: 40, circle: true),
        ],
      ),
    };

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(title: Text(kind.plural)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: SearchBar(
                elevation: const WidgetStatePropertyAll(0),
                backgroundColor: WidgetStatePropertyAll(
                  Theme.of(context).colorScheme.surfaceContainerHigh,
                ),
                leading: const Icon(Icons.filter_list),
                hintText: 'Filter ${kind.plural.toLowerCase()}',
                onChanged: (text) => filter.value = text,
              ),
            ),
          ),
          body,
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
