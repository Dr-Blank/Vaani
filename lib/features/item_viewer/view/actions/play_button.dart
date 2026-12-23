import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/playback_client.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/constants/hero_tag_conventions.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/features/player/core/now_playing.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/main.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show BookDetail, ItemDetail, ItemId;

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
    final isCurrentBookSetInPlayer = player.current?.itemId == id;
    final isPlayingThisBook = player.playing && isCurrentBookSetInPlayer;
    final isBookCompleted = progress?.isFinished ?? false;

    return FilledButton.icon(
      // the player plays books only
      onPressed: detail is BookDetail
          ? () => playOrPauseFrom(context, id, startAt: progress?.position)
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
/// False when the item could not be opened.
Future<bool> playOrPauseItem(
  ProviderContainer container,
  ItemId id, {
  Duration? startAt,
}) async {
  appLogger.info('Pressed play/resume button');
  final player = container.read(audiobookPlayerProvider);
  final bookPlayerSettings = (await container.read(
    bookSettingsProvider(id.value).future,
  )).playerSettings;
  final appPlayerSettings = container.read(appSettingsProvider).playerSettings;
  final isCurrentBookSetInPlayer = player.current?.itemId == id;

  if (!isCurrentBookSetInPlayer) {
    appLogger.info('Opening ${id.value}, from $startAt');
    try {
      await _openInPlayer(container, id, startAt: startAt);
    } on Exception catch (e, st) {
      appLogger.warning('Could not start playing ${id.value}', e, st);
      return false;
    }
  } else if (player.playing) {
    appLogger.info('Pausing the book');
    await player.pause();
    return true;
  }

  // set the volume as this is the first time playing and dismissing causes
  // the volume to go to 0
  final configurePlayerForEveryBook =
      appPlayerSettings.configurePlayerForEveryBook;
  await Future.wait([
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
  return true;
}

/// [playOrPauseItem] for a widget: tells the user when the item can't
/// play. Reads what it needs from [context] first, so the widget may be
/// gone by then.
Future<void> playOrPauseFrom(
  BuildContext context,
  ItemId id, {
  Duration? startAt,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (!await playOrPauseItem(container, id, startAt: startAt)) {
    messenger?.showSnackBar(
      const SnackBar(content: Text('Could not play this book')),
    );
  }
}

/// Starts a session for [id] and opens it in the player, from [startAt] or
/// where the session says to resume.
Future<void> _openInPlayer(
  ProviderContainer container,
  ItemId id, {
  Duration? startAt,
}) async {
  // A provider nobody listens to is paused, so its future would never
  // complete.
  final loading = container.listen(itemDetailsProvider(id).future, (_, _) {});
  final ItemDetail item;
  try {
    item = await loading.read();
  } finally {
    loading.close();
  }
  final playback = await container.read(playbackRepositoryProvider.future);
  final client = await container.read(playbackClientProvider.future);
  final covers = await container.read(coverRepositoryProvider.future);
  final (session, artUri) = await (
    playback.start(item, client: client),
    covers.fileUri(id),
  ).wait;
  try {
    await container
        .read(audiobookPlayerProvider)
        .open(
          NowPlaying(item: item, session: session),
          initialPosition: startAt,
          artUri: artUri,
        );
  } on Exception catch (e, st) {
    // Nothing played, so nothing was reported: no trace is left of it.
    appLogger.warning('Could not open ${id.value}; discarding session', e, st);
    await playback.discard(session.id);
    rethrow;
  }
}
