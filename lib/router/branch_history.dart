import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'branch_history.g.dart';

/// Order in which bottom-nav branches were visited, most recent last, so back
/// can return to the previous tab before leaving the app.
@Riverpod(keepAlive: true)
class BranchHistory extends _$BranchHistory {
  @override
  List<int> build() => const [];

  void visit(int index) => state = [...state.where((i) => i != index), index];

  /// Drops the current branch and returns the one to go back to, or null when
  /// back should leave the app.
  int? back(int currentIndex) {
    if (state.isNotEmpty) state = state.sublist(0, state.length - 1);
    if (state.isNotEmpty) return state.last;
    return currentIndex != 0 ? 0 : null;
  }
}

/// Whether back on the shell should switch branch instead of leaving the app.
bool canGoBackBranch(List<int> history, int currentIndex) =>
    history.length > 1 || currentIndex != 0;
