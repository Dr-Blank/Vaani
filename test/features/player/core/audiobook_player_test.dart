import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vaani/features/player/core/audiobook_player.dart';
import 'package:vaani/settings/models/app_settings.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Loads nothing on a platform: each load waits for [gate] when set.
class _Player extends AudiobookPlayer {
  _Player() : super(notificationSettings: () => const NotificationSettings());

  Completer<void>? gate;
  final loaded = <String>[];

  @override
  Future<Duration?> setAudioSource(
    AudioSource source, {
    bool preload = true,
    int? initialIndex,
    Duration? initialPosition,
  }) async {
    await gate?.future;
    final first = (source as ConcatenatingAudioSource).children.first;
    loaded.add(((first as UriAudioSource).tag as dynamic).id as String);
    return null;
  }

  @override
  Future<void> stop() async {}
}

NowPlaying _book(String id, {bool withTracks = true}) => NowPlaying(
  item: BookDetail(
    book: BookSummary(
      id: ItemId(id),
      libraryId: const LibraryId('l'),
      title: id,
      duration: const Duration(minutes: 10),
    ),
  ),
  session: PlaybackSession(
    id: SessionId('s-$id'),
    itemId: ItemId(id),
    tracks: [
      if (withTracks)
        PlayableTrack(
          index: 1,
          uri: Uri.parse('file:///$id.mp3'),
          startOffset: Duration.zero,
          duration: const Duration(minutes: 10),
        ),
    ],
    startPosition: const Duration(minutes: 3),
    playMethod: PlayMethod.local,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an item with nothing to play is not kept as loaded, so unloading '
      'later reports nothing for it', () async {
    final player = _Player();
    final unloaded = <String>[];
    player.addUnloadHandler((p, _) async => unloaded.add(p.itemId.value));

    await expectLater(
      player.open(_book('a', withTracks: false)),
      throwsA(isA<NothingToPlay>()),
    );
    expect(player.current, isNull);
    await player.open(null);

    expect(unloaded, isEmpty);
  });

  test('opens one after another: each item is unloaded once, and the last '
      'one asked for is what plays', () async {
    final player = _Player();
    await player.open(_book('a'));
    final unloaded = <String>[];
    player.addUnloadHandler((p, _) async {
      unloaded.add(p.itemId.value);
      await pumpEventQueue();
    });
    player.gate = Completer();

    final b = player.open(_book('b'));
    final c = player.open(_book('c'));
    player.gate!.complete();
    await Future.wait([b, c]);

    expect(unloaded, ['a', 'b']);
    expect(player.current?.itemId, const ItemId('c'));
    expect(player.loaded.last, 'c#1');
  });
}
