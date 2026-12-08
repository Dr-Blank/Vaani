import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vaani_domain/vaani_domain.dart' show BookSummary;

part 'library_item_extras.freezed.dart';

/// Extras when navigating to a library item.
///
/// [book] is what the shelf knew about the item, shown until it loads.
/// [heroTagSuffix] keeps hero tags unique when one item is on two shelves.
@freezed
sealed class LibraryItemExtras with _$LibraryItemExtras {
  const factory LibraryItemExtras({
    BookSummary? book,
    @Default('') String heroTagSuffix,
  }) = _LibraryItemExtras;
}
