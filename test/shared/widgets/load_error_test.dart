import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani/shared/widgets/load_error.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  test('names the cause a listener can act on', () {
    expect(
      describeLoadError(const NetworkException('offline')).title,
      "Can't reach your server",
    );
    expect(
      describeLoadError(const ConnectionRefusedException('refused')).title,
      "Can't reach your server",
    );
    expect(
      describeLoadError(const UnauthorizedException()).title,
      'Signed out',
    );
    expect(
      describeLoadError(const NoLibrariesException()).title,
      'No libraries on this server',
    );
    expect(describeLoadError(StateError('boom')).title, 'Something went wrong');
  });

  testWidgets('Try again retries and extra actions are shown beside it', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoadError(
            error: const NetworkException('offline'),
            onRetry: () => retries++,
            actions: [
              OutlinedButton(onPressed: () {}, child: const Text('Accounts')),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Try again'));

    expect(retries, 1);
    expect(find.text('Accounts'), findsOneWidget);
    // Exception text stays out of the page.
    expect(find.textContaining('offline'), findsNothing);
  });
}
