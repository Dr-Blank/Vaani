import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/shared/widgets/cloud_refresh_indicator.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _query = ItemQuery(libraryId: LibraryId('lib'));

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

/// Loads once, then fails every time after a refresh.
class _FailsOnRefresh extends BrowsedItems {
  static var builds = 0;

  @override
  Stream<BrowsePages> build(ItemQuery first) async* {
    if (builds++ > 0) throw const NetworkException('offline');
    yield const BrowsePages(items: [], total: 0, hasMore: false);
  }

  @override
  void refresh() => ref.invalidateSelf();

  @override
  Future<void> refreshFromServer() async {
    refresh();
    throw const NetworkException('offline');
  }
}

void main() {
  testWidgets('a pull to refresh that fails shows the error, not an '
      'uncaught error', (tester) async {
    _FailsOnRefresh.builds = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          browsedItemsProvider.overrideWith2((_) => _FailsOnRefresh()),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: BrowsedBooksView(query: _query, empty: const Text('EMPTY')),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('EMPTY'), findsOneWidget);

    await tester.fling(find.text('EMPTY'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    await tester.pump(refreshOutcomeDuration);

    expect(tester.takeException(), isNull);
  });
}
