import 'package:audio_service/audio_service.dart' show MediaItem;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/features/player/core/init.dart';
import 'package:vaani/settings/models/app_settings.dart';

// Exercises the native audio stack (just_audio_background -> media_kit ->
// libmpv) on a real device build, where Flutter, media_kit or system library
// upgrades break playback in ways unit tests cannot see.
//
// fvm flutter test integration_test -d linux
//
// The stream case needs a playable URL, e.g. an Audiobookshelf track with its
// `?token=`; it is skipped otherwise:
// --dart-define=PLAYBACK_TEST_URL=https://...
const _streamUrl = String.fromEnvironment('PLAYBACK_TEST_URL');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() => configurePlayer(const NotificationSettings()));

  testWidgets('plays a bundled asset to completion', (tester) async {
    final player = AudioPlayer();
    addTearDown(player.dispose);

    final duration = await player.setAudioSource(
      AudioSource.asset('assets/sounds/beep.mp3', tag: _mediaItem('beep')),
    );
    expect(duration, greaterThan(Duration.zero));

    final completed = player.processingStateStream.firstWhere(
      (state) => state == ProcessingState.completed,
    );
    player.play();
    await tester.runAsync(() => completed.timeout(const Duration(seconds: 15)));
  });

  testWidgets(
    'streams a remote url and advances position',
    skip: _streamUrl.isEmpty,
    (tester) async {
      final player = AudioPlayer();
      addTearDown(player.dispose);

      await tester.runAsync(
        () => player.setAudioSource(
          AudioSource.uri(Uri.parse(_streamUrl), tag: _mediaItem('stream')),
        ),
      );

      final advanced = player.positionStream.firstWhere(
        (position) => position > const Duration(seconds: 2),
      );
      player.play();
      await tester.runAsync(
        () => advanced.timeout(const Duration(seconds: 30)),
      );
    },
  );
}

MediaItem _mediaItem(String name) =>
    MediaItem(id: 'integration-test-$name', title: name);
