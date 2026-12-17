import '../json/readers.dart';
import 'user.dart';

/// `GET /status`: what the server is and how users sign in.
extension type const ServerStatus(JsonMap _j) {
  /// `audiobookshelf` on an ABS server.
  String? get app => _j.str('app');
  String get serverVersion => _j.str('serverVersion') ?? '';
  bool get isInit => _j.bool_('isInit') ?? false;
  String? get language => _j.str('language');

  /// `local` and/or `openid`; absent on old servers, which only had `local`.
  List<String>? get authMethods =>
      _j['authMethods'] == null ? null : _j.strList('authMethods');

  String? get openIdButtonText =>
      _j.objOrNull('authFormData')?.str('authOpenIDButtonText');
  String? get loginCustomMessage =>
      _j.objOrNull('authFormData')?.str('authLoginCustomMessage');

  JsonMap get raw => _j;
}

/// `POST /login` and `POST /api/authorize`.
extension type const LoginResponse(JsonMap _j) {
  User get user => User(_j.obj('user'));
  String? get userDefaultLibraryId => _j.str('userDefaultLibraryId');
  JsonMap get raw => _j;
}
