import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:test/test.dart';

import '../models/schemas/json/library_item_json.dart' as library_item;

void main() {
  group('LibrariesService.getPersonalized', () {
    Map<String, dynamic> shelf(String id, List<Object> entities) => {
      'id': id,
      'label': id,
      'labelStringKey': id,
      'type': 'book',
      'entities': entities,
      'total': entities.length,
    };

    final badItem = {...library_item.bookJson, 'mediaType': 'not a type'};

    AudiobookshelfApi apiReturning(Object body) => AudiobookshelfApi(
      baseUrl: Uri.https('abs.example.com'),
      token: 't',
      client: MockClient(
        (request) async => http.Response(
          jsonEncode(body),
          200,
          headers: {'Content-Type': 'application/json'},
        ),
      ),
    );

    test('with onItemError, skips bad items and bad shelves', () async {
      final api = apiReturning([
        shelf('mixed', [library_item.bookJson, badItem]),
        {'id': 'broken-shelf', 'type': 'book'},
        shelf('good', [library_item.bookJson]),
      ]);
      final failed = <Object?>[];

      final shelves = await api.libraries.getPersonalized(
        libraryId: 'lib',
        onItemError: (json, error) => failed.add(json['id']),
      );

      expect(shelves!.map((s) => s.id), ['mixed', 'good']);
      expect(shelves.map((s) => s.entities.length), [1, 1]);
      expect(failed, [library_item.bookJson['id'], 'broken-shelf']);
    });

    test('without onItemError, one bad item fails the whole call', () async {
      final api = apiReturning([
        shelf('mixed', [library_item.bookJson, badItem]),
      ]);

      expect(
        api.libraries.getPersonalized(libraryId: 'lib'),
        throwsArgumentError,
      );
    });
  });
}
