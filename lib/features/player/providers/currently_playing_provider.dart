import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/features/player/core/now_playing.dart';
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'currently_playing_provider.g.dart';

/// The item loaded in the player, if any.
@riverpod
NowPlaying? nowPlaying(Ref ref) =>
    ref.watch(audiobookPlayerProvider.select((player) => player.current));

/// The chapter being played; changes only when the chapter does.
@riverpod
Chapter? currentPlayingChapter(Ref ref) {
  final player = ref.watch(simpleAudiobookPlayerProvider);
  ref.watch(nowPlayingProvider);
  final chapter = player.currentChapter;
  final subscription = player.slowPositionStream.listen((_) {
    if (player.currentChapter != chapter) ref.invalidateSelf();
  });
  ref.onDispose(subscription.cancel);
  return chapter;
}
