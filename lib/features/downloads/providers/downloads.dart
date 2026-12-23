import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/download.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'downloads.g.dart';

/// Every download of the active account, oldest first.
@Riverpod(retry: noRetry)
Stream<List<Download>> downloads(Ref ref) async* {
  final repository = await ref.watch(downloadRepositoryProvider.future);
  yield* repository.watchAll();
}

/// The download of [id], if it was ever started and not removed.
@riverpod
Stream<Download?> itemDownload(Ref ref, ItemId id) async* {
  final repository = await ref.watch(downloadRepositoryProvider.future);
  yield* repository.watch(id);
}

/// How far the download of [id] got, 0..1, also within the file being
/// fetched now. 0 when there is none.
@riverpod
Stream<double> itemDownloadFraction(Ref ref, ItemId id) async* {
  final repository = await ref.watch(downloadRepositoryProvider.future);
  final download = await ref.watch(itemDownloadProvider(id).future);
  if (download == null) {
    yield 0;
    return;
  }
  yield* repository
      .watchInFlight(id)
      .map((inFlight) => download.fraction(inFlight: inFlight))
      .distinct();
}

/// Bytes a second coming in for [id]; null while none are.
@riverpod
Stream<double?> itemDownloadSpeed(Ref ref, ItemId id) async* {
  final repository = await ref.watch(downloadRepositoryProvider.future);
  yield* repository.watchSpeed(id).distinct();
}

/// Downloads [id] for offline play. The first one ever also asks to allow
/// notifications; it downloads whatever the answer.
Future<void> downloadItem(ProviderContainer container, ItemId id) async {
  // A provider nobody listens to is paused, so its future would never
  // complete.
  final loading = container.listen(itemDetailsProvider(id).future, (_, _) {});
  final ItemDetail item;
  try {
    item = await loading.read();
  } finally {
    loading.close();
  }
  final repository = await container.read(downloadRepositoryProvider.future);
  await repository.enqueue(item);
  unawaited(
    container.read(notificationAccessProvider.notifier).askAtFirstDownload(),
  );
}

/// Stops downloading [id], or deletes its files.
Future<void> removeDownload(ProviderContainer container, ItemId id) async {
  final repository = await container.read(downloadRepositoryProvider.future);
  await repository.remove(id);
}
