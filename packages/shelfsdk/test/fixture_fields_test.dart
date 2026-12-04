import 'dart:convert';
import 'dart:io';

import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:test/test.dart';

// Fields the ABS adapter needs that parsing used to drop.
void main() {
  final versions = Directory('test/fixtures/abs')
      .listSync()
      .whereType<Directory>()
      .map((d) => d.uri.pathSegments.lastWhere((s) => s.isNotEmpty));

  for (final version in versions) {
    Map<String, dynamic> fixture(String name) => jsonDecode(
      File('test/fixtures/abs/$version/$name.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    group(version, () {
      test('series in a library series list keep their books', () {
        final response = GetLibrarysSeriesResponse.fromJson(
          fixture('series_list'),
        );

        final series = response.results.first;
        expect(series, isA<SeriesBooks>());
        expect((series as SeriesBooks).books, isNotEmpty);
      });

      test('an author keeps its library id', () {
        final json = fixture('author');

        final author = Author.fromJson(json);

        expect(author.libraryId, json['libraryId']);
      });

      test('a series keeps its library id', () {
        final json = fixture('series');

        final series = Series.fromJson(json);

        expect(series.libraryId, json['libraryId']);
      });
    });
  }
}
