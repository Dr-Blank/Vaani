import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/downloads_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _Covers extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => const Stream.empty();
}

class _Repository implements DownloadRepository {
  final removed = <ItemId>[];
  final calls = <String>[];
  var failRemove = false;

  @override
  Future<void> pause(ItemId item, {EpisodeId? episode}) async =>
      calls.add('pause ${item.value}');

  @override
  Future<void> resumeDownload(ItemId item, {EpisodeId? episode}) async =>
      calls.add('resume ${item.value}');

  @override
  Future<void> pauseAll() async => calls.add('pause all');

  @override
  Future<void> resumeAll() async => calls.add('resume all');

  @override
  Future<void> remove(ItemId item, {EpisodeId? episode}) async {
    if (failRemove) throw const FileSystemException('busy');
    removed.add(item);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Download _download(String id, DownloadState state, {int done = 0}) => Download(
  item: BookDetail(
    book: BookSummary(
      id: ItemId(id),
      libraryId: const LibraryId('l'),
      title: 'Book $id',
      authors: const [AuthorRef(name: 'Ada')],
    ),
  ),
  state: state,
  filesDone: done,
  filesTotal: 2,
  bytesTotal: 2048,
  bytesDone: done * 1024,
  addedAt: DateTime(2026, 12, 3),
);

/// Lets streams deliver and dialogs open; cover placeholders animate
/// forever, so this can't wait for the page to settle.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  late _Repository repository;

  setUp(() => repository = _Repository());

  Future<void> pump(WidgetTester tester, List<Download> downloads) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            coverImageProvider.overrideWith2((_) => _Covers()),
            downloadsProvider.overrideWith((ref) => Stream.value(downloads)),
            for (final id in ['a', 'b', 'c']) ...[
              itemDownloadFractionProvider(ItemId(id))
                  .overrideWith((ref) => Stream.value(0.5)),
              // 1 KB/s for the first; 1 KB of 2 KB left.
              itemDownloadSpeedProvider(ItemId(id))
                  .overrideWith((ref) => Stream.value(id == 'a' ? 1024 : null)),
            ],
            downloadRepositoryProvider.overrideWith((ref) async => repository),
          ],
          child: const MaterialApp(home: DownloadsPage()),
        ),
      );

  test('splits unfinished from finished, newest finished first, and adds '
      'up the bytes on the device', () {
    final a = _download('a', DownloadState.done, done: 2);
    final b = _download('b', DownloadState.running, done: 1);
    final c = _download('c', DownloadState.done, done: 2);

    final split = splitDownloads([a, b, c]);

    expect(split.active, [b]);
    expect(split.done, [c, a]);
    expect(split.bytes, 5 * 1024);
  });

  testWidgets('nothing downloaded shows the empty state', (tester) async {
    await pump(tester, const []);
    await settle(tester);

    expect(find.text('Nothing downloaded yet'), findsOneWidget);
    expect(find.byTooltip('More options'), findsNothing);
  });

  testWidgets('shows both sections and the space used', (tester) async {
    await pump(tester, [
      _download('a', DownloadState.running, done: 1),
      _download('b', DownloadState.failed),
      _download('c', DownloadState.done, done: 2),
    ]);
    await settle(tester);

    expect(find.text('Downloading'), findsOneWidget);
    expect(find.text('On this device'), findsOneWidget);
    expect(find.text('3 KB on this device'), findsOneWidget);
    expect(find.text('50% · 1 KB/s · 1s left'), findsOneWidget);
    expect(find.text('Failed · 50% kept · tap to retry'), findsOneWidget);
    expect(find.text('Ada · 2 KB · 3 Dec'), findsOneWidget);
  });

  testWidgets('cancelling asks first and keeps the download when told to', (
    tester,
  ) async {
    await pump(tester, [_download('a', DownloadState.queued)]);
    await settle(tester);

    await tester.tap(find.byTooltip('Cancel download'));
    await settle(tester);
    expect(find.text('Cancel download?'), findsOneWidget);
    await tester.tap(find.text('Keep'));
    await settle(tester);
    expect(repository.removed, isEmpty);

    await tester.tap(find.byTooltip('Cancel download'));
    await settle(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel download'));
    await settle(tester);
    expect(repository.removed, [const ItemId('a')]);
  });

  testWidgets('removing a finished download asks first', (tester) async {
    await pump(tester, [_download('c', DownloadState.done, done: 2)]);
    await settle(tester);

    await tester.tap(find.byTooltip('Remove download'));
    await settle(tester);
    expect(find.text('Remove download?'), findsOneWidget);
    await tester.tap(find.text('Remove'));
    await settle(tester);

    expect(repository.removed, [const ItemId('c')]);
  });

  test('status line of each state', () {
    String line(DownloadState state, double fraction, {double? speed}) =>
        downloadStatusLine(
          _download('a', state),
          fraction: fraction,
          speed: speed,
        );

    expect(line(DownloadState.queued, 0), 'Queued');
    expect(line(DownloadState.paused, 0.42), 'Paused · 42%');
    expect(line(DownloadState.failed, 0), 'Failed · tap to retry');
    expect(
      line(DownloadState.failed, 0.42),
      'Failed · 42% kept · tap to retry',
    );
    expect(line(DownloadState.running, 0.42), '42%');
    // 2048 bytes, a quarter left, at 1 byte a second.
    expect(
      line(DownloadState.running, 0.75, speed: 1),
      '75% · 1 B/s · 8m 32s left',
    );
  });

  testWidgets('a downloading row pauses, a paused one resumes', (tester) async {
    await pump(tester, [
      _download('a', DownloadState.running),
      _download('b', DownloadState.paused),
    ]);
    await settle(tester);

    expect(find.text('Paused · 50%'), findsOneWidget);
    expect(find.byTooltip('Pause download'), findsOneWidget);
    expect(find.byTooltip('Resume download'), findsOneWidget);
    await tester.tap(find.byTooltip('Pause download'));
    await tester.tap(find.byTooltip('Resume download'));
    await settle(tester);

    expect(repository.calls, ['pause a', 'resume b']);
  });

  testWidgets('the menu pauses and resumes all', (tester) async {
    await pump(tester, [
      _download('a', DownloadState.running),
      _download('b', DownloadState.paused),
    ]);
    await settle(tester);

    for (final item in ['Pause all', 'Resume all']) {
      await tester.tap(find.byTooltip('More options'));
      await settle(tester);
      await tester.tap(find.text(item));
      await settle(tester);
    }

    expect(repository.calls, ['pause all', 'resume all']);
  });

  testWidgets('a remove that fails says so', (tester) async {
    repository.failRemove = true;
    await pump(tester, [_download('c', DownloadState.done, done: 2)]);
    await settle(tester);

    await tester.tap(find.byTooltip('Remove download'));
    await settle(tester);
    await tester.tap(find.text('Remove'));
    await settle(tester);

    expect(find.text('Could not remove Book c'), findsOneWidget);
  });
}
