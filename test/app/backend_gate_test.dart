import 'dart:async';

import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/backend_gate.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../data/fakes.dart';

final _account = Account(
  id: const AccountId('acc'),
  kind: BackendKind.memory,
  serverUrl: Uri.parse('memory://home'),
  userId: 'u1',
  username: 'ann',
);

void main() {
  late Completer<MediaBackend> opening;

  // The completer must be made inside the test's fake-async zone, or its
  // future never completes during pump.
  Future<void> pumpGate(WidgetTester tester, {Account? account}) {
    opening = Completer();
    return tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeAccountProvider.overrideWith((ref) => Stream.value(account)),
          backendProvider.overrideWith((ref) => opening.future),
        ],
        child: const MaterialApp(
          home: BackendGate(patience: Duration(seconds: 3), child: Text('app')),
        ),
      ),
    );
  }

  testWidgets('waits for the backend before showing the app', (tester) async {
    await pumpGate(tester, account: _account);
    await tester.pump();
    expect(find.text('app'), findsNothing);

    opening.complete(MemoryBackend(seedFor('u1')));
    await tester.pump();
    await tester.pump();

    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('shows the app at once when the backend fails, as offline', (
    tester,
  ) async {
    await pumpGate(tester, account: _account);
    await tester.pump();
    opening.completeError(const NetworkException('offline'));
    await tester.pump();
    await tester.pump();

    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('stops waiting after its patience runs out', (tester) async {
    await pumpGate(tester, account: _account);
    // The patience counts from when the account is known.
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('app'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('right after sign-in, waits although the backend failed while '
      'signed out', (tester) async {
    final accounts = StreamController<Account?>();
    addTearDown(accounts.close);
    final opening = Completer<MediaBackend>();
    final container = ProviderContainer.test(
      overrides: [
        activeAccountProvider.overrideWith((ref) => accounts.stream),
        backendProvider.overrideWith((ref) async {
          final account = await ref.watch(activeAccountProvider.future);
          if (account == null) throw const NoActiveAccountException();
          return opening.future;
        }),
      ],
    );
    // As background sync does, so the backend has failed before sign-in.
    container.listen(backendProvider, (_, _) {});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: BackendGate(child: Text('app'))),
      ),
    );
    accounts.add(null);
    await tester.pump();
    await tester.pump();
    expect(find.text('app'), findsOneWidget);

    accounts.add(_account);
    await tester.pump();
    await tester.pump();
    expect(find.text('app'), findsNothing);

    opening.complete(MemoryBackend(seedFor('u1')));
    await tester.pump();
    await tester.pump();
    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('a retry after failing offline does not bring the splash back', (
    tester,
  ) async {
    final container = ProviderContainer.test(
      overrides: [
        activeAccountProvider.overrideWith((ref) => Stream.value(_account)),
        backendProvider.overrideWith(
          (ref) => Future.error(const NetworkException('offline')),
        ),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: BackendGate(child: Text('app'))),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('app'), findsOneWidget);

    container.invalidate(backendProvider);
    await tester.pump();
    expect(find.text('app'), findsOneWidget);
    await tester.pump();
  });

  testWidgets('signed out, nothing is waited for', (tester) async {
    await pumpGate(tester);
    await tester.pump();

    expect(find.text('app'), findsOneWidget);
  });
}
