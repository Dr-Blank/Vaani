import 'dart:io';

import 'package:test/test.dart';

// Recorded fixtures are public. Guards against a scrub rule missing a case.
void main() {
  final files = Directory('test/fixtures/abs')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'))
      .toList();

  test('fixtures exist', () => expect(files, isNotEmpty));

  final forbidden = {
    'a JWT': RegExp(r'eyJ[\w-]+\.'),
    'an email address': RegExp(r'[\w.+-]+@[\w-]+\.[\w.]+'),
    'a private IP address': RegExp(
      r'\b(10|127|192\.168|172\.(1[6-9]|2\d|3[01]))\.\d+\.\d+(\.\d+)?\b',
    ),
  };
  for (final file in files) {
    test(file.path, () {
      final text = file.readAsStringSync();
      for (final MapEntry(:key, :value) in forbidden.entries) {
        expect(value.hasMatch(text), false, reason: 'contains $key');
      }
    });
  }
}
