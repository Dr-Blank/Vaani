import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/data/repositories/progress_repository.dart';
import 'package:vaani/features/playback_reporting/providers/playback_reporter_provider.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

const _session = SessionId('s1');

final _playing = core.NowPlaying(
  item: const BookDetail(
    book: BookSummary(
      id: ItemId('b'),
      libraryId: LibraryId('l'),
      title: 'Dune',
      duration: Duration(minutes: 10),
    ),
  ),
  session: const PlaybackSession(
    id: _session,
    itemId: ItemId('b'),
    tracks: [],
    startPosition: Duration.zero,
    playMethod: PlayMethod.directPlay,
  ),
);

/// Unloads as the real player does: handlers run after an await.
class _Player implements core.AudiobookPlayer {
  final handlers = <core.UnloadHandler>[];

  @override
  core.NowPlaying? current = _playing;
  @override
  Duration positionInBook = const Duration(seconds: 80);
  @override
  bool get playing => false;
  @override
  Stream<PlayerState> get playerStateStream => const Stream.empty();

  @override
  void addUnloadHandler(core.UnloadHandler handler) => handlers.add(handler);
  @override
  void removeUnloadHandler(core.UnloadHandler handler) =>
      handlers.remove(handler);

  @override
  Future<void> open(
    core.NowPlaying? next, {
    Duration? initialPosition,
    Uri? artUri,
    bool preload = true,
  }) async {
    await Future<void>.delayed(Duration.zero);
    if (current case final previous?) {
      for (final h in [...handlers]) {
        await h(previous, positionInBook);
      }
    }
    current = next;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PlayerNotifier extends SimpleAudiobookPlayer {
  _PlayerNotifier(this._player);
  final _Player _player;
  @override
  core.AudiobookPlayer build() => _player;
}

class _Playback implements PlaybackRepository {
  final calls = <String>[];

  @override
  Future<void> close(
    SessionId id, {
    required Duration position,
    required Duration timeListened,
  }) async => calls.add('close ${position.inSeconds}s');

  @override
  Future<void> discard(SessionId id) async => calls.add('discard');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Progress implements ProgressRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Downloads implements DownloadRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

void main() {
  test('leaving the account closes the session of what was playing', () async {
    final player = _Player();
    final playback = _Playback();
    final container = ProviderContainer(
      overrides: [
        simpleAudiobookPlayerProvider.overrideWith(
          () => _PlayerNotifier(player),
        ),
        playbackRepositoryProvider.overrideWith((ref) async => playback),
        progressRepositoryProvider.overrideWith((ref) async => _Progress()),
        downloadRepositoryProvider.overrideWith((ref) async => _Downloads()),
        appSettingsProvider.overrideWith(_Settings.new),
      ],
    );
    await container.read(playbackReporterProvider.future);

    container.dispose();
    await pumpEventQueue();

    expect(playback.calls, ['close 80s']);
  });
}
