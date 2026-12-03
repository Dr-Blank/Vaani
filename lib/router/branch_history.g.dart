// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_history.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Order in which bottom-nav branches were visited, most recent last, so back
/// can return to the previous tab before leaving the app.

@ProviderFor(BranchHistory)
final branchHistoryProvider = BranchHistoryProvider._();

/// Order in which bottom-nav branches were visited, most recent last, so back
/// can return to the previous tab before leaving the app.
final class BranchHistoryProvider
    extends $NotifierProvider<BranchHistory, List<int>> {
  /// Order in which bottom-nav branches were visited, most recent last, so back
  /// can return to the previous tab before leaving the app.
  BranchHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'branchHistoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$branchHistoryHash();

  @$internal
  @override
  BranchHistory create() => BranchHistory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<int>>(value),
    );
  }
}

String _$branchHistoryHash() => r'f0681edb360a46098f239af6d53750b57f189b14';

/// Order in which bottom-nav branches were visited, most recent last, so back
/// can return to the previous tab before leaving the app.

abstract class _$BranchHistory extends $Notifier<List<int>> {
  List<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<int>, List<int>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<int>, List<int>>,
              List<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
