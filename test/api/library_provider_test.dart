import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/api/library_provider.dart';

Map<String, dynamic> _library(String id, {required bool valid}) => {
  'id': id,
  'name': id,
  'folders': [],
  'displayOrder': 1,
  'icon': 'database',
  'mediaType': 'book',
  'provider': 'audible',
  'settings': {'coverAspectRatio': 1, 'disableWatcher': false},
  'createdAt': 0,
  'lastUpdate': valid ? 0 : 'not a timestamp',
};

void main() {
  test('one unparseable library does not hide the others', () async {
    final client = MockClient(
      (request) async => http.Response(
        jsonEncode({
          'libraries': [
            _library('good-1', valid: true),
            _library('broken', valid: false),
            _library('good-2', valid: true),
          ],
        }),
        200,
      ),
    );
    final container = ProviderContainer(
      overrides: [
        authenticatedApiProvider.overrideWithValue(
          AudiobookshelfApi(
            baseUrl: Uri.parse('https://abs.test'),
            token: 't',
            client: client,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    final libraries = await container.read(librariesProvider.future);

    expect(libraries.map((l) => l.id), ['good-1', 'good-2']);
  });
}
