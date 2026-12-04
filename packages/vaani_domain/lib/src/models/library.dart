import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';

part 'library.freezed.dart';
part 'library.g.dart';

enum MediaKind { book, podcast }

@freezed
abstract class LibrarySettings with _$LibrarySettings {
  const factory LibrarySettings({@Default(false) bool hideSingleBookSeries}) =
      _LibrarySettings;

  factory LibrarySettings.fromJson(Map<String, dynamic> json) =>
      _$LibrarySettingsFromJson(json);
}

@freezed
abstract class Library with _$Library {
  const factory Library({
    required LibraryId id,
    required String name,
    required MediaKind mediaKind,

    /// Backend icon name; the app maps it to a glyph and falls back if unknown.
    String? icon,
    @Default(0) int displayOrder,
    @Default(LibrarySettings()) LibrarySettings settings,
  }) = _Library;

  factory Library.fromJson(Map<String, dynamic> json) =>
      _$LibraryFromJson(json);
}

/// Values the library can be filtered by, for filter pickers.
@freezed
abstract class LibraryFilterValues with _$LibraryFilterValues {
  const factory LibraryFilterValues({
    @Default([]) List<String> authors,
    @Default([]) List<String> series,
    @Default([]) List<String> narrators,
    @Default([]) List<String> genres,
    @Default([]) List<String> tags,
    @Default([]) List<String> languages,
    @Default([]) List<String> publishers,
  }) = _LibraryFilterValues;

  factory LibraryFilterValues.fromJson(Map<String, dynamic> json) =>
      _$LibraryFilterValuesFromJson(json);
}
