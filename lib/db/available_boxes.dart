import 'package:flutter/foundation.dart' show immutable;
import 'package:hive_plus_secure/hive_plus_secure.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart';
import 'package:vaani/settings/models/models.dart';

@immutable
class AvailableHiveBoxes {
  const AvailableHiveBoxes._();

  /// Box for storing user preferences as [AppSettings]
  static final userPrefsBox = Hive.box<AppSettings>(name: 'userPrefs');

  /// stores the a list of [BookSettings]
  static final individualBookSettingsBox = Hive.box<BookSettings>(
    name: 'bookSettings',
  );
}
