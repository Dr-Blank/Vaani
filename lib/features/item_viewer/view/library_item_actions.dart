import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/item_viewer/view/actions/download_button.dart';
import 'package:vaani/features/item_viewer/view/actions/play_button.dart';
import 'package:vaani/features/item_viewer/view/item_cover_image.dart';
import 'package:vaani/main.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/shared/utils.dart';
import 'package:vaani/shared/widgets/item_actions_menu.dart';
import 'package:vaani/shared/widgets/not_implemented.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// Play, then add to playlist, share, download and more. Until the item
/// arrives the row has the same size with everything disabled, so nothing
/// below it moves.
class LibraryItemActions extends HookConsumerWidget {
  const LibraryItemActions({super.key, required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(
      itemDetailsProvider(id).select((d) => d.value?.summary),
    );
    final playButton = ItemPlayButton(id: id);
    if (summary == null) {
      return _ActionsLayout(
        playButton: playButton,
        actions: const [
          IconButton(onPressed: null, icon: Icon(Icons.playlist_add_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.share_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.download_rounded)),
          IconButton(onPressed: null, icon: Icon(Icons.more_vert_rounded)),
        ],
      );
    }
    final serverUrl = ref.watch(
      activeAccountProvider.select((a) => a.value?.serverUrl),
    );

    return _ActionsLayout(
      playButton: playButton,
      actions: [
        IconButton(
          tooltip: 'Add to playlist',
          onPressed: () => showNotImplementedToast(context),
          icon: const Icon(Icons.playlist_add_rounded),
        ),
        IconButton(
          tooltip: 'Share item',
          onPressed: () {
            appLogger.fine('Sharing');
            if (serverUrl == null) return;
            handleLaunchUrl(_shareUrl(serverUrl, id));
          },
          icon: const Icon(Icons.share_rounded),
        ),
        ItemDownloadButton(id: id),
        IconButton(
          tooltip: 'More options',
          onPressed: () => showItemActions(context, summary),
          icon: const Icon(Icons.more_vert_rounded),
        ),
      ],
    );
  }
}

/// The item's page on the server.
Uri _shareUrl(Uri serverUrl, ItemId id) {
  final route = Routes.libraryItem;
  final path = route.pathParamName != null
      ? route.fullPath.replaceAll(':${route.pathParamName!}', id.value)
      : route.fullPath;
  return Uri.parse(serverUrl.toString() + path);
}

/// The play button sized like the cover, then the other actions on the right.
class _ActionsLayout extends StatelessWidget {
  const _ActionsLayout({required this.playButton, required this.actions});

  final Widget playButton;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          // exactly as wide as the cover above it
          SizedBox(width: itemCoverWidth(context), child: playButton),
          const SizedBox(width: 8),
          Expanded(
            // on the narrowest phones the icons shrink a little instead of
            // overflowing
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Row(mainAxisSize: MainAxisSize.min, children: actions),
            ),
          ),
        ],
      ),
    );
  }
}
