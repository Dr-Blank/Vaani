import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/backend_registry.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani/data/repositories/account_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'providers.g.dart';

/// Opened at startup (`openVaaniDatabase`) and passed in as an override.
@Riverpod(keepAlive: true)
VaaniDatabase vaaniDatabase(Ref ref) =>
    throw UnimplementedError('override vaaniDatabaseProvider at startup');

@Riverpod(keepAlive: true)
BackendRegistry backendRegistry(Ref ref) =>
    BackendRegistry(const [AbsDescriptor()]);

@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) => AccountRepository(
  ref.watch(vaaniDatabaseProvider),
  ref.watch(backendRegistryProvider),
);

/// Who is signed in where, without credentials; null when signed out.
@Riverpod(keepAlive: true)
Stream<Account?> activeAccount(Ref ref) =>
    ref.watch(accountRepositoryProvider).watchActive();

/// The backend of the active account. Rebuilt only when the account, its
/// kind or its server URL change: renewed tokens are stored without a
/// rebuild, so requests in flight survive a refresh; the same goes for the
/// active library. Throws
/// [NoActiveAccountException] when signed out and [SignInRequiredException]
/// when the account has no credentials.
@Riverpod(keepAlive: true, retry: retryBackend)
Future<MediaBackend> backend(Ref ref) async {
  final identity = await ref.watch(
    activeAccountProvider.selectAsync((account) => account?.identity),
  );
  if (identity == null) throw const NoActiveAccountException();
  final backend = await ref.read(accountRepositoryProvider).open(identity.id);
  if (!ref.mounted) {
    unawaited(backend.close());
    return backend;
  }
  ref.onDispose(backend.close);
  return backend;
}

/// Retries opening only while the server may come back; being signed out or
/// refused won't change by trying again.
Duration? retryBackend(int retryCount, Object error) => switch (error) {
  NetworkException() || ServerException() when retryCount < 10 => Duration(
    milliseconds: 200 * (1 << retryCount.clamp(0, 5)),
  ),
  _ => null,
};
