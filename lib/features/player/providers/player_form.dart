import 'package:logging/logging.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';

part 'player_form.g.dart';

final _logger = Logger('PlayerForm');

/// The height of the player when it is minimized
const double playerMinHeight = 70;

/// The current height of the player, written by the miniplayer as it moves.
@Riverpod(keepAlive: true)
class PlayerHeight extends _$PlayerHeight {
  @override
  double build() => playerMinHeight;

  void setHeight(double height) => state = height;
}

final audioBookMiniplayerController = MiniplayerController();

@Riverpod(keepAlive: true)
bool isPlayerActive(Ref ref) {
  try {
    final player = ref.watch(audiobookPlayerProvider);
    if (player.current != null) {
      return true;
    } else {
      final playerHeight = ref.watch(playerHeightProvider);
      return playerHeight < playerMinHeight;
    }
  } catch (e, st) {
    _logger.warning('Could not tell whether the player is active', e, st);
    return false;
  }
}
