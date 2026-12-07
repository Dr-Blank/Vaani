import 'dart:async';
import 'dart:typed_data';

import 'package:background_downloader/background_downloader.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/api/image_provider.dart';
import 'package:vaani/api/library_item_provider.dart' as provider;
import 'package:vaani/features/downloads/providers/download_manager.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani_domain/vaani_domain.dart' show AccountId, BackendKind;
import 'package:vaani/settings/models/app_settings.dart' as model;

const itemId = 'li_1';

/// Screen sizes the item page has to hold steady on.
const itemViewerScreens = {
  'small phone': Size(320, 568),
  'phone': Size(360, 800),
  'large phone': Size(430, 932),
  'tablet': Size(800, 1280),
  'desktop': Size(1440, 900),
};

class BookTexts {
  const BookTexts({
    required this.title,
    required this.subtitle,
    required this.author,
    required this.narrator,
    required this.series,
    required this.sequence,
    required this.description,
    required this.publishedYear,
  });

  final String title;
  final String subtitle;
  final String author;
  final String narrator;
  final String series;
  final String sequence;
  final String description;
  final String publishedYear;
}

const shortTexts = BookTexts(
  title: 'Dune',
  subtitle: 'Book One',
  author: 'Frank Herbert',
  narrator: 'Simon Vance',
  series: 'Dune',
  sequence: '1',
  description: 'A desert planet.',
  publishedYear: '1965',
);

const longTexts = BookTexts(
  title: 'The Extraordinarily Long Title of a Book That Never Seems to End No Matter How Wide the Screen Is',
  subtitle: 'A Subtitle That Is Also Far Too Long, With Commas, And More Words Than Fit',
  author: 'Firstname Middlename Lastname, Another Author With A Long Name',
  narrator: 'A Narrator With A Long Name, Second Narrator, Third Narrator',
  series: 'The Chronicles of Something #2 Edition',
  sequence: '12.5',
  description:
      'A very long description that goes on and on about the book. '
      'It has several sentences so it wraps over many lines on every screen. '
      'Then it keeps going, because blurbs on audiobooks are often long, and '
      'the page must not jump when the real one arrives from the server.',
  publishedYear: '2021',
);

const bookTextVariants = [('short', shortTexts), ('long', longTexts)];

const _duration = Duration(hours: 10, minutes: 30);
const _size = 512 * 1024 * 1024;

/// Shelf data for a book in a series: `series` is an object, so it decodes
/// as [BookMetadataMinifiedSeriesFilter].
BookMinified cachedBook(BookTexts t) => Media.bookMinified(
  metadata: MediaMetadata.fromJson({
    'title': t.title,
    'subtitle': t.subtitle,
    'authorName': t.author,
    'narratorName': t.narrator,
    'seriesName': '${t.series} #${t.sequence}',
    'series': {'id': 'se_1', 'name': t.series, 'sequence': t.sequence},
    'description': t.description,
    'publishedYear': t.publishedYear,
  }),
  tags: const [],
  numTracks: 1,
  numAudioFiles: 1,
  numChapters: 1,
  duration: _duration,
  size: _size,
) as BookMinified;

LibraryItemExpanded fullItem(BookTexts t) => LibraryItem.expanded(
  id: itemId,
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
    libraryItemId: itemId,
    metadata: MediaMetadata.bookExpanded(
      title: t.title,
      subtitle: t.subtitle,
      authors: [Author.minified(id: 'au_1', name: t.author)],
      narrators: t.narrator.split(', '),
      series: [
        Series.sequence(id: 'se_1', name: t.series, sequence: t.sequence),
      ],
      description: t.description,
      publishedYear: t.publishedYear,
      abridged: false,
    ),
    tags: const [],
    audioFiles: [
      AudioFile(
        index: 1,
        ino: '2',
        metadata: FileMetadata(
          filename: 'a.m4b',
          ext: '.m4b',
          path: '/a.m4b',
          relPath: 'a.m4b',
          size: _size,
          mtime: DateTime(2024),
          ctime: DateTime(2024),
          birthtime: DateTime(2024),
        ),
        addedAt: DateTime(2024),
        updatedAt: DateTime(2024),
        manuallyVerified: false,
        exclude: false,
        duration: _duration,
        bitRate: 64000,
        codec: 'aac',
        timeBase: '1/44100',
        channels: 2,
        channelLayout: 'stereo',
        chapters: const [],
        metaTags: const AudioMetaTags(),
        mimeType: 'audio/mp4',
      ),
    ],
    chapters: const [],
    duration: _duration,
    size: _size,
    tracks: const [],
  ),
  libraryFiles: const [],
  size: _size,
) as LibraryItemExpanded;

class _FakeLibraryItem extends provider.LibraryItem {
  _FakeLibraryItem(this._stream);

  final Stream<LibraryItemExpanded> _stream;

  @override
  Stream<LibraryItemExpanded> build(String id) => _stream;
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

class _NotDownloading extends IsItemDownloading {
  @override
  bool build(String id) => false;
}

class _NotDownloaded extends IsItemDownloaded {
  @override
  FutureOr<bool> build(LibraryItemExpanded item) => false;
}

/// Holds the page in the state before the full item arrives until the test
/// calls [deliver].
class ItemViewerHarness {
  final _items = StreamController<LibraryItemExpanded>.broadcast();

  void deliver(LibraryItemExpanded item) => _items.add(item);

  List<Override> get overrides {
    final user = User.withSessionAndMostRecentProgress(
      id: 'u1',
      username: 'user',
      type: UserType.user,
      createdAt: DateTime(2024),
    );
    return [
      provider.libraryItemProvider.overrideWith2(
        (_) => _FakeLibraryItem(_items.stream),
      ),
      coverImageProvider.overrideWith2((_) => _NeverLoadingCover()),
      appSettingsProvider.overrideWith(_FakeSettings.new),
      activeAccountProvider.overrideWith(
        (ref) => Stream.value(
          Account(
            id: const AccountId('acc'),
            kind: BackendKind.audiobookshelf,
            serverUrl: Uri.parse('http://localhost'),
            userId: 'u1',
            username: 'user',
          ),
        ),
      ),
      audiobookPlayerProvider.overrideWith(_FakePlayer.new),
      meProvider.overrideWith((ref) => user),
      isItemDownloadingProvider.overrideWith2((_) => _NotDownloading()),
      isItemDownloadedProvider.overrideWith2((_) => _NotDownloaded()),
      downloadHistoryProvider(group: itemId)
          .overrideWith((ref) async => <TaskRecord>[]),
    ];
  }
}
