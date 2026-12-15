import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  const headers = {'Authorization': 'Bearer track-secret'};

  test('a printed track or session shows no header values', () {
    final track = PlayableTrack(
      index: 0,
      uri: Uri.parse('https://abs.example.org/hls/s1/output.m3u8'),
      headers: headers,
      startOffset: Duration.zero,
      duration: const Duration(minutes: 5),
    );
    final session = PlaybackSession(
      id: const SessionId('s1'),
      itemId: const ItemId('i1'),
      tracks: [track],
      startPosition: Duration.zero,
      playMethod: PlayMethod.transcode,
    );

    for (final text in ['$track', '$session']) {
      expect(text, isNot(contains('track-secret')), reason: text);
      expect(text, contains('output.m3u8'));
    }
  });

  test('a printed download file shows no header values', () {
    final file = DownloadFile(
      uri: Uri.parse('https://abs.example.org/api/items/i1/file/2/download'),
      headers: headers,
      relativePath: 'part 1.mp3',
    );

    expect('$file', isNot(contains('track-secret')));
    expect('$file', contains('part 1.mp3'));
  });

  test('equality still covers the headers', () {
    PlayableTrack track(String token) => PlayableTrack(
      index: 0,
      uri: Uri.parse('https://abs.example.org/a.mp3'),
      headers: {'Authorization': 'Bearer $token'},
      startOffset: Duration.zero,
      duration: Duration.zero,
    );

    expect(track('a'), isNot(track('b')));
  });
}
