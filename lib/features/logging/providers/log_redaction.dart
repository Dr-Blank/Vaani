import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/logging/core/log_redactor.dart';
import 'package:vaani/features/logging/core/logger.dart' as logger;

part 'log_redaction.g.dart';

/// The filter every log line passes through.
@Riverpod(keepAlive: true)
LogRedactor logRedactor(Ref ref) => logger.logRedactor;

/// Keeps [logRedactorProvider] hiding every stored account and its current
/// tokens. Listen to it from the app root.
@Riverpod(keepAlive: true)
void logRedaction(Ref ref) {
  final redactor = ref.watch(logRedactorProvider);
  ref.listen(allAccountsProvider, (_, next) {
    if (next.value case final accounts?) redactor.addAccounts(accounts);
  }, fireImmediately: true);
  final secrets = ref
      .watch(accountRepositoryProvider)
      .watchSecrets()
      .listen(redactor.addSecrets);
  ref.onDispose(secrets.cancel);
}
