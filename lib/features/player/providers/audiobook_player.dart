import 'package:just_audio/just_audio.dart' show ProcessingState;
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/settings/app_settings_provider.dart';

part 'audiobook_player.g.dart';

final _logger = Logger('AudiobookPlayerProvider');

const playerId = 'audiobook_player';

/// The one player of the app. Simple because it doesn't rebuild when the
/// player state changes; it needs no account, so it never rebuilds.
@Riverpod(keepAlive: true)
class SimpleAudiobookPlayer extends _$SimpleAudiobookPlayer {
  @override
  core.AudiobookPlayer build() {
    final player = core.AudiobookPlayer(
      notificationSettings: () =>
          ref.read(appSettingsProvider).notificationSettings,
    );
    ref.onDispose(player.dispose);
    _logger.finer('created simple player');
    return player;
  }
}

/// The player, notifying when its state or loaded item changes.
@Riverpod(keepAlive: true)
class AudiobookPlayer extends _$AudiobookPlayer {
  @override
  core.AudiobookPlayer build() {
    final player = ref.watch(simpleAudiobookPlayerProvider);
    bool? wasPlaying;
    ProcessingState? wasProcessing;
    final states = player.playerStateStream.listen(
      (s) {
        if (s.playing != wasPlaying || s.processingState != wasProcessing) {
          wasPlaying = s.playing;
          wasProcessing = s.processingState;
          _logger.info(
            'Player ${s.playing ? 'playing' : 'not playing'}, '
            '${s.processingState.name}, '
            'item ${player.current?.itemId.value}, '
            'at ${player.positionInBook}',
          );
        }
        ref.notifyListeners();
      },
      onError: (Object e, StackTrace st) {
        _logger.severe('Player error', e, st);
      },
    );
    final loads = player.currentStream.listen((_) {
      ref.notifyListeners();
    });
    ref.onDispose(states.cancel);
    ref.onDispose(loads.cancel);
    _logger.finer('created player');
    return player;
  }

  Future<void> setSpeed(double speed) async {
    await state.setSpeed(speed);
    ref.notifyListeners();
  }
}
