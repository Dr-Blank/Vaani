import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/features/player/core/audiobook_player.dart';
import 'package:vaani/features/sleep_timer/core/sleep_timer.dart';

class _FakePlayer extends Fake implements AudiobookPlayer {
  final events = StreamController<PlaybackEvent>.broadcast();
  final states = StreamController<PlayerState>.broadcast();

  @override
  Stream<PlaybackEvent> get playbackEventStream => events.stream;

  @override
  Stream<PlayerState> get playerStateStream => states.stream;
}

void main() {
  test('a source that fails to load is no uncaught error', () async {
    final uncaught = <Object>[];
    await runZonedGuarded(() async {
      final player = _FakePlayer();
      final timer = SleepTimer(
        duration: const Duration(minutes: 15),
        player: player,
      );
      player.events.addError(
        PlatformException(code: '0', message: 'Source error'),
      );
      await Future<void>.delayed(Duration.zero);
      timer.dispose();
    }, (error, _) => uncaught.add(error));

    expect(uncaught, isEmpty);
  });
}
