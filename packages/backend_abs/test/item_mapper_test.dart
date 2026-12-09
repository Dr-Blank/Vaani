import 'dart:convert';

import 'package:backend_abs/src/mappers/common.dart';
import 'package:backend_abs/src/mappers/item.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

final _urls = AbsUrls(Uri.parse('https://abs.test'));

/// The recorded book with [publishedDate] set.
ItemDetail _bookPublishedOn(String publishedDate) {
  final json = jsonDecode(
    fixture('2.38.0', 'item__book_chapters').readAsStringSync(),
  ) as Map<String, dynamic>;
  ((json['media'] as Map<String, dynamic>)['metadata']
          as Map<String, dynamic>)['publishedDate'] =
      publishedDate;
  return mapItemDetail(_urls, abs.LibraryItem.fromJson(json));
}

void main() {
  test('a published date without a time keeps its day in any time zone', () {
    final detail = _bookPublishedOn('2021-03-02') as BookDetail;
    // Run under a zone east of UTC (TZ=Asia/Kolkata) to catch a shift.
    expect(detail.publishedDate, DateTime.utc(2021, 3, 2));
  });

  test('a published date with a zone is kept as that instant', () {
    final detail = _bookPublishedOn('2021-03-02T23:00:00-02:00') as BookDetail;
    expect(detail.publishedDate, DateTime.utc(2021, 3, 3, 1));
  });

  test('expanded tracks take the codec of their audio file', () {
    final detail = _bookPublishedOn('2021') as BookDetail;
    expect(detail.tracks, isNotEmpty);
    expect(detail.tracks.map((t) => t.codec), everyElement(isNotNull));
  });
}
