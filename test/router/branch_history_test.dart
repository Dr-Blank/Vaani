import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/router/branch_history.dart';

void main() {
  late ProviderContainer container;
  BranchHistory notifier() => container.read(branchHistoryProvider.notifier);
  List<int> history() => container.read(branchHistoryProvider);

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  test('visit moves a revisited branch to the end', () {
    notifier()
      ..visit(1)
      ..visit(2)
      ..visit(1);

    expect(history(), [2, 1]);
  });

  test('back walks the visit order, then home, then leaves', () {
    notifier()
      ..visit(1)
      ..visit(3);

    expect(notifier().back(3), 1);
    expect(notifier().back(1), 0);
    expect(notifier().back(0), isNull);
  });

  test('back from home with no history leaves the app', () {
    expect(notifier().back(0), isNull);
  });

  test('canGoBackBranch blocks the pop off home or with history', () {
    expect(canGoBackBranch(const [], 0), isFalse);
    expect(canGoBackBranch(const [0], 0), isFalse);
    expect(canGoBackBranch(const [], 2), isTrue);
    expect(canGoBackBranch(const [2, 0], 0), isTrue);
  });
}
