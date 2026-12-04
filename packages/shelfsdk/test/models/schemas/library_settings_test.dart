import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:test/test.dart';

import 'json/library_settings_json.dart';

void main() {
  group(
    'LibrarySettings',
    tags: ['has_dependencies', 'depends_on_CronExpression'],
    () {
      late LibrarySettings sut;

      setUp(() {
        sut = librarySettings;
      });

      test('fromJson', () {
        expect(sut, LibrarySettings.fromJson(json));
      });

      test('toJson', () {
        expect(sut.toJson(), json);
      });

      test('fromJson on podcast library without book-only fields', () {
        final settings = LibrarySettings.fromJson({
          'coverAspectRatio': 1,
          'disableWatcher': false,
          'autoScanCronExpression': null,
          'podcastSearchRegion': 'us',
          'markAsFinishedPercentComplete': null,
          'markAsFinishedTimeRemaining': 10,
        });

        expect(settings.skipMatchingMediaWithAsin, isFalse);
        expect(settings.skipMatchingMediaWithIsbn, isFalse);
      });
    },
  );
}
