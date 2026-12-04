import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/api/image_provider.dart';
import 'package:vaani/api/library_item_provider.dart' as provider;
import 'package:vaani/features/item_viewer/view/library_item_hero_section.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/router/models/library_item_extras.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/shared/widgets/animated_theme_switcher.dart';

const _itemId = 'li_1';

/// Emits only what the test pushes, so the page can be held in the state
/// before the full item arrives.
final _itemController = StreamController<LibraryItemExpanded>.broadcast();

class _FakeLibraryItem extends provider.LibraryItem {
  @override
  Stream<LibraryItemExpanded> build(String id) => _itemController.stream;
}

class _NeverLoadingCover extends CoverImage {
  @override
  Stream<Uint8List> build(String itemId) =>
      StreamController<Uint8List>().stream;
}

class _FakeSettings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings(
    themeSettings: model.ThemeSettings(useMaterialThemeOnItemPage: false),
  );
}

class _FakePlayer extends AudiobookPlayer {
  @override
  core.AudiobookPlayer build() =>
      core.AudiobookPlayer('token', Uri.parse('http://localhost'));
}

class _Texts {
  const _Texts({
    required this.title,
    required this.subtitle,
    required this.author,
    required this.narrator,
    required this.series,
    required this.sequence,
  });

  final String title;
  final String subtitle;
  final String author;
  final String narrator;
  final String series;
  final String sequence;
}

const _short = _Texts(
  title: 'Dune',
  subtitle: 'Book One',
  author: 'Frank Herbert',
  narrator: 'Simon Vance',
  series: 'Dune',
  sequence: '1',
);

const _long = _Texts(
  title: 'The Extraordinarily Long Title of a Book That Never Seems to End No Matter How Wide the Screen Is',
  subtitle: 'A Subtitle That Is Also Far Too Long, With Commas, And More Words Than Fit',
  author: 'Firstname Middlename Lastname, Another Author With A Long Name',
  narrator: 'A Narrator With A Long Name, Second Narrator, Third Narrator',
  series: 'The Chronicles of Something #2 Edition',
  sequence: '12.5',
);

/// Shelf data for a book in a series: `series` is an object, so it decodes
/// as [BookMetadataMinifiedSeriesFilter].
BookMinified _cachedBook(_Texts t) => Media.bookMinified(
  metadata: MediaMetadata.fromJson({
    'title': t.title,
    'subtitle': t.subtitle,
    'authorName': t.author,
    'narratorName': t.narrator,
    'seriesName': '${t.series} #${t.sequence}',
    'series': {'id': 'se_1', 'name': t.series, 'sequence': t.sequence},
  }),
  tags: const [],
  numTracks: 1,
  numAudioFiles: 1,
  numChapters: 1,
  duration: const Duration(hours: 10),
  size: 1,
) as BookMinified;

LibraryItemExpanded _fullItem(_Texts t) => LibraryItem.expanded(
  id: _itemId,
  ino: '1',
  libraryId: 'lib_1',
  folderId: 'fol_1',
  path: '/',
  relPath: '/',
  isFile: false,
  mtime: DateTime(2024),
  ctime: DateTime(2024),
  birthtime: DateTime(2024),
  addedAt: DateTime(2024),
  updatedAt: DateTime(2024),
  isMissing: false,
  isInvalid: false,
  mediaType: MediaType.book,
  media: Media.bookExpanded(
    libraryItemId: _itemId,
    metadata: MediaMetadata.bookExpanded(
      title: t.title,
      subtitle: t.subtitle,
      authors: [Author.minified(id: 'au_1', name: t.author)],
      narrators: t.narrator.split(', '),
      series: [
        Series.sequence(id: 'se_1', name: t.series, sequence: t.sequence),
      ],
    ),
    tags: const [],
    audioFiles: const [],
    chapters: const [],
    duration: const Duration(hours: 10),
    size: 1,
    tracks: const [],
  ),
  libraryFiles: const [],
  size: 1,
) as LibraryItemExpanded;

Future<void> _pump(WidgetTester tester, _Texts texts) async {
  final user = User.withSessionAndMostRecentProgress(
    id: 'u1',
    username: 'user',
    type: UserType.user,
    createdAt: DateTime(2024),
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        provider.libraryItemProvider.overrideWith2((_) => _FakeLibraryItem()),
        coverImageProvider.overrideWith2((_) => _NeverLoadingCover()),
        appSettingsProvider.overrideWith(_FakeSettings.new),
        audiobookPlayerProvider.overrideWith(_FakePlayer.new),
        meProvider.overrideWith((ref) => user),
      ],
      child: MaterialApp(
        home: Builder(
          builder: (context) => ThemeProvider(
            initTheme: Theme.of(context),
            child: ThemeSwitchingArea(
              child: Scaffold(
                body: CustomScrollView(
                  slivers: [
                    LibraryItemHeroSection(
                      itemId: _itemId,
                      extraMap: LibraryItemExtras(book: _cachedBook(texts)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

final _heroBox = find.descendant(
  of: find.byType(LibraryItemHeroSection),
  matching: find.byType(AnimatedSize),
);

const _screens = {
  'small phone': Size(320, 568),
  'phone': Size(360, 800),
  'large phone': Size(430, 932),
  'tablet': Size(800, 1280),
  'desktop': Size(1440, 900),
};

void main() {
  for (final MapEntry(key: screenName, value: screen) in _screens.entries) {
    for (final (textName, texts) in [('short', _short), ('long', _long)]) {
      testWidgets(
        'cached series book on $screenName with $textName text: no error, '
        'no height change when the full item arrives',
        (tester) async {
          tester.view.physicalSize = screen;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          await _pump(tester, texts);

          expect(tester.takeException(), isNull);
          final seriesLabel = '#${texts.sequence} of ${texts.series}';
          expect(find.text(seriesLabel), findsOneWidget);
          expect(find.text(texts.narrator), findsOneWidget);
          expect(find.text(texts.subtitle), findsOneWidget);
          final cachedHeight = tester.getSize(_heroBox).height;

          _itemController.add(_fullItem(texts));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));

          expect(tester.takeException(), isNull);
          expect(find.text(seriesLabel), findsOneWidget);
          expect(tester.getSize(_heroBox).height, cachedHeight);
        },
      );
    }
  }
}
