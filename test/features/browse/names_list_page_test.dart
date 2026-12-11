import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/features/browse/providers/browse_providers.dart';
import 'package:vaani/features/browse/view/browsed_books.dart' show FilterKind;
import 'package:vaani/features/browse/view/names_list_page.dart';
import 'package:vaani/shared/widgets/skeleton.dart';
import 'package:vaani_domain/vaani_domain.dart';

class _NoLibrary extends ActiveFilterValues {
  @override
  Stream<LibraryFilterValues?> build() => Stream.value(null);
}

void main() {
  testWidgets('with no library chosen it says so, not loads forever', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [activeFilterValuesProvider.overrideWith(_NoLibrary.new)],
        child: const MaterialApp(home: NamesListPage(kind: FilterKind.genre)),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(SkeletonRow), findsNothing);
    expect(find.text('No library chosen'), findsOneWidget);
  });
}
