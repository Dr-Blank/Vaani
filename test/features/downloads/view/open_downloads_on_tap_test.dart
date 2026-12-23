import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/view/downloads_page.dart';
import 'package:vaani/features/downloads/view/open_downloads_on_tap.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/features/player/providers/currently_playing_provider.dart';
import 'package:vaani/features/player/providers/player_form.dart';
import 'package:vaani/router/router.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani/settings/view/app_settings_page.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

void main() {
  late FakeFetcher fetcher;
  late GoRouter router;

  setUp(() => fetcher = FakeFetcher());

  Future<void> boot(WidgetTester tester, {bool signedIn = true}) async {
    router = MyAppRouter(initialLocation: Routes.settings.localPath).config;
    final account = Account(
      id: const AccountId('a'),
      kind: BackendKind.memory,
      serverUrl: Uri.parse('memory://a'),
      userId: 'a',
      username: 'a',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fileFetcherProvider.overrideWithValue(fetcher),
          activeAccountProvider.overrideWith(
            (ref) => Stream.value(signedIn ? account : null),
          ),
          downloadsProvider.overrideWith((ref) => Stream.value(const [])),
          appSettingsProvider.overrideWith(_Settings.new),
          currentLibraryProvider.overrideWith((ref) async => null),
          nowPlayingProvider.overrideWithValue(null),
          isPlayerActiveProvider.overrideWithValue(false),
        ],
        child: OpenDownloadsOnTap(
          router: router,
          child: MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a tap opens Downloads, and back returns', (tester) async {
    await boot(tester);
    expect(find.byType(DownloadsPage), findsNothing);

    fetcher.taps.add(null);
    await tester.pumpAndSettle();
    expect(find.byType(DownloadsPage), findsOneWidget);

    router.pop();
    await tester.pumpAndSettle();
    expect(find.byType(DownloadsPage), findsNothing);
    expect(find.byType(AppSettingsPage), findsOneWidget);
  });

  testWidgets('a tap that started the app opens Downloads', (tester) async {
    fetcher.taps.add(null);
    await boot(tester);

    expect(find.byType(DownloadsPage), findsOneWidget);
  });

  testWidgets('a tap on the Downloads page does not open it again', (
    tester,
  ) async {
    await boot(tester);
    for (var i = 0; i < 2; i++) {
      fetcher.taps.add(null);
      await tester.pumpAndSettle();
    }

    router.pop();
    await tester.pumpAndSettle();
    expect(find.byType(DownloadsPage), findsNothing);
  });

  testWidgets('signed out, a tap opens nothing', (tester) async {
    await boot(tester, signedIn: false);
    fetcher.taps.add(null);
    await tester.pumpAndSettle();

    expect(find.byType(DownloadsPage), findsNothing);
  });
}
