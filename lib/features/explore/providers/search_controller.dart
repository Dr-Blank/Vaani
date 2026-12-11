import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_controller.g.dart';

/// The controller for the search bar.
@Riverpod(keepAlive: true)
class GlobalSearchController extends _$GlobalSearchController {
  @override
  Raw<SearchController> build() {
    final controller = SearchController();
    // dispose the controller when the provider is disposed
    ref.onDispose(controller.dispose);
    return controller;
  }
}

/// Opens the search view with its text selected, so typing replaces the
/// last query. Does nothing when it is open already.
void openSearchView(SearchController controller) {
  if (controller.isOpen) return;
  controller.openView();
  // The view focuses its own field after it opens.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: controller.text.length,
    );
  });
}
