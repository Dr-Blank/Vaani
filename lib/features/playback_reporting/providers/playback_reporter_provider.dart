import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/playback_reporting/core/playback_reporter.dart'
    as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/settings/app_settings_provider.dart';

part 'playback_reporter_provider.g.dart';

/// Reports the player to the active account's sessions. Rebuilt only when
/// the account changes; the player is then emptied, as its session belongs
/// to the account left.
@Riverpod(keepAlive: true)
class PlaybackReporter extends _$PlaybackReporter {
  @override
  Future<core.PlaybackReporter> build() async {
    final player = ref.watch(simpleAudiobookPlayerProvider);
    final playback = await ref.watch(playbackRepositoryProvider.future);
    final progress = await ref.watch(progressRepositoryProvider.future);
    final downloads = await ref.watch(downloadRepositoryProvider.future);
    // Kept here, not read through ref: the last unload runs after this is
    // disposed, when ref can't be used.
    var settings = ref.read(appSettingsProvider);
    ref.listen(appSettingsProvider, (_, next) => settings = next);
    final reporter = core.PlaybackReporter(
      player,
      playback,
      progress,
      settings: () {
        final s = settings.playerSettings;
        return (
          interval: s.playbackReportInterval,
          minimumListened: const Duration(seconds: 1),
          minimumPosition: s.minimumPositionForReporting,
          markFinishedWhenLeft: s.markCompleteWhenTimeLeft,
        );
      },
      onFinishedUnloaded: (finished) async {
        if (!settings.downloadSettings.removeWhenFinished) return;
        await downloads.remove(finished.itemId, episode: finished.episodeId);
      },
    );
    ref.onDispose(() {
      // Closes the session while the reporter still listens.
      unawaited(player.open(null).whenComplete(reporter.dispose));
    });
    return reporter;
  }
}
