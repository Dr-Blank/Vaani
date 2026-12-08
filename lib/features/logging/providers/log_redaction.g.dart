// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_redaction.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The filter every log line passes through.

@ProviderFor(logRedactor)
final logRedactorProvider = LogRedactorProvider._();

/// The filter every log line passes through.

final class LogRedactorProvider
    extends $FunctionalProvider<LogRedactor, LogRedactor, LogRedactor>
    with $Provider<LogRedactor> {
  /// The filter every log line passes through.
  LogRedactorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logRedactorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logRedactorHash();

  @$internal
  @override
  $ProviderElement<LogRedactor> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LogRedactor create(Ref ref) {
    return logRedactor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogRedactor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogRedactor>(value),
    );
  }
}

String _$logRedactorHash() => r'deeb1de36bc37e329d4041fe0411bf982e219232';

/// Keeps [logRedactorProvider] hiding every stored account and its current
/// tokens. Listen to it from the app root.

@ProviderFor(logRedaction)
final logRedactionProvider = LogRedactionProvider._();

/// Keeps [logRedactorProvider] hiding every stored account and its current
/// tokens. Listen to it from the app root.

final class LogRedactionProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Keeps [logRedactorProvider] hiding every stored account and its current
  /// tokens. Listen to it from the app root.
  LogRedactionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logRedactionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logRedactionHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return logRedaction(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$logRedactionHash() => r'bc2b7c425f45b65bc360fff94e0d082a9ae31347';
