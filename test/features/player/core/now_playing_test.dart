import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/features/player/core/audiobook_player.dart';
import 'package:vaani_domain/vaani_domain.dart';

const _min = Duration(minutes: 1);

PlayableTrack _track(int index, int startMin, int lengthMin) => PlayableTrack(
  index: index,
  uri: Uri.parse('file:///part$index.mp3'),
  startOffset: _min * startMin,
  duration: _min * lengthMin,
);

NowPlaying _playing({
  List<Chapter> chapters = const [],
  String? subtitle,
  String? year,
}) => NowPlaying(
  item: BookDetail(
    book: BookSummary(
      id: const ItemId('b'),
      libraryId: const LibraryId('l'),
      title: 'Dune',
      subtitle: subtitle,
      authors: const [
        AuthorRef(name: 'Frank'),
        AuthorRef(name: 'Brian'),
      ],
      narrators: const ['Simon'],
      series: const [SeriesRef(name: 'Dune', sequence: '1')],
      duration: _min * 30,
    ),
    publishedYear: year,
  ),
  session: PlaybackSession(
    id: const SessionId('s'),
    itemId: const ItemId('b'),
    tracks: const [],
    chapters: chapters,
    startPosition: Duration.zero,
    playMethod: PlayMethod.local,
  ),
);

void main() {
  group('playableRun', () {
    final parts = [_track(1, 0, 10), _track(2, 10, 10), _track(3, 20, 10)];

    test('all parts back to back play as one run, in order', () {
      expect(playableRun([parts[2], parts[0], parts[1]], Duration.zero), parts);
    });

    test('a missing part splits the run; the one holding start plays', () {
      final withGap = [parts[0], parts[2]];
      expect(playableRun(withGap, _min * 5), [parts[0]]);
      expect(playableRun(withGap, _min * 25), [parts[2]]);
    });

    test('a start inside the gap plays the run after it', () {
      expect(playableRun([parts[0], parts[2]], _min * 15), [parts[2]]);
    });

    test('nothing to play gives an empty run', () {
      expect(playableRun(const [], Duration.zero), isEmpty);
    });
  });

  group('locateInRun', () {
    final run = [_track(1, 20, 10), _track(2, 30, 10)];

    test('finds the track and the offset in it', () {
      expect(locateInRun(run, _min * 35), (index: 1, offset: _min * 5));
    });

    test('before the run starts at its first track', () {
      expect(locateInRun(run, _min * 5), (index: 0, offset: Duration.zero));
    });

    test('after the run stops at its end', () {
      expect(locateInRun(run, _min * 50), (index: 1, offset: _min * 10));
    });

    test('in a small gap between tracks starts the next one', () {
      final gapped = [
        _track(1, 0, 10),
        PlayableTrack(
          index: 2,
          uri: Uri.parse('file:///part2.mp3'),
          startOffset: _min * 10 + const Duration(milliseconds: 300),
          duration: _min * 10,
        ),
      ];
      expect(
        locateInRun(gapped, _min * 10 + const Duration(milliseconds: 100)),
        (index: 1, offset: Duration.zero),
      );
    });
  });

  group('seekTarget', () {
    final run = [_track(1, 20, 10), _track(2, 30, 10)];

    test('without a track, the position is within the whole item', () {
      expect(seekTarget(run, _min * 35), (index: 1, offset: _min * 5));
    });

    test('with a track, as skipping to the next one asks, the position is '
        'within that track', () {
      expect(seekTarget(run, Duration.zero, index: 1), (
        index: 1,
        offset: Duration.zero,
      ));
    });
  });

  group('chapterAt', () {
    final chapters = [
      const Chapter(index: 0, start: Duration.zero, end: _min, title: 'A'),
      Chapter(index: 1, start: _min, end: _min * 2, title: 'B'),
    ];

    test('the chapter holding the position', () {
      expect(_playing(chapters: chapters).chapterAt(_min), chapters[1]);
    });

    test('past the end is the last chapter', () {
      expect(_playing(chapters: chapters).chapterAt(_min * 9), chapters[1]);
    });

    test('in a gap between chapters is the one before it', () {
      final gapped = [
        const Chapter(index: 0, start: Duration.zero, end: _min, title: 'A'),
        Chapter(index: 1, start: _min * 2, end: _min * 3, title: 'B'),
        Chapter(index: 2, start: _min * 4, end: _min * 5, title: 'C'),
      ];
      final at = _playing(chapters: gapped).chapterAt;
      expect(at(_min * 3 + const Duration(seconds: 30)), gapped[1]);
    });

    test('none without chapters', () {
      expect(_playing().chapterAt(_min), isNull);
    });
  });

  test('notification titles fill in what the item knows', () {
    final playing = _playing(subtitle: 'Book One', year: '1965');
    expect(
      r'$bookTitle by $author ($narrator)'.formatNotificationTitle(playing),
      'Dune by Frank, Brian (Simon)',
    );
    expect(
      r'$series · $subtitle · $year · $unknown'.formatNotificationTitle(
        playing,
      ),
      r'Dune #1 · Book One · 1965 · $unknown',
    );
  });
}
