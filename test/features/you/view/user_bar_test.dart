import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/features/you/view/you_page.dart';

void main() {
  testWidgets('long server URL and username fit a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final user = User.withSessionAndMostRecentProgress(
      id: 'u1',
      username: 'a-very-long-username-that-does-not-fit-anywhere',
      type: UserType.user,
      createdAt: DateTime(2024),
    );
    final api = AudiobookshelfApi(
      baseUrl: Uri.parse(
        'https://audiobookshelf.some-long-subdomain.example.com:13378/abs',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          meProvider.overrideWith((ref) => user),
          authenticatedApiProvider.overrideWithValue(api),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: Padding(padding: EdgeInsets.all(16), child: UserBar()),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(user.username), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
