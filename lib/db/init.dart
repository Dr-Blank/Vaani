import 'dart:io';

import 'package:hive_plus_secure/hive_plus_secure.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:vaani/main.dart';
import 'package:vaani/settings/constants.dart';

import 'register_models.dart';

// does the initial setup of the storage
Future initStorage() async {
  final dir = await getApplicationDocumentsDirectory();

  // use vaani as the directory for hive
  final storageDir = Directory(p.join(dir.path, AppMetadata.appNameLowerCase));
  await storageDir.create(recursive: true);

  Hive.defaultDirectory = storageDir.path;
  appLogger.config('Hive storage directory init: ${Hive.defaultDirectory}');

  await deleteRetiredBoxes(storageDir);
  await registerModels();
}

/// Boxes of the old sign-in. Accounts now live in the encrypted database
/// and old sign-ins are not carried over, so these only hold servers,
/// usernames and tokens unencrypted.
const retiredBoxes = [
  'apiSettings',
  'audiobookShelfServer',
  'authenticatedUser',
];

/// Deletes the files of [retiredBoxes] from [dir].
Future<void> deleteRetiredBoxes(Directory dir) async {
  for (final name in retiredBoxes) {
    for (final suffix in ['.isar', '.isar.lock']) {
      final file = File(p.join(dir.path, '$name$suffix'));
      if (await file.exists()) await file.delete();
    }
  }
}
