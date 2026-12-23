import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/downloads_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'support/screenshot.dart';

Download _download(String title, DownloadState state) => Download(
  item: BookDetail(
    book: BookSummary(
      id: ItemId(title),
      libraryId: const LibraryId('l'),
      title: title,
    ),
  ),
  state: state,
  filesDone: 1,
  filesTotal: 2,
  bytesTotal: 300000000,
  bytesDone: 100000000,
  addedAt: DateTime(2026, 12, 3),
);

void main() {
  testWidgets('downloads-active', (tester) async {
    await screenshot(
      tester,
      'downloads-active',
      const DownloadsPage(),
      overrides: [
        coverImageProvider.overrideWith2((_) => _NoCovers()),
        downloadsProvider.overrideWith(
          (ref) => Stream.value([
            _download('The Institute', DownloadState.running),
            _download('Dungeon Crawler Carl', DownloadState.paused),
            _download('Project Hail Mary', DownloadState.queued),
          ]),
        ),
        itemDownloadFractionProvider.overrideWith(
          (ref, id) => Stream.value(0.42),
        ),
        itemDownloadSpeedProvider.overrideWith(
          (ref, id) => Stream.value(1200000),
        ),
      ],
    );
  });
}

class _NoCovers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => const Stream.empty();
}
