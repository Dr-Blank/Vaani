import 'dart:convert';

import 'package:backend_abs/src/mappers/common.dart';
import 'package:backend_abs/src/mappers/sessions.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

final _urls = AbsUrls(Uri.parse('https://abs.test/sub'));
const _auth = {'Authorization': 'Bearer t0ken'};

/// The recorded play session, as ABS sends it for [playMethod] (ABS
/// numbers: 0 direct play, 2 transcode).
PlaybackSession _session(int playMethod, {String? contentUrl}) {
  final json = jsonDecode(
    fixture('2.26.0', 'play__book').readAsStringSync(),
  ) as Map<String, dynamic>;
  json['playMethod'] = playMethod;
  if (contentUrl != null) {
    for (final track in json['audioTracks'] as List) {
      (track as Map<String, dynamic>)['contentUrl'] = contentUrl;
    }
  }
  return mapPlaybackSession(
    _urls,
    abs.PlaybackSession.fromJson(json) as abs.PlaybackSessionExpanded,
    authHeaders: _auth,
  );
}

void main() {
  test('direct play tracks use the public session route, without auth', () {
    final session = _session(0);
    final track = session.tracks.single;
    expect(
      track.uri.toString(),
      'https://abs.test/sub/public/session/${session.id.value}/track/1',
    );
    expect(track.headers, isEmpty);
    expect(session.playMethod, PlayMethod.directPlay);
  });

  test('a transcode plays the HLS stream with auth headers', () {
    final session = _session(2, contentUrl: '/hls/abc/output.m3u8');
    final track = session.tracks.single;
    expect(track.uri.toString(), 'https://abs.test/sub/hls/abc/output.m3u8');
    expect(track.headers, _auth);
    expect(session.playMethod, PlayMethod.transcode);
  });

  test('the play request lets the server transcode what the player lacks', () {
    final request = playRequest(
      const PlaybackClient(
        clientName: 'Vaani',
        clientVersion: '1',
        deviceId: 'd',
        deviceName: 'Pixel of Ada',
        manufacturer: 'Google',
        model: 'Pixel 8',
        sdkVersion: '34',
        supportedMimeTypes: ['audio/mpeg'],
      ),
    ).toJson()!;
    expect(request['forceDirectPlay'], isNot(true));
    expect(request['supportedMimeTypes'], ['audio/mpeg']);
    expect(request['deviceInfo'], {
      'deviceId': 'd',
      'clientName': 'Vaani',
      'clientVersion': '1',
      'deviceName': 'Pixel of Ada',
      'manufacturer': 'Google',
      'model': 'Pixel 8',
      'sdkVersion': '34',
    });
  });
}
