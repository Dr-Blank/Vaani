import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart' show coverRepositoryProvider;
import 'package:vaani_domain/vaani_domain.dart' show ImageRef, ItemId;

part 'cover_image.g.dart';

/// A server photo, such as an author's. Empty bytes when there is none.
/// Not kept alive: the cache keeps the bytes, and a long author list would
/// otherwise hold every photo in memory.
@riverpod
Future<Uint8List> photo(Ref ref, ImageRef image) async {
  final covers = await ref.watch(coverRepositoryProvider.future);
  return covers.photo(image);
}

/// An item's cover: the cached one, then the server's when it changed.
/// Empty bytes when the item has none.
@Riverpod(keepAlive: true)
class CoverImage extends _$CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) async* {
    final covers = await ref.watch(coverRepositoryProvider.future);
    yield* covers.watch(id);
  }
}
