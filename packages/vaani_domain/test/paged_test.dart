import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  test('with a total, more pages exist until the total is reached', () {
    expect(
      const Paged(items: [1, 2], page: 0, limit: 2, total: 3).hasMore,
      true,
    );
    expect(const Paged(items: [3], page: 1, limit: 2, total: 3).hasMore, false);
    expect(
      const Paged(items: [3, 4], page: 1, limit: 2, total: 4).hasMore,
      false,
    );
  });

  test('without a total, a full page means there may be more', () {
    expect(const Paged(items: [1, 2], page: 0, limit: 2).hasMore, true);
    expect(const Paged(items: [1], page: 0, limit: 2).hasMore, false);
  });
}
