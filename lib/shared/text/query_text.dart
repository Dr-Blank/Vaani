import 'package:material_ui/material_ui.dart';

/// Longest query shown inside quotes; longer ones end in "…" so the closing
/// quote always shows.
const maxEchoLength = 40;

/// [query] cut to [maxEchoLength] characters (graphemes), with "…" when cut.
String shortQuery(String query) {
  final chars = query.trim().characters;
  return chars.length <= maxEchoLength
      ? chars.string
      : '${chars.take(maxEchoLength - 1)}…';
}

/// Copy that quotes what the user searched for: `Results for “dune”`. The
/// quotes carry the meaning without colour; the query and its quotes are
/// also in the primary colour and semibold, so they stand out from the copy
/// around them.
TextSpan queryEcho(
  BuildContext context, {
  required String before,
  required String query,
  String after = '',
}) {
  final scheme = Theme.of(context).colorScheme;
  return TextSpan(
    children: [
      TextSpan(text: before),
      TextSpan(
        text: '“${shortQuery(query)}”',
        style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600),
        semanticsLabel: query.trim(),
      ),
      if (after.isNotEmpty) TextSpan(text: after),
    ],
  );
}

/// The ranges of [text] that match [query], case-insensitively: every
/// occurrence of the whole query; failing that, of each word of two or more
/// characters (the server may have matched another field, or the words in
/// another order). Sorted, not overlapping.
List<({int start, int end})> matchRanges(String text, String query) {
  final haystack = _lowerSameLength(text);
  final whole = _lowerSameLength(query.trim());
  if (whole.isEmpty) return const [];
  List<({int start, int end})> find(Iterable<String> needles) {
    final ranges = <({int start, int end})>[];
    for (final needle in needles) {
      var from = 0;
      while (true) {
        final at = haystack.indexOf(needle, from);
        if (at < 0) break;
        ranges.add((start: at, end: at + needle.length));
        from = at + needle.length;
      }
    }
    ranges.sort((a, b) => a.start.compareTo(b.start));
    final merged = <({int start, int end})>[];
    for (final range in ranges) {
      if (merged.isNotEmpty && range.start <= merged.last.end) {
        final last = merged.removeLast();
        merged.add((
          start: last.start,
          end: range.end > last.end ? range.end : last.end,
        ));
      } else {
        merged.add(range);
      }
    }
    return merged;
  }

  final exact = find([whole]);
  if (exact.isNotEmpty) return exact;
  return find(whole.split(RegExp(r'\s+')).where((w) => w.length >= 2));
}

/// [text] in lower case, one code unit per code unit, so ranges found in it
/// fit [text]. Plain toLowerCase can lengthen it ("İ" becomes two units on
/// the web); such a letter is kept as it is.
String _lowerSameLength(String text) => String.fromCharCodes([
  for (final unit in text.codeUnits)
    switch (String.fromCharCode(unit).toLowerCase()) {
      final lower when lower.length == 1 => lower.codeUnitAt(0),
      _ => unit,
    },
]);

/// [text] with the parts matching [query] in bold. Weight, not colour:
/// colour is kept for the quoted query, and weight reads without it.
TextSpan highlightMatch(String text, String query) {
  final ranges = matchRanges(text, query);
  if (ranges.isEmpty) return TextSpan(text: text);
  const bold = TextStyle(fontWeight: FontWeight.w700);
  final spans = <TextSpan>[];
  var at = 0;
  for (final range in ranges) {
    if (range.start > at) {
      spans.add(TextSpan(text: text.substring(at, range.start)));
    }
    spans.add(
      TextSpan(text: text.substring(range.start, range.end), style: bold),
    );
    at = range.end;
  }
  if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
  return TextSpan(children: spans);
}
