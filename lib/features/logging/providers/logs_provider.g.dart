// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logs_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(logFilePath)
final logFilePathProvider = LogFilePathProvider._();

final class LogFilePathProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  LogFilePathProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logFilePathProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logFilePathHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return logFilePath(ref);
  }
}

String _$logFilePathHash() => r'4972f6454c9b4b775b41fcf3e8cd878af93fba8b';

/// The log file's lines, each run through the current redactor again: a line
/// may have been written before the secret in it was known.

@ProviderFor(Logs)
final logsProvider = LogsProvider._();

/// The log file's lines, each run through the current redactor again: a line
/// may have been written before the secret in it was known.
final class LogsProvider extends $AsyncNotifierProvider<Logs, List<LogRecord>> {
  /// The log file's lines, each run through the current redactor again: a line
  /// may have been written before the secret in it was known.
  LogsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'logsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logsHash();

  @$internal
  @override
  Logs create() => Logs();
}

String _$logsHash() => r'f3dc4a32261a98ea9c3c06e703470ea64c50ff46';

/// The log file's lines, each run through the current redactor again: a line
/// may have been written before the secret in it was known.

abstract class _$Logs extends $AsyncNotifier<List<LogRecord>> {
  FutureOr<List<LogRecord>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<LogRecord>>, List<LogRecord>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<LogRecord>>, List<LogRecord>>,
              AsyncValue<List<LogRecord>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
