import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/features/item_viewer/view/hero/item_progress_bar.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  final saved = Progress(
    itemId: const ItemId('i'),
    position: const Duration(hours: 1),
    duration: const Duration(hours: 4),
    fraction: 0.25,
    lastUpdate: DateTime.utc(2026),
  );

  test('nothing saved and not in the player shows nothing', () {
    expect(
      shownProgress(
        progress: null,
        duration: const Duration(hours: 4),
        playerPosition: null,
      ),
      isNull,
    );
  });

  test('saved progress shows its fraction and the time left', () {
    expect(
      shownProgress(
        progress: saved,
        duration: const Duration(hours: 4),
        playerPosition: null,
      ),
      (fraction: 0.25, remaining: const Duration(hours: 3)),
    );
  });

  test('the player position wins while the player holds the item', () {
    expect(
      shownProgress(
        progress: saved,
        duration: const Duration(hours: 4),
        playerPosition: const Duration(hours: 2),
      ),
      (fraction: 0.5, remaining: const Duration(hours: 2)),
    );
  });

  test('an item of unknown length uses the saved length', () {
    expect(
      shownProgress(
        progress: saved,
        duration: null,
        playerPosition: const Duration(hours: 3),
      ),
      (fraction: 0.75, remaining: const Duration(hours: 1)),
    );
  });

  test('a position past the stated length leaves nothing, not negative', () {
    expect(
      shownProgress(
        progress: saved,
        duration: const Duration(hours: 4),
        playerPosition: const Duration(hours: 5),
      )?.remaining,
      Duration.zero,
    );
    expect(
      shownProgress(
        progress: saved,
        duration: const Duration(minutes: 30),
        playerPosition: null,
      )?.remaining,
      Duration.zero,
    );
  });

  test('a zero length does not divide by zero', () {
    expect(
      shownProgress(
        progress: null,
        duration: Duration.zero,
        playerPosition: Duration.zero,
      ),
      (fraction: 0.0, remaining: Duration.zero),
    );
  });
}
