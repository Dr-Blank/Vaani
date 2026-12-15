import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart' show activeLibraryProvider;
import 'package:vaani/features/library_browser/providers/libraries_provider.dart'
    show librariesProvider;
import 'package:vaani_domain/vaani_domain.dart' show Library;
import 'package:vaani/shared/icons/abs_icons.dart';
import 'package:vaani/shared/widgets/load_error.dart' show describeLoadError;

import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:vaani/main.dart' show appLogger;

class LibrarySwitchChip extends HookConsumerWidget {
  const LibrarySwitchChip({super.key, required this.libraries});
  final List<Library> libraries;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeLibraryId = ref.watch(activeLibraryProvider);
    // The saved library may belong to another server after switching accounts.
    final activeLibrary =
        libraries.firstWhereOrNull((lib) => lib.id == activeLibraryId) ??
        libraries.firstOrNull;

    return ActionChip(
      avatar: Icon(
        AbsIcons.getIconByName(activeLibrary?.icon) ?? Icons.library_books,
      ),
      label: const Text('Change Library'),
      // Enable only if libraries are loaded and not empty
      onPressed: libraries.isNotEmpty
          ? () => showLibrarySwitcher(context, ref)
          : null, // Disable if no libraries
    );
  }
}

/// Stands in for [LibrarySwitchChip] when the libraries failed to load.
class LibrariesErrorChip extends StatelessWidget {
  const LibrariesErrorChip({super.key, required this.error});
  final Object error;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(
        Icons.error_outline,
        color: Theme.of(context).colorScheme.error,
      ),
      label: const Text('Error Loading Libs'),
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to load libraries: ${describeLoadError(error).title}',
            ),
          ),
        );
      },
    );
  }
}

/// Shows the library switcher: a dialog on desktop (and wide web windows), a
/// bottom sheet elsewhere.
void showLibrarySwitcher(BuildContext context, WidgetRef ref) {
  final size = MediaQuery.sizeOf(context);
  final useDialog = kIsWeb
      ? size.width > 600
      : Platform.isLinux || Platform.isMacOS || Platform.isWindows;

  if (useDialog) {
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 360,
            maxHeight: size.height * 0.6,
          ),
          child: const Padding(
            padding: EdgeInsets.only(top: 24),
            child: LibrarySwitcher(),
          ),
        ),
      ),
    );
  } else {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: BoxConstraints(maxHeight: size.height * 0.6),
      builder: (_) => const SafeArea(child: LibrarySwitcher()),
    );
  }
}

/// Title, library list, and Refresh / Cancel: the body of the dialog and
/// the bottom sheet alike.
class LibrarySwitcher extends ConsumerWidget {
  const LibrarySwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Text(
            'Select Library',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        Flexible(child: _LibrarySelectionContent()),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: OverflowBar(
            alignment: MainAxisAlignment.end,
            spacing: 8,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
                onPressed: () => ref.read(librariesProvider.notifier).refresh(),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LibrarySelectionContent extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final librariesAsyncValue = ref.watch(librariesProvider);
    final currentLibraryId = ref.watch(activeLibraryProvider);
    final errorColor = Theme.of(context).colorScheme.error;
    return librariesAsyncValue.when(
      // --- Loading State ---
      loading: () => const Center(child: CircularProgressIndicator()),

      // --- Error State ---
      error: (error, stackTrace) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, color: errorColor),
              const SizedBox(height: 10),
              Text(
                'Error loading libraries: ${describeLoadError(error).title}',
                textAlign: TextAlign.center,
                style: TextStyle(color: errorColor),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                onPressed: () {
                  ref.read(librariesProvider.notifier).refresh();
                },
              ),
            ],
          ),
        ),
      ),

      // --- Data State ---
      data: (libraries) {
        // Handle case where data loaded successfully but is empty
        if (libraries.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No libraries available.'),
            ),
          );
        }

        // Build the list if libraries are available
        return Scrollbar(
          // Add scrollbar for potentially long lists
          child: ListView.builder(
            shrinkWrap: true, // Important for Dialog/BottomSheet sizing
            itemCount: libraries.length,
            itemBuilder: (context, index) {
              final library = libraries[index];
              final bool isSelected = library.id == currentLibraryId;

              return ListTile(
                title: Text(library.name),
                leading: Icon(AbsIcons.getIconByName(library.icon)),
                selected: isSelected,
                trailing: isSelected ? const Icon(Icons.check) : null,
                onTap: () {
                  appLogger.info(
                    'Selected library: ${library.name} (ID: ${library.id.value})',
                  );
                  ref.read(activeLibraryProvider.notifier).choose(library.id);
                  // Close the dialog/bottom sheet
                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }
}
