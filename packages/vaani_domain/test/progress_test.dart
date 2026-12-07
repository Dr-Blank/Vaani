import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  const item = ItemId('i');
  final t0 = DateTime.utc(2026, 12, 1);
  final t1 = t0.add(const Duration(hours: 1));

  Progress played(
    Duration position, {
    Duration duration = const Duration(hours: 1),
    DateTime? at,
    Progress? previous,
  }) => Progress.played(
    itemId: item,
    position: position,
    duration: duration,
    at: at ?? t1,
    previous: previous,
  );

  test('fraction is the share of the book played, at most 1', () {
    expect(played(const Duration(minutes: 15)).fraction, 0.25);
    expect(played(const Duration(hours: 2)).fraction, 1);
    expect(played(Duration.zero, duration: Duration.zero).fraction, 0);
  });

  test('reaching the end finishes the item at that time', () {
    final done = played(const Duration(hours: 1));

    expect(done.isFinished, true);
    expect(done.finishedAt, t1);
    expect(done.lastUpdate, t1);
  });

  test('an unknown duration never finishes the item', () {
    expect(
      played(const Duration(hours: 1), duration: Duration.zero).isFinished,
      false,
    );
  });

  test('a finished item stays finished, with its first finish time', () {
    final finished = played(const Duration(hours: 1), at: t0);

    final again = played(const Duration(minutes: 5), previous: finished);

    expect(again.isFinished, true);
    expect(again.finishedAt, t0);
  });

  test('keeps the ebook position', () {
    final previous = played(Duration.zero)
        .copyWith(ebookLocation: 'epubcfi(/6/2)', ebookProgress: 0.4);

    final next = played(const Duration(minutes: 1), previous: previous);

    expect((next.ebookLocation, next.ebookProgress), ('epubcfi(/6/2)', 0.4));
  });

  test('a hidden item comes back once the position moves', () {
    final hidden = played(const Duration(minutes: 5))
        .copyWith(hideFromContinueListening: true);

    expect(
      played(
        const Duration(minutes: 5),
        previous: hidden,
      ).hideFromContinueListening,
      true,
    );
    expect(
      played(
        const Duration(minutes: 6),
        previous: hidden,
      ).hideFromContinueListening,
      false,
    );
  });
}
