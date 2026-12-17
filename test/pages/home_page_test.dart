import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/features/home/providers/home_shelves_provider.dart';
import 'package:vaani/pages/home_page.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/shared/widgets/cloud_refresh_indicator.dart';
import 'package:vaani_domain/vaani_domain.dart';

/// Shelves on the first build; every rebuild fails, as when the account is
/// gone by the time a refresh runs.
class _FailsOnRefresh extends HomeShelves {
  static var builds = 0;
  @override
  Stream<List<Shelf>> build() => builds++ == 0
      ? Stream.value([
          // Tall enough to scroll, which pull to refresh needs.
          for (var i = 0; i < 8; i++)
            Shelf.authors(
              id: 'authors$i',
              label: 'Authors $i',
              entries: const [
                Author(id: AuthorId('a'), libraryId: LibraryId('l'), name: 'A'),
              ],
            ),
        ])
      : Stream.error(const NetworkException('offline'));

  @override
  void refresh() => ref.invalidateSelf();

  @override
  Future<void> refreshFromServer() async {
    refresh();
    throw const NetworkException('offline');
  }
}

class _NoCover extends CoverImage {
  @override
  Stream<Uint8List> build(ItemId id) => StreamController<Uint8List>().stream;
}

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

void main() {
  testWidgets('a pull to refresh that fails shows the error page, not an '
      'uncaught error', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeShelvesProvider.overrideWith(_FailsOnRefresh.new),
          coverImageProvider.overrideWith2((_) => _NoCover()),
          appSettingsProvider.overrideWith(_Settings.new),
        ],
        child: const MaterialApp(home: HomePage()),
      ),
    );
    await tester.pump();
    expect(find.text('Authors 0'), findsOneWidget);

    await tester.fling(find.text('Authors 0'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    await tester.pump(refreshOutcomeDuration);

    expect(find.text("Can't reach your server"), findsOneWidget);
  });
}
