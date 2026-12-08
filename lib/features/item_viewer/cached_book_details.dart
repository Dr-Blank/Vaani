import 'package:vaani_domain/vaani_domain.dart' show BookSummary;

/// What the shelf already knew about a book, shown on the item page until the
/// full item arrives. Text is formatted the same way as from the full item,
/// so swapping one for the other does not reflow the page.
class CachedBookDetails {
  const CachedBookDetails._({
    this.subtitle,
    this.authorName,
    this.narratorName,
    this.seriesName,
    this.duration,
  });

  final String? subtitle;
  final String? authorName;
  final String? narratorName;
  final String? seriesName;
  final Duration? duration;

  static CachedBookDetails? from(BookSummary? book) {
    if (book == null) return null;
    String? joined(Iterable<String> parts) =>
        parts.isEmpty ? null : parts.join(', ');
    return CachedBookDetails._(
      subtitle: book.subtitle,
      authorName: joined(book.authors.map((a) => a.name)),
      narratorName: joined(book.narrators),
      seriesName: joined(
        book.series.map((s) => seriesLabel(s.name, s.sequence)),
      ),
      duration: book.duration,
    );
  }
}

/// Label for one series, identical for cached and full data.
String seriesLabel(String name, String? sequence) =>
    sequence != null && sequence.isNotEmpty ? '#$sequence of $name' : name;
