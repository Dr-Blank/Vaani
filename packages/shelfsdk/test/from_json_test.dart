import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:test/test.dart';

int _parse(Map<String, dynamic> json) => json['n'] as int;

void main() {
  group('listFromJsonKey', () {
    final json = {
      'items': [
        {'n': 1},
        {'n': 'not an int'},
        {'n': 3},
      ],
    };

    test('skips bad items and reports them when onItemError is given', () {
      final failed = <Map<String, dynamic>>[];

      final result = listFromJsonKey(
        json,
        'items',
        _parse,
        onItemError: (itemJson, error) => failed.add(itemJson),
      );

      expect(result, [1, 3]);
      expect(failed, [
        {'n': 'not an int'},
      ]);
    });

    test('throws on a bad item without onItemError', () {
      expect(
        () => listFromJsonKey(json, 'items', _parse),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
