import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:vaani/db/init.dart';

void main() {
  test('the old sign-in boxes are deleted and the others kept', () async {
    final dir = await Directory.systemTemp.createTemp('hive');
    addTearDown(() => dir.delete(recursive: true));
    final names = [
      'apiSettings',
      'audiobookShelfServer',
      'authenticatedUser',
      'userPrefs',
      'bookSettings',
    ];
    for (final name in names) {
      await File(p.join(dir.path, '$name.isar')).writeAsString('x');
      await File(p.join(dir.path, '$name.isar.lock')).writeAsString('');
    }

    await deleteRetiredBoxes(dir);

    final left = dir.listSync().map((f) => p.basename(f.path)).toSet();
    expect(left, {
      'userPrefs.isar',
      'userPrefs.isar.lock',
      'bookSettings.isar',
      'bookSettings.isar.lock',
    });
  });

  test('nothing to delete is fine', () async {
    final dir = await Directory.systemTemp.createTemp('hive');
    addTearDown(() => dir.delete(recursive: true));

    await deleteRetiredBoxes(dir);
  });
}
