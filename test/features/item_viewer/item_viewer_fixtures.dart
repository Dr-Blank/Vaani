import 'dart:async';
import 'dart:typed_data';

import 'package:background_downloader/background_downloader.dart';
import 'package:hooks_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' show LibraryItemExpanded;
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/api/library_item_provider.dart' as legacy;
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/downloads/providers/download_manager.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

const itemId = ItemId('li_1');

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

/// Shelf data for a book in a series.
BookSummary cachedBook(BookTexts t) => BookSummary(
  id: itemId,
  libraryId: const LibraryId('lib_1'),
  title: t.title,
  subtitle: t.subtitle,
  authors: [AuthorRef(name: t.author)],
  narrators: [t.narrator],
  series: [SeriesRef(name: t.series, sequence: t.sequence)],
  duration: _duration,
);

/// The same book as the item page loads it.
BookDetail fullDetail(BookTexts t) => BookDetail(
  book: cachedBook(t).copyWith(narrators: t.narrator.split(', ')),
  description: t.description,
  publishedYear: t.publishedYear,
  tracks: const [
    TrackInfo(
      index: 1,
      startOffset: Duration.zero,
      duration: _duration,
      codec: 'aac',
      size: _size,
    ),
  ],
);

class _FakeItemDetails extends ItemDetails {
  _FakeItemDetails(this._harness);

  final ItemViewerHarness _harness;

  @override
  Stream<ItemDetail> build(ItemId id) async* {
    if (_harness.detail case final detail?) yield detail;
    if (_harness.error case final error?) throw error;
    yield* _harness._items.stream;
  }
}

class _Cover extends CoverImage {
  _Cover(this._bytes);

  final Uint8List _bytes;

  @override
  Stream<Uint8List> build(ItemId id) => Stream.value(_bytes);
}

class _NeverLoadingLegacyItem extends legacy.LibraryItem {
  @override
  Stream<LibraryItemExpanded> build(String id) =>
      StreamController<LibraryItemExpanded>().stream;
}

class _NeverLoadingCover extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => StreamController<Uint8List>().stream;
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
/// calls [deliver] or [fail].
class ItemViewerHarness {
  ItemViewerHarness({this.progress, this.detail, this.error, this.cover});

  /// The listener's progress as kept on the device.
  final Progress? progress;

  /// Shown at once, before anything the test delivers.
  final ItemDetail? detail;

  /// Fails the first load with this.
  final Object? error;

  /// Cover image bytes; without them the cover never loads.
  final Uint8List? cover;

  final _items = StreamController<ItemDetail>.broadcast();

  void deliver(ItemDetail item) => _items.add(item);

  void fail(Object error) => _items.addError(error);

  List<Override> get overrides => [
    itemDetailsProvider.overrideWith2((_) => _FakeItemDetails(this)),
    itemProgressProvider(itemId).overrideWith((ref) => Stream.value(progress)),
    legacy.libraryItemProvider.overrideWith2((_) => _NeverLoadingLegacyItem()),
    coverImageProvider.overrideWith2(
      (_) => switch (cover) {
        final bytes? => _Cover(bytes),
        null => _NeverLoadingCover(),
      },
    ),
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
    isItemDownloadingProvider.overrideWith2((_) => _NotDownloading()),
    isItemDownloadedProvider.overrideWith2((_) => _NotDownloaded()),
    downloadHistoryProvider(group: itemId.value)
        .overrideWith((ref) async => <TaskRecord>[]),
  ];
}
