import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/text/query_text.dart';

void main() {
  group('matchRanges', () {
    test('finds every occurrence, ignoring case', () {
      expect(matchRanges('Dune Messiah of dune', 'DUNE'), [
        (start: 0, end: 4),
        (start: 16, end: 20),
      ]);
    });

    test('falls back to the words when the whole query is absent', () {
      expect(matchRanges('Children of Dune', 'dune children'), [
        (start: 0, end: 8),
        (start: 12, end: 16),
      ]);
    });

    test('one-letter words alone do not match', () {
      expect(matchRanges('A Game of Thrones', 'a x'), isEmpty);
    });

    test('a blank query matches nothing', () {
      expect(matchRanges('Dune', '  '), isEmpty);
    });

    test('overlapping word matches merge', () {
      expect(matchRanges('Sanderson', 'sand anders'), [(start: 0, end: 7)]);
    });
  });

  group('highlightMatch', () {
    String plain(TextSpan span) => span.toPlainText();

    test('a letter that grows when lower-cased does not shift the match', () {
      // "İ".toLowerCase() is two code units long.
      final span = highlightMatch('İstanbul Nights', 'nights');
      expect(plain(span), 'İstanbul Nights');
      final bold = [
        for (final child in span.children!.cast<TextSpan>())
          if (child.style?.fontWeight == FontWeight.w700) child.text,
      ];
      expect(bold, ['Nights']);
    });

    test('the end of such a title matches without a range error', () {
      expect(plain(highlightMatch('İstanbul', 'stanbul')), 'İstanbul');
    });
  });

  group('shortQuery', () {
    test('keeps a short query', () {
      expect(shortQuery(' dune '), 'dune');
    });

    test('cuts a long one so the closing quote still shows', () {
      final cut = shortQuery('x' * 60);
      expect(cut.length, maxEchoLength);
      expect(cut.endsWith('…'), isTrue);
    });
  });
}
