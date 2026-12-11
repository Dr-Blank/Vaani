import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/constants/sizes.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';

class AudiobookPlayerSeekChapterButton extends HookConsumerWidget {
  const AudiobookPlayerSeekChapterButton({super.key, required this.isForward});

  /// if true, the button seeks forward, else it seeks backwards
  final bool isForward;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audiobookPlayerProvider);

    // add a small offset so the display does not show the previous chapter for a split second
    const offset = Duration(milliseconds: 10);

    /// time into the current chapter to determine if we should go to the previous chapter or the start of the current chapter
    const doNotSeekBackIfLessThan = Duration(seconds: 5);

    return IconButton(
      tooltip: isForward ? 'Next chapter' : 'Previous chapter',
      icon: Icon(
        isForward ? Icons.skip_next : Icons.skip_previous,
        size: AppElementSizes.iconSizeSmall,
      ),
      onPressed: () {
        final playing = player.current;
        if (playing == null) return;
        final chapters = playing.chapters;
        final current = player.currentChapter;
        // if chapter does not exist, go to the start or end of the book
        if (current == null) {
          player.seek(isForward ? playing.duration : Duration.zero);
          return;
        }
        final index = chapters.indexOf(current);
        if (isForward) {
          player.seek(
            index < chapters.length - 1
                ? chapters[index + 1].start + offset
                : current.end,
          );
          return;
        }
        // less than 5 seconds into the chapter: go to the previous one
        final intoChapter = player.positionInBook - current.start;
        final target = intoChapter < doNotSeekBackIfLessThan && index > 0
            ? chapters[index - 1]
            : current;
        player.seek(target.start + offset);
      },
    );
  }
}
