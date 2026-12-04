import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;

/// What the shelf already knew about a book, shown on the item page until the
/// full item arrives. Text is formatted the same way as from the full item,
/// so swapping one for the other does not reflow the page.
class CachedBookDetails {
  const CachedBookDetails._({
    this.subtitle,
    this.authorName,
    this.narratorName,
    this.seriesName,
    this.description,
    this.published,
    required this.duration,
    required this.size,
  });

  final String? subtitle;
  final String? authorName;
  final String? narratorName;
  final String? seriesName;
  final String? description;

  /// Published date, or year when the date is unknown.
  final String? published;
  final Duration duration;

  /// Size of the book's files in bytes.
  final int size;

  /// Shelves that carry series data decode as
  /// [shelfsdk.BookMetadataMinifiedSeriesFilter], a sibling of
  /// [shelfsdk.BookMetadataMinified], so both are handled.
  static CachedBookDetails? from(shelfsdk.BookMinified? book) {
    if (book == null) return null;
    return switch (book.metadata) {
      final shelfsdk.BookMetadataMinified m => CachedBookDetails._(
        subtitle: m.subtitle,
        authorName: m.authorName,
        narratorName: m.narratorName,
        seriesName: _cachedSeriesLabel(m.seriesName, m.seriesSequence),
        description: m.description,
        published: m.publishedDate ?? m.publishedYear,
        duration: book.duration,
        size: book.size,
      ),
      final shelfsdk.BookMetadataMinifiedSeriesFilter m => CachedBookDetails._(
        subtitle: m.subtitle,
        authorName: m.authorName,
        narratorName: m.narratorName,
        seriesName: _cachedSeriesLabel(m.seriesName, m.seriesSequence),
        description: m.description,
        published: m.publishedDate ?? m.publishedYear,
        duration: book.duration,
        size: book.size,
      ),
      _ => null,
    };
  }
}

/// Label for one series, identical for cached and full data.
String seriesLabel(String name, String? sequence) =>
    sequence != null && sequence.isNotEmpty ? '#$sequence of $name' : name;

final _seriesNameWithSequence = RegExp(r'^(.*) #(\S+)$');

/// The server joins series as `Name #1, Other #2` in `seriesName`; rewrite it
/// to the `#1 of Name` form the full item uses.
String? _cachedSeriesLabel(String? seriesName, shelfsdk.Series? series) {
  if (seriesName != null && seriesName.isNotEmpty) {
    return seriesName
        .split(', ')
        .map((part) {
          final match = _seriesNameWithSequence.firstMatch(part);
          return match == null
              ? part
              : seriesLabel(match.group(1)!, match.group(2));
        })
        .join(', ');
  }
  return switch (series) {
    shelfsdk.SeriesSequence(:final name, :final sequence) => seriesLabel(
      name,
      sequence,
    ),
    _ => null,
  };
}
