import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/library_item_provider.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart'
    show simpleDownloadManagerProvider;
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/main.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/shared/extensions/model_conversions.dart';
import 'package:vaani_domain/vaani_domain.dart' show BookDetail, ItemId;

/// Text of the play button.
String playButtonLabel({
  required bool isCurrentBookSetInPlayer,
  required bool isPlayingThisBook,
  required bool isBookCompleted,
  required bool hasProgress,
}) {
  if (isCurrentBookSetInPlayer) {
    return isPlayingThisBook ? 'Pause' : 'Resume';
  }
  // short enough to fit one line in a cover-wide button at normal size
  if (isBookCompleted) return 'Listen again';
  if (hasProgress) return 'Continue';
  return 'Play';
}

/// The page's main action, in the primary container colour so it stands out
/// on dark and light themes and follows the cover colours when those are on.
/// Disabled, it keeps the same colours, so enabling it changes nothing else.
ButtonStyle _playButtonStyle(BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return FilledButton.styleFrom(
    backgroundColor: scheme.primaryContainer,
    foregroundColor: scheme.onPrimaryContainer,
    disabledBackgroundColor: scheme.primaryContainer,
    disabledForegroundColor: scheme.onPrimaryContainer,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  );
}

/// Plays, resumes or pauses the item. Disabled until the item has loaded;
/// label and icon come from the player and the saved progress, which are
/// usually known before that, so enabling it does not change them.
class ItemPlayButton extends HookConsumerWidget {
  const ItemPlayButton({super.key, required this.id});

  final ItemId id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(itemDetailsProvider(id)).value;
    final itemProgress = detail is BookDetail ? detail.book.progress : null;
    final progress = ref.watch(itemProgressProvider(id)).value ?? itemProgress;
    final player = ref.watch(audiobookPlayerProvider);
    final isCurrentBookSetInPlayer = player.book?.libraryItemId == id.value;
    final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;
    final isBookCompleted = progress?.isFinished ?? false;

    return FilledButton.icon(
      // the player plays books only
      onPressed: detail is BookDetail
          ? () => playOrPauseItem(
              ProviderScope.containerOf(context, listen: false),
              id,
              startAt: progress?.position,
            )
          : null,
      icon: Hero(
        tag: HeroTagPrefixes.libraryItemPlayButton + id.value,
        child: DynamicItemPlayIcon(
          isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
          isPlayingThisBook: isPlayingThisBook,
          isBookCompleted: isBookCompleted,
        ),
      ),
      // labels fit at normal size; this only shrinks them on the narrowest
      // screens or with large system text, instead of wrapping
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          playButtonLabel(
            isCurrentBookSetInPlayer: isCurrentBookSetInPlayer,
            isPlayingThisBook: isPlayingThisBook,
            isBookCompleted: isBookCompleted,
            hasProgress: progress != null,
          ),
          maxLines: 1,
        ),
      ),
      style: _playButtonStyle(context),
    );
  }
}

class DynamicItemPlayIcon extends StatelessWidget {
  const DynamicItemPlayIcon({
    super.key,
    required this.isCurrentBookSetInPlayer,
    required this.isPlayingThisBook,
    required this.isBookCompleted,
  });

  final bool isCurrentBookSetInPlayer;
  final bool isPlayingThisBook;
  final bool isBookCompleted;

  @override
  Widget build(BuildContext context) {
    return Icon(
      isCurrentBookSetInPlayer
          ? isPlayingThisBook
                ? Icons.pause_rounded
                : Icons.play_arrow_rounded
          : isBookCompleted
          ? Icons.replay_rounded
          : Icons.play_arrow_rounded,
    );
  }
}

/// Pauses the item if it is playing; otherwise loads it into the player if
/// needed, from [startAt], and plays it with the user's volume and speed.
///
/// Takes the container, not a widget's ref: the button that started it may
/// be gone before the item has loaded.
Future<void> playOrPauseItem(
  ProviderContainer container,
  ItemId id, {
  Duration? startAt,
}) async {
  appLogger.info('Pressed play/resume button');
  final player = container.read(audiobookPlayerProvider);
  final bookPlayerSettings = container
      .read(bookSettingsProvider(id.value))
      .playerSettings;
  final appPlayerSettings = container.read(appSettingsProvider).playerSettings;
  final isCurrentBookSetInPlayer = player.book?.libraryItemId == id.value;

  Future<void>? setSourceFuture;
  if (!isCurrentBookSetInPlayer) {
    appLogger.info('Setting the book ${id.value}, from $startAt');
    // The player still takes the server's own item type. A provider nobody
    // listens to is paused, so its future would never complete.
    final loading = container.listen(
      libraryItemProvider(id.value).future,
      (_, _) {},
    );
    final shelfsdk.LibraryItemExpanded item;
    try {
      item = await loading.read();
    } finally {
      loading.close();
    }
    final downloadedUris = await container
        .read(simpleDownloadManagerProvider)
        .getDownloadedFilesUri(item);
    setSourceFuture = player.setSourceAudiobook(
      item.media.asBookExpanded,
      initialPosition: startAt,
      downloadedUris: downloadedUris,
    );
  } else if (player.playing) {
    appLogger.info('Pausing the book');
    await player.pause();
    return;
  }

  // set the volume as this is the first time playing and dismissing causes
  // the volume to go to 0
  final configurePlayerForEveryBook =
      appPlayerSettings.configurePlayerForEveryBook;
  await Future.wait([
    setSourceFuture ?? Future.value(),
    player.setVolume(
      configurePlayerForEveryBook
          ? bookPlayerSettings.preferredDefaultVolume ??
                appPlayerSettings.preferredDefaultVolume
          : appPlayerSettings.preferredDefaultVolume,
    ),
    player.setSpeed(
      configurePlayerForEveryBook
          ? bookPlayerSettings.preferredDefaultSpeed ??
                appPlayerSettings.preferredDefaultSpeed
          : appPlayerSettings.preferredDefaultSpeed,
    ),
  ]);

  await player.play();
}
