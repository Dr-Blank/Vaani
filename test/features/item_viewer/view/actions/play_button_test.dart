import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/playback_client.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/cover_repository.dart';
import 'package:vaani/data/repositories/playback_repository.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/item_viewer/view/actions/play_button.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart'
    as model;
import 'package:vaani/features/per_book_settings/models/nullable_player_settings.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as player;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as settings;
import 'package:vaani_domain/vaani_domain.dart';

const _id = ItemId('li_1');
final _art = Uri.file('/covers/li_1.jpg');

const _detail = BookDetail(
  book: BookSummary(id: _id, libraryId: LibraryId('lib'), title: 'Dune'),
);

const _session = PlaybackSession(
  id: SessionId('s1'),
  itemId: _id,
  tracks: [],
  startPosition: Duration(minutes: 1),
  playMethod: PlayMethod.directPlay,
);

/// Records what it is told instead of playing.
class _Player extends player.AudiobookPlayer {
  _Player()
    : super(notificationSettings: () => const settings.NotificationSettings());

  final calls = <String>[];

  /// Thrown by open when set, as for a session with nothing playable.
  Exception? failOpen;

  @override
  Future<void> open(
    player.NowPlaying? next, {
    Duration? initialPosition,
    Uri? artUri,
    bool preload = true,
  }) async {
    if (failOpen case final error?) throw error;
    calls.add(
      'open ${next?.session.id.value} from $initialPosition, art $artUri',
    );
  }

  @override
  Future<void> setVolume(double volume) async => calls.add('volume');

  @override
  Future<void> setSpeed(double speed) async => calls.add('speed');

  @override
  Future<void> play() async => calls.add('play');
}

class _PlayerProvider extends AudiobookPlayer {
  _PlayerProvider(this._player);
  final _Player _player;
  @override
  player.AudiobookPlayer build() => _player;
}

class _Playback implements PlaybackRepository {
  final started = <ItemId>[];

  @override
  Future<PlaybackSession> start(
    ItemDetail item, {
    EpisodeId? episode,
    required PlaybackClient client,
  }) async {
    started.add(item.summary.id);
    return _session;
  }

  final discarded = <SessionId>[];

  @override
  Future<void> discard(SessionId id) async => discarded.add(id);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Covers implements CoverRepository {
  @override
  Future<Uri?> fileUri(ItemId id, {Duration? wait}) async => _art;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Details extends ItemDetails {
  _Details(this._item);
  final Future<ItemDetail> _item;
  @override
  Stream<ItemDetail> build(ItemId id) => _item.asStream();
}

class _Settings extends AppSettings {
  @override
  settings.AppSettings build() => const settings.AppSettings();
}

class _BookSettings extends BookSettings {
  @override
  Future<model.BookSettings> build(String bookId) async => model.BookSettings(
    bookId: bookId,
    playerSettings: const NullablePlayerSettings(),
  );
}

void main() {
  testWidgets('play with nothing else watching the item (as on a shelf), '
      'its button gone before the item arrives, starts a session and opens '
      'it from the given position with the cover file', (tester) async {
    final item = Completer<ItemDetail>();
    final fake = _Player();
    final playback = _Playback();
    final showButton = ValueNotifier(true);
    addTearDown(showButton.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          audiobookPlayerProvider.overrideWith(() => _PlayerProvider(fake)),
          appSettingsProvider.overrideWith(_Settings.new),
          bookSettingsProvider.overrideWith2((_) => _BookSettings()),
          itemDetailsProvider.overrideWith2((_) => _Details(item.future)),
          playbackRepositoryProvider.overrideWith((ref) async => playback),
          coverRepositoryProvider.overrideWith((ref) async => _Covers()),
          playbackClientProvider.overrideWith(
            (ref) async => const PlaybackClient(
              clientName: 'Vaani',
              clientVersion: '1',
              deviceId: 'd',
            ),
          ),
        ],
        child: MaterialApp(
          home: ValueListenableBuilder(
            valueListenable: showButton,
            builder: (context, show, _) => show
                ? TextButton(
                    onPressed: () => playOrPauseItem(
                      ProviderScope.containerOf(context, listen: false),
                      _id,
                      startAt: const Duration(minutes: 5),
                    ),
                    child: const Text('play'),
                  )
                : const SizedBox(),
          ),
        ),
      ),
    );

    await tester.tap(find.text('play'));
    showButton.value = false;
    await tester.pump();
    item.complete(_detail);
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }

    expect(tester.takeException(), isNull);
    expect(playback.started, [_id]);
    expect(fake.calls, [
      'open s1 from 0:05:00.000000, art $_art',
      'volume',
      'speed',
      'play',
    ]);
  });

  test('a session the player could not open is discarded', () async {
    final fake = _Player()..failOpen = const player.NothingToPlay(_id);
    final playback = _Playback();
    final container = ProviderContainer(
      overrides: [
        audiobookPlayerProvider.overrideWith(() => _PlayerProvider(fake)),
        appSettingsProvider.overrideWith(_Settings.new),
        bookSettingsProvider.overrideWith2((_) => _BookSettings()),
        itemDetailsProvider.overrideWith2(
          (_) => _Details(Future.value(_detail)),
        ),
        playbackRepositoryProvider.overrideWith((ref) async => playback),
        coverRepositoryProvider.overrideWith((ref) async => _Covers()),
        playbackClientProvider.overrideWith(
          (ref) async => const PlaybackClient(
            clientName: 'Vaani',
            clientVersion: '1',
            deviceId: 'd',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(await playOrPauseItem(container, _id), false);

    expect(playback.discarded, [_session.id]);
    expect(fake.calls, isEmpty);
  });

  testWidgets('a book that can not play says so', (tester) async {
    final fake = _Player()..failOpen = const player.NothingToPlay(_id);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          audiobookPlayerProvider.overrideWith(() => _PlayerProvider(fake)),
          appSettingsProvider.overrideWith(_Settings.new),
          bookSettingsProvider.overrideWith2((_) => _BookSettings()),
          itemDetailsProvider.overrideWith2(
            (_) => _Details(Future.value(_detail)),
          ),
          playbackRepositoryProvider.overrideWith((ref) async => _Playback()),
          coverRepositoryProvider.overrideWith((ref) async => _Covers()),
          playbackClientProvider.overrideWith(
            (ref) async => const PlaybackClient(
              clientName: 'Vaani',
              clientVersion: '1',
              deviceId: 'd',
            ),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => playOrPauseFrom(context, _id),
                child: const Text('play'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('play'));
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }

    expect(find.text('Could not play this book'), findsOneWidget);
  });
}
