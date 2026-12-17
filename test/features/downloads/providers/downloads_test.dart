import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/local/database.dart' show DownloadState;
import 'package:vaani/data/models/download.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _id = ItemId('a');

class _Repository implements DownloadRepository {
  final downloads = StreamController<Download?>.broadcast();

  @override
  Stream<Download?> watch(ItemId item, {EpisodeId? episode}) =>
      downloads.stream;

  @override
  Stream<int> watchInFlight(ItemId item, {EpisodeId? episode}) =>
      Stream.value(0);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Unreadable implements DownloadRepository {
  @override
  Stream<List<Download>> watchAll() =>
      Stream.error(const FileSystemException('locked'));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Download _download(int filesDone) => Download(
  item: const BookDetail(
    book: BookSummary(id: _id, libraryId: LibraryId('l'), title: 'A'),
  ),
  state: DownloadState.running,
  filesDone: filesDone,
  filesTotal: 2,
  bytesTotal: 200,
  bytesDone: filesDone * 100,
  addedAt: DateTime(2026),
);

void main() {
  test('the fraction follows the download as files finish, also one '
      'started after it was first read', () async {
    final repository = _Repository();
    final container = ProviderContainer(
      overrides: [
        downloadRepositoryProvider.overrideWith((ref) async => repository),
      ],
    );
    addTearDown(container.dispose);
    final seen = <double>[];
    container.listen(
      itemDownloadFractionProvider(_id),
      (_, next) => next.whenData(seen.add),
      fireImmediately: true,
    );
    Future<void> emit(Download? d) async {
      await pumpEventQueue();
      repository.downloads.add(d);
      await pumpEventQueue();
    }

    await emit(null);
    await emit(_download(0));
    await emit(_download(1));

    expect(seen.last, 0.5);
    expect(seen, containsAllInOrder([0.0, 0.5]));
  });

  test('downloads that fail to load show the error, not a spinner, so the '
      'page offers Try again', () async {
    final container = ProviderContainer(
      overrides: [
        downloadRepositoryProvider.overrideWith((ref) async => _Unreadable()),
      ],
    );
    addTearDown(container.dispose);
    container.listen(downloadsProvider, (_, _) {});
    await pumpEventQueue();

    final state = container.read(downloadsProvider);
    expect(state.error, isA<FileSystemException>());
    expect(state.isLoading, isFalse);
  });
}
