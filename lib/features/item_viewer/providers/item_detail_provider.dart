import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart'
    show itemRepositoryProvider, noRetry, progressRepositoryProvider;
import 'package:vaani/app/reconnect.dart' show reopenIfGaveUp;
import 'package:vaani_domain/vaani_domain.dart'
    show ItemDetail, ItemId, Progress;

part 'item_detail_provider.g.dart';

/// An item's details: cached ones first, then the server's.
///
/// Not retried by itself: the backend already retries, and the item page
/// offers Try again.
@Riverpod(retry: noRetry)
class ItemDetails extends _$ItemDetails {
  @override
  Stream<ItemDetail> build(ItemId id) async* {
    final repository = await ref.watch(itemRepositoryProvider.future);
    yield* repository.watch(id);
  }

  /// Asks the server again, reopening a backend that gave up on it.
  void refresh() {
    reopenIfGaveUp(ref);
    ref.invalidateSelf();
  }
}

/// The listener's progress on an item, as kept on this device.
@riverpod
Stream<Progress?> itemProgress(Ref ref, ItemId id) async* {
  final repository = await ref.watch(progressRepositoryProvider.future);
  yield* repository.watch(id).distinct();
}
