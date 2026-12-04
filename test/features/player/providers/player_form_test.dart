import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/features/player/providers/player_form.dart';

void main() {
  test('playerHeight starts minimized and follows every new height', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final heights = <double>[];
    container.listen(
      playerHeightProvider,
      (_, next) => heights.add(next),
      fireImmediately: true,
    );

    for (final h in [100.0, 200.0, 300.0]) {
      container.read(playerHeightProvider.notifier).setHeight(h);
    }

    expect(heights, [playerMinHeight, 100.0, 200.0, 300.0]);
  });
}
