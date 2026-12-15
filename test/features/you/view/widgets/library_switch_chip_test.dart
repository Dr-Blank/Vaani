import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/library_browser/providers/libraries_provider.dart';
import 'package:vaani/features/you/view/widgets/library_switch_chip.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show Library, LibraryId, MediaKind, NetworkException;

class _FakeActiveLibrary extends ActiveLibrary {
  _FakeActiveLibrary(this.value);
  final LibraryId? value;

  final chosen = <LibraryId?>[];

  @override
  LibraryId? build() => value;

  @override
  Future<void> choose(LibraryId? library) async => chosen.add(library);
}

void main() {
  Future<void> pumpChip(
    WidgetTester tester, {
    required List<Library> libraries,
    String? activeLibraryId,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeLibraryProvider.overrideWith(
            () => _FakeActiveLibrary(
              activeLibraryId == null ? null : LibraryId(activeLibraryId),
            ),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(body: LibrarySwitchChip(libraries: libraries)),
        ),
      ),
    );
  }

  testWidgets('active library missing from server still shows the chip', (
    tester,
  ) async {
    await pumpChip(
      tester,
      libraries: [_library('lib-on-this-server')],
      activeLibraryId: 'lib-from-another-server',
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Change Library'), findsOneWidget);
  });

  testWidgets('no libraries shows a disabled chip', (tester) async {
    await pumpChip(tester, libraries: []);

    expect(tester.takeException(), isNull);
    final chip = tester.widget<ActionChip>(find.byType(ActionChip));
    expect(chip.onPressed, isNull);
  });

  group('switcher', () {
    late _FakeActiveLibrary active;
    late _FakeLibraries libraries;

    Future<void> openSwitcher(
      WidgetTester tester,
      Stream<List<Library>> Function() list,
    ) async {
      active = _FakeActiveLibrary(const LibraryId('books'));
      libraries = _FakeLibraries(list);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeLibraryProvider.overrideWith(() => active),
            librariesProvider.overrideWith(() => libraries),
          ],
          child: MaterialApp(
            home: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () => showLibrarySwitcher(context, ref),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    testWidgets('choosing a library makes it active and closes', (
      tester,
    ) async {
      await openSwitcher(
        tester,
        () => Stream.value([_library('books'), _library('pods')]),
      );

      await tester.tap(find.text('pods'));
      await tester.pumpAndSettle();

      expect(active.chosen, [const LibraryId('pods')]);
      expect(find.byType(LibrarySwitcher), findsNothing);
    });

    testWidgets('Refresh asks again and stays open', (tester) async {
      await openSwitcher(tester, () => Stream.value([_library('books')]));

      await tester.tap(find.text('Refresh'));
      await tester.pumpAndSettle();

      expect(libraries.refreshes, 1);
      expect(find.byType(LibrarySwitcher), findsOneWidget);
    });

    testWidgets('a failed load says so and offers Retry', (tester) async {
      await openSwitcher(
        tester,
        () => Stream.error(
          const NetworkException('https://abs.example.org unreachable'),
        ),
      );

      expect(
        find.text("Error loading libraries: Can't reach your server"),
        findsOneWidget,
      );
      expect(find.textContaining('abs.example.org'), findsNothing);
      await tester.tap(find.text('Retry'));

      expect(libraries.refreshes, 1);
    });
  });

  testWidgets('the error chip says the plain cause, not the error', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LibrariesErrorChip(
            error: NetworkException('https://abs.example.org unreachable'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Error Loading Libs'));
    await tester.pump();

    expect(
      find.text("Failed to load libraries: Can't reach your server"),
      findsOneWidget,
    );
    expect(find.textContaining('abs.example.org'), findsNothing);
  });
}

class _FakeLibraries extends Libraries {
  _FakeLibraries(this._list);
  final Stream<List<Library>> Function() _list;
  int refreshes = 0;

  @override
  Stream<List<Library>> build() => _list();

  @override
  void refresh() => refreshes++;
}

Library _library(String id) => Library(
  id: LibraryId(id),
  name: id,
  mediaKind: MediaKind.book,
  icon: 'database',
);
