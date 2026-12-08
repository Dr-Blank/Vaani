import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/providers/log_redaction.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';

void main() {
  late FakeDescriptor descriptor;
  late ProviderContainer container;
  late LogRedactor redactor;

  setUp(() {
    final db = memoryDatabase();
    addTearDown(db.close);
    descriptor = FakeDescriptor();
    redactor = LogRedactor(hideIdentity: true);
    container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        backendRegistryProvider.overrideWithValue(
          BackendRegistry([descriptor]),
        ),
        logRedactorProvider.overrideWithValue(redactor),
      ],
    );
    container
      ..listen(logRedactionProvider, (_, _) {})
      ..listen(activeAccountProvider, (_, _) {});
  });

  Future<void> signIn(String userId, String host) async {
    descriptor.userId = userId;
    await container
        .read(accountRepositoryProvider)
        .signIn(
          BackendKind.memory,
          Uri.parse('memory://$host'),
          username: 'name-$userId',
          password: 'secret',
        );
    await pumpEventQueue();
  }

  test('an account added after startup is hidden too', () async {
    await signIn('u1', 'first.example');
    await signIn('u2', 'second.example');

    expect(
      redactor.redact(
        'name-u1 on first.example, name-u2 on second.example '
        'with access-name-u2',
      ),
      '<user-1> on <host-1>, <user-2> on <host-2> with <token>',
    );
  });

  test('renewed tokens are hidden', () async {
    await signIn('u1', 'first.example');
    await container.read(backendProvider.future);

    descriptor.lastOnCredentialsChanged!(
      const Credentials.apiKey('renewed-secret-key'),
    );
    await pumpEventQueue();

    expect(redactor.redact('key renewed-secret-key'), 'key <token>');
  });
}
