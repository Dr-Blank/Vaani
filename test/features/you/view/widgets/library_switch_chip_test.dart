import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' show Library;
import 'package:vaani/features/you/view/widgets/library_switch_chip.dart';
import 'package:vaani/settings/api_settings_provider.dart';
import 'package:vaani/settings/models/api_settings.dart' as model;

class _FakeApiSettings extends ApiSettings {
  _FakeApiSettings(this.value);
  final model.ApiSettings value;

  @override
  model.ApiSettings build() => value;
}

void main() {
  Future<void> pumpChip(
    WidgetTester tester, {
    required List<Library> libraries,
    String? activeLibraryId,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          apiSettingsProvider.overrideWith(
            () => _FakeApiSettings(
              model.ApiSettings(activeLibraryId: activeLibraryId),
            ),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(body: LibrarySwitchChip(libraries: libraries)),
        ),
      ),
    );
  }

  testWidgets('active library missing from server still shows the chip', (
    tester,
  ) async {
    await pumpChip(
      tester,
      libraries: [_library('lib-on-this-server')],
      activeLibraryId: 'lib-from-another-server',
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Change Library'), findsOneWidget);
  });

  testWidgets('no libraries shows a disabled chip', (tester) async {
    await pumpChip(tester, libraries: []);

    expect(tester.takeException(), isNull);
    final chip = tester.widget<ActionChip>(find.byType(ActionChip));
    expect(chip.onPressed, isNull);
  });
}

Library _library(String id) => Library.fromJson({
  'id': id,
  'name': id,
  'folders': [],
  'displayOrder': 1,
  'icon': 'database',
  'mediaType': 'book',
  'provider': 'audible',
  'settings': <String, dynamic>{
    'coverAspectRatio': 1,
    'disableWatcher': false,
    'skipMatchingMediaWithAsin': false,
    'skipMatchingMediaWithIsbn': false,
  },
  'createdAt': 0,
  'lastUpdate': 0,
});
