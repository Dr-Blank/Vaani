import '../json/readers.dart';

enum UserType { root, admin, user, guest, unknown }

/// A user: `GET /api/me`, or `user` in a login reply.
extension type const User(JsonMap _j) {
  String get id => _j.id('id');
  String get username => _j.str('username') ?? '';
  UserType get type => _j.enumOr('type', UserType.values, UserType.unknown);
  bool get isActive => _j.bool_('isActive') ?? true;
  bool get isLocked => _j.bool_('isLocked') ?? false;

  /// Only in login replies with `x-return-tokens`.
  String? get accessToken => _j.str('accessToken');
  String? get refreshToken => _j.str('refreshToken');

  /// The old non-expiring token; still sent by 2.x servers.
  String? get legacyToken => _j.str('token');

  /// Missing on minified users.
  UserPermissions? get permissions => switch (_j.objOrNull('permissions')) {
    final p? => UserPermissions(p),
    null => null,
  };
  List<String> get librariesAccessible => _j.strList('librariesAccessible');
  List<MediaProgress> get mediaProgress =>
      _j.list('mediaProgress', MediaProgress.new);
  List<AudioBookmark> get bookmarks => _j.list('bookmarks', AudioBookmark.new);

  JsonMap get raw => _j;
}

extension type const UserPermissions(JsonMap _j) {
  bool get download => _j.bool_('download') ?? false;
  bool get update => _j.bool_('update') ?? false;
  bool get delete => _j.bool_('delete') ?? false;
  bool get upload => _j.bool_('upload') ?? false;
  bool get accessExplicitContent => _j.bool_('accessExplicitContent') ?? false;
  bool get accessAllLibraries => _j.bool_('accessAllLibraries') ?? false;
  bool get accessAllTags => _j.bool_('accessAllTags') ?? false;
  JsonMap get raw => _j;
}

/// How far a user got in a book or episode.
extension type const MediaProgress(JsonMap _j) {
  String get id => _j.id('id');
  String get libraryItemId => _j.str('libraryItemId') ?? '';
  String? get episodeId => _j.str('episodeId');
  Duration get duration => _j.durationSec('duration') ?? Duration.zero;
  Duration get currentTime => _j.durationSec('currentTime') ?? Duration.zero;

  /// 0–1.
  double get progress => _j.double_('progress') ?? 0;
  bool get isFinished => _j.bool_('isFinished') ?? false;
  bool get hideFromContinueListening =>
      _j.bool_('hideFromContinueListening') ?? false;
  String? get ebookLocation => _j.str('ebookLocation');
  double? get ebookProgress => _j.double_('ebookProgress');
  DateTime? get lastUpdate => _j.dateMs('lastUpdate');
  DateTime? get startedAt => _j.dateMs('startedAt');
  DateTime? get finishedAt => _j.dateMs('finishedAt');
  JsonMap get raw => _j;
}

extension type const AudioBookmark(JsonMap _j) {
  String get libraryItemId => _j.str('libraryItemId') ?? '';
  String get title => _j.str('title') ?? '';
  Duration get time => _j.durationSec('time') ?? Duration.zero;
  DateTime? get createdAt => _j.dateMs('createdAt');
  JsonMap get raw => _j;
}
