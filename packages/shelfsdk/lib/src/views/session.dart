import '../json/readers.dart';
import 'item.dart';

/// How a session plays. ABS sends the number.
enum PlayMethod {
  directPlay,
  directStream,
  transcode,
  local,
  unknown;

  static PlayMethod of(int? value) => switch (value) {
    0 => directPlay,
    1 => directStream,
    2 => transcode,
    3 => local,
    _ => unknown,
  };

  int get value => index;
}

/// A playback session: `POST /api/items/:id/play` (with [audioTracks]) or a
/// past session in listening history and stats.
extension type const PlaybackSession(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryItemId => _j.str('libraryItemId') ?? '';
  String? get episodeId => _j.str('episodeId');
  String? get libraryId => _j.str('libraryId');
  MediaType get mediaType =>
      _j.enumOr('mediaType', MediaType.values, MediaType.unknown);
  String get displayTitle => _j.str('displayTitle') ?? '';
  String? get displayAuthor => _j.str('displayAuthor');
  Duration get duration => _j.durationSec('duration') ?? Duration.zero;
  Duration get startTime => _j.durationSec('startTime') ?? Duration.zero;
  Duration get currentTime => _j.durationSec('currentTime') ?? Duration.zero;
  Duration get timeListening =>
      _j.durationSec('timeListening') ?? Duration.zero;
  DateTime? get startedAt => _j.dateMs('startedAt');
  DateTime? get updatedAt => _j.dateMs('updatedAt');
  PlayMethod get playMethod => PlayMethod.of(_j.int_('playMethod'));
  String? get mediaPlayer => _j.str('mediaPlayer');
  DeviceInfo? get deviceInfo => switch (_j.objOrNull('deviceInfo')) {
    final d? => DeviceInfo(d),
    null => null,
  };
  Metadata? get mediaMetadata => switch (_j.objOrNull('mediaMetadata')) {
    final m? => Metadata(m),
    null => null,
  };
  List<Chapter> get chapters => _j.list('chapters', Chapter.new);

  /// Only on a session just opened for playing.
  List<AudioTrack> get audioTracks => _j.list('audioTracks', AudioTrack.new);
  LibraryItem? get libraryItem => switch (_j.objOrNull('libraryItem')) {
    final i? => LibraryItem(i),
    null => null,
  };
  JsonMap get raw => _j;
}

extension type const DeviceInfo(JsonMap _j) {
  String? get deviceId => _j.str('deviceId');
  String? get clientName => _j.str('clientName');
  String? get clientVersion => _j.str('clientVersion');
  String? get deviceName => _j.str('deviceName');
  String? get manufacturer => _j.str('manufacturer');
  String? get model => _j.str('model');
  String? get sdkVersion => _j.str('sdkVersion');
  JsonMap get raw => _j;
}

/// `GET /api/me/listening-sessions`.
extension type const SessionsPage(JsonMap _j) {
  List<PlaybackSession> get sessions =>
      _j.list('sessions', PlaybackSession.new);
  int get total => _j.int_('total') ?? 0;
  int get page => _j.int_('page') ?? 0;
  int get itemsPerPage => _j.int_('itemsPerPage') ?? 0;
  int get numPages => _j.int_('numPages') ?? 0;
  JsonMap get raw => _j;
}

/// `GET /api/me/listening-stats`.
extension type const ListeningStats(JsonMap _j) {
  Duration get totalTime => _j.durationSec('totalTime') ?? Duration.zero;
  Duration get today => _j.durationSec('today') ?? Duration.zero;

  /// Time per day, keyed `yyyy-MM-dd` in the server's zone.
  Map<String, Duration> get days => _durations('days');

  /// Time per weekday, keyed by English day name (`Monday`).
  Map<String, Duration> get dayOfWeek => _durations('dayOfWeek');

  /// Time per item, most listened first as the server sorted them.
  List<ItemListening> get items => [
    for (final key in _j.obj('items').keys)
      ItemListening(_j.obj('items').obj(key)),
  ];
  List<PlaybackSession> get recentSessions =>
      _j.list('recentSessions', PlaybackSession.new);

  Map<String, Duration> _durations(String key) {
    final map = _j.objOrNull(key);
    if (map == null) return const {};
    return {for (final day in map.keys) day: ?map.durationSec(day)};
  }

  JsonMap get raw => _j;
}

extension type const ItemListening(JsonMap _j) {
  String get id => _j.str('id') ?? '';
  Duration get timeListening =>
      _j.durationSec('timeListening') ?? Duration.zero;
  Metadata get mediaMetadata => Metadata(_j.obj('mediaMetadata'));
  JsonMap get raw => _j;
}
