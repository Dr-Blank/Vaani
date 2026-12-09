import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/library_item_provider.dart' as legacy;
import 'package:vaani/features/downloads/core/download_manager.dart' as core;
import 'package:vaani/features/downloads/providers/download_manager.dart';
import 'package:vaani/features/item_viewer/view/actions/play_button.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart'
    as model;
import 'package:vaani/features/per_book_settings/models/nullable_player_settings.dart';
import 'package:vaani/features/per_book_settings/providers/book_settings_provider.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as player;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as settings;
import 'package:vaani_domain/vaani_domain.dart' show ItemId;

/// Records what it is told instead of playing.
class _Player extends player.AudiobookPlayer {
  _Player() : super('token', Uri.parse('http://localhost'));

  final calls = <String>[];

  @override
  Future<void> setSourceAudiobook(
    shelfsdk.BookExpanded? book, {
    bool preload = true,
    Duration? initialPosition,
    List<Uri>? downloadedUris,
    Uri? artworkUri,
  }) async => calls.add('source from $initialPosition');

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

class _NoDownloads implements core.AudiobookDownloadManager {
  @override
  Future<List<Uri>> getDownloadedFilesUri(
    shelfsdk.LibraryItemExpanded item,
  ) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Downloads extends SimpleDownloadManager {
  @override
  core.AudiobookDownloadManager build() => _NoDownloads();
}

class _Settings extends AppSettings {
  @override
  settings.AppSettings build() => const settings.AppSettings();
}

class _BookSettings extends BookSettings {
  @override
  model.BookSettings build(String bookId) => model.BookSettings(
    bookId: bookId,
    playerSettings: const NullablePlayerSettings(),
  );
}

class _LegacyItem extends legacy.LibraryItem {
  _LegacyItem(this._item);
  final Future<shelfsdk.LibraryItemExpanded> _item;
  @override
  Stream<shelfsdk.LibraryItemExpanded> build(String id) => _item.asStream();
}

/// A recorded book, as the player still takes it.
shelfsdk.LibraryItemExpanded _recordedBook() {
  final json = jsonDecode(
    File('packages/shelfsdk/test/fixtures/abs/2.38.0/item__book_chapters.json')
        .readAsStringSync(),
  );
  return shelfsdk.LibraryItem.fromJson(json as Map<String, dynamic>)
      as shelfsdk.LibraryItemExpanded;
}

void main() {
  testWidgets('play with nothing else watching the item (as on a shelf), '
      'its button gone before the item arrives, still plays from the given '
      'position', (tester) async {
    final item = Completer<shelfsdk.LibraryItemExpanded>();
    final fake = _Player();
    final showButton = ValueNotifier(true);
    addTearDown(showButton.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          audiobookPlayerProvider.overrideWith(() => _PlayerProvider(fake)),
          simpleDownloadManagerProvider.overrideWith(_Downloads.new),
          appSettingsProvider.overrideWith(_Settings.new),
          bookSettingsProvider.overrideWith2((_) => _BookSettings()),
          legacy.libraryItemProvider.overrideWith2(
            (_) => _LegacyItem(item.future),
          ),
        ],
        child: MaterialApp(
          home: ValueListenableBuilder(
            valueListenable: showButton,
            builder: (context, show, _) => show
                ? TextButton(
                    onPressed: () => playOrPauseItem(
                      ProviderScope.containerOf(context, listen: false),
                      const ItemId('li_1'),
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
    item.complete(_recordedBook());
    await tester.pump();
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(fake.calls, [
      'source from 0:05:00.000000',
      'volume',
      'speed',
      'play',
    ]);
  });
}
