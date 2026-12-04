import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';

Map<String, dynamic> _shelf(String id, List<Object> entities) => {
  'id': id,
  'label': id,
  'labelStringKey': id,
  'type': 'book',
  'entities': entities,
  'total': entities.length,
};

void main() {
  test('a broken shelf or book does not blank the home page', () async {
    final api = AudiobookshelfApi(
      baseUrl: Uri.parse('https://abs.test'),
      token: 't',
      client: MockClient(
        (request) async => http.Response(
          jsonEncode([
            _shelf('continue-listening', [
              {'id': 'li_broken', 'mediaType': 'not a type'},
            ]),
            {'id': 'broken-shelf', 'type': 'book'},
            _shelf('recently-added', []),
          ]),
          200,
        ),
      ),
    );

    final shelves = await fetchPersonalizedShelves(api, 'lib');

    expect(shelves!.map((s) => s.id), ['continue-listening', 'recently-added']);
    expect(shelves.first.entities, isEmpty);
  });
}
