import 'dart:convert';

import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

// Checks the JSON choices made in this package (id encoding, union keys,
// generic and int-keyed fields), not the generators themselves.

Map<String, dynamic> viaString(Map<String, dynamic> json) =>
    jsonDecode(jsonEncode(json)) as Map<String, dynamic>;

void main() {
  test('ids are stored as plain strings', () {
    final json = viaString(progress.toJson());
    expect(json['itemId'], 'li_1');
    expect(json['episodeId'], 'ep_1');
    expect(Progress.fromJson(json).itemId, const ItemId('li_1'));
  });

  test('ItemSummary comes back as the same kind', () {
    for (final item in <ItemSummary>[book, podcast]) {
      final back = ItemSummary.fromJson(viaString(item.toJson()));
      expect(back.runtimeType, item.runtimeType);
      expect(back, item);
    }
  });

  test('ItemDetail comes back as the same kind', () {
    final details = <ItemDetail>[
      ItemDetail.book(book: book, chapters: const [chapter]),
      ItemDetail.podcast(podcast: podcast, episodes: [episode]),
    ];
    for (final detail in details) {
      final back = ItemDetail.fromJson(viaString(detail.toJson()));
      expect(back.runtimeType, detail.runtimeType);
      expect(back, detail);
    }
  });

  test('each Shelf kind comes back as the same kind', () {
    final shelves = <Shelf>[
      Shelf.items(id: 'i', label: 'Items', entries: [book]),
      Shelf.series(id: 's', label: 'Series', entries: [seriesDetail]),
      Shelf.authors(id: 'a', label: 'Authors', entries: [author]),
      Shelf.episodes(
        id: 'e',
        label: 'Episodes',
        entries: [EpisodeEntry(podcast: podcast, episode: episode)],
      ),
      const Shelf.narrators(
        id: 'n',
        label: 'Narrators',
        entries: [Narrator(name: 'N')],
      ),
    ];
    for (final shelf in shelves) {
      final back = Shelf.fromJson(viaString(shelf.toJson()));
      expect(back.runtimeType, shelf.runtimeType);
      expect(back, shelf);
    }
  });

  test('each ItemFilter comes back as the same filter', () {
    const filters = <ItemFilter>[
      ItemFilter.author(AuthorRef(id: AuthorId('au_1'), name: 'A')),
      ItemFilter.series(SeriesRef(id: SeriesId('se_1'), name: 'S')),
      ItemFilter.narrator('N'),
      ItemFilter.genre('G'),
      ItemFilter.tag('T'),
      ItemFilter.language('en'),
      ItemFilter.publisher('P'),
      ItemFilter.progress(ProgressState.inProgress),
      ItemFilter.issues(),
    ];
    for (final filter in filters) {
      expect(ItemFilter.fromJson(viaString(filter.toJson())), filter);
    }
  });

  test('Paged decodes its items with the given factory', () {
    final page = Paged<ItemSummary>(
      items: [book, podcast],
      page: 1,
      limit: 2,
      total: 9,
    );
    final back = Paged<ItemSummary>.fromJson(
      viaString(page.toJson((v) => v.toJson())),
      (json) => ItemSummary.fromJson(json! as Map<String, dynamic>),
    );
    expect(back, page);
  });

  test('ListeningStats keeps int weekday keys', () {
    const stats = ListeningStats(
      totalTime: Duration(hours: 1),
      dayOfWeek: {4: Duration(hours: 1)},
    );
    expect(ListeningStats.fromJson(viaString(stats.toJson())), stats);
  });
}
