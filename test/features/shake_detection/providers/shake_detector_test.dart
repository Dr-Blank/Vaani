import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/features/shake_detection/providers/shake_detector.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

final _playing = core.NowPlaying(
  item: const BookDetail(
    book: BookSummary(
      id: ItemId('b'),
      libraryId: LibraryId('l'),
      title: 'Dune',
      duration: Duration(hours: 2),
    ),
  ),
  session: const PlaybackSession(
    id: SessionId('s1'),
    itemId: ItemId('b'),
    tracks: [],
    startPosition: Duration.zero,
    playMethod: PlayMethod.directPlay,
  ),
);

/// Ten minutes into the second file of a book, one minute into that file.
class _Player implements core.AudiobookPlayer {
  final seeks = <Duration?>[];

  @override
  core.NowPlaying? current = _playing;
  @override
  bool get playing => true;
  @override
  Duration get position => const Duration(minutes: 1);
  @override
  Duration get positionInBook => const Duration(minutes: 10);
  @override
  Stream<PlayerState> get playerStateStream => const Stream.empty();

  @override
  Future<void> seek(Duration? positionInBook, {int? index}) async =>
      seeks.add(positionInBook);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PlayerNotifier extends SimpleAudiobookPlayer {
  _PlayerNotifier(this._player);
  final _Player _player;
  @override
  core.AudiobookPlayer build() => _player;
}

/// Shake detection off, so no sensor is opened; the action is called directly.
class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings(
    shakeDetectionSettings: model.ShakeDetectionSettings(isEnabled: false),
  );
}

void main() {
  late _Player player;
  late ProviderContainer container;

  setUp(() {
    player = _Player();
    container = ProviderContainer(
      overrides: [
        simpleAudiobookPlayerProvider.overrideWith(
          () => _PlayerNotifier(player),
        ),
        appSettingsProvider.overrideWith(_Settings.new),
      ],
    );
    addTearDown(container.dispose);
    container.read(shakeDetectorProvider);
  });

  test('shaking to fast forward on a later file of a book moves 30 s on '
      'from the place in the book', () {
    final done = container
        .read(shakeDetectorProvider.notifier)
        .doShakeAction(model.ShakeAction.fastForward);

    expect(done, isTrue);
    expect(player.seeks, [const Duration(minutes: 10, seconds: 30)]);
  });

  test('shaking to rewind on a later file of a book moves 30 s back '
      'from the place in the book', () {
    final done = container
        .read(shakeDetectorProvider.notifier)
        .doShakeAction(model.ShakeAction.rewind);

    expect(done, isTrue);
    expect(player.seeks, [const Duration(minutes: 9, seconds: 30)]);
  });
}
