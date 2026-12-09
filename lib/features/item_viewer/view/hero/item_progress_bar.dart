import 'package:flutter_animate/flutter_animate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/shared/extensions/duration_format.dart';
import 'package:vaani_domain/vaani_domain.dart' show ItemId, Progress;

/// What the progress bar shows: the player's position when it holds this
/// item, else the saved progress; null when there is neither.
({double fraction, Duration remaining})? shownProgress({
  required Progress? progress,
  required Duration? duration,
  required Duration? playerPosition,
}) {
  final total = duration ?? progress?.duration;
  if (playerPosition != null && total != null) {
    return (
      fraction: total > Duration.zero
          ? playerPosition.inMicroseconds / total.inMicroseconds
          : 0,
      remaining: _notNegative(total - playerPosition),
    );
  }
  if (progress == null) return null;
  return (
    fraction: progress.fraction,
    remaining: _notNegative((total ?? progress.duration) - progress.position),
  );
}

/// A position past the stated length (metadata and files can disagree)
/// leaves nothing, not negative time.
Duration _notNegative(Duration d) => d.isNegative ? Duration.zero : d;

/// The listener's progress on the item under its cover.
class ItemProgressBar extends HookConsumerWidget {
  const ItemProgressBar({
    super.key,
    required this.id,
    required this.duration,
    this.fallback,
  });

  final ItemId id;

  /// The item's length, when known.
  final Duration? duration;

  /// Progress that came with the item, used until this device has its own.
  final Progress? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audiobookPlayerProvider);
    final progress = ref.watch(itemProgressProvider(id)).value ?? fallback;
    final shown = shownProgress(
      progress: progress,
      duration: duration,
      playerPosition: player.book?.libraryItemId == id.value
          ? player.positionInBook
          : null,
    );
    if (shown == null) return const SizedBox.shrink();
    return _ProgressBar(
      progress: shown.fraction,
      remainingTime: shown.remaining,
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress, required this.remainingTime});

  final double progress;
  final Duration remainingTime;

  @override
  Widget build(BuildContext context) {
    final progressInPercent = progress * 100;

    return Tooltip(
      message: 'Progress: ${progressInPercent.toStringAsFixed(2)}%',
      waitDuration: 200.ms,
      child: Column(
        children: [
          LinearProgressIndicator(
            value: progress.clamp(0.03, 1),
            borderRadius: BorderRadius.circular(8),
            semanticsLabel: 'Book progress',
            semanticsValue: '${progressInPercent.toStringAsFixed(2)}%',
          ),
          const SizedBox.square(dimension: 4.0),
          Text(
            '${remainingTime.smartBinaryFormat} left',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface
                  .withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}
