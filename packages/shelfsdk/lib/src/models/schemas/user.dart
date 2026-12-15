import 'package:freezed_annotation/freezed_annotation.dart';

import '../../utils/json_converters.dart';
import '../enums/user_type.dart';
import 'audio_bookmark.dart';
import 'media_progress.dart';
import 'playback_session.dart';
import 'user_permissions.dart';

part 'generated/user.freezed.dart';
part 'generated/user.g.dart';

/// See [User](https://api.audiobookshelf.org/#user)
@freezed
abstract class User with _$User {
  const User._();

  @jsonConverters
  const factory User({
    required String id,
    required String username,
    required UserType type,

    /// Legacy per-user token. ABS 3 no longer sends it.
    String? token,

    /// Sent by `/login` and `/auth/refresh` with `x-return-tokens: true`.
    String? accessToken,
    String? refreshToken,
    List<MediaProgress>? mediaProgress,
    required List<String> seriesHideFromContinueListening,
    required List<AudioBookmark> bookmarks,
    required bool isActive,
    required bool isLocked,
    DateTime? lastSeen,
    required DateTime createdAt,
    required UserPermissions permissions,
    required List<String> librariesAccessible,
  }) = _UserDefault;

  @jsonConverters
  const factory User.withSessionAndMostRecentProgress({
    required String id,
    required String username,
    required UserType type,
    PlaybackSession? session,
    MediaProgress? mostRecent,
    DateTime? lastSeen,
    required DateTime createdAt,
    List<MediaProgress>? mediaProgress,
  }) = UserWithSessionAndMostRecentProgress;

  factory User.fromJson(Map<String, dynamic> json) =>
      const UserConverter().fromJson(json);

  /// Only who the user is: the generated one would print every token.
  @override
  String toString() => 'User(id: $id, username: $username, type: $type)';

  UserVariant get variant {
    return map(
      (_) => UserVariant.base,
      withSessionAndMostRecentProgress: (_) =>
          UserVariant.withSessionAndMostRecentProgress,
    );
  }
}

enum UserVariant { base, withSessionAndMostRecentProgress }

class UserConverter implements JsonConverter<User, Map<String, dynamic>> {
  const UserConverter();

  @override
  User fromJson(Map<String, dynamic> json) {
    if (json.containsKey('runtimeType')) return _$UserFromJson(json);

    final UserVariant variant;
    if (json.containsKey('session')) {
      variant = UserVariant.withSessionAndMostRecentProgress;
    } else {
      variant = UserVariant.base;
    }

    switch (variant) {
      case UserVariant.base:
        return _UserDefault.fromJson(json);
      case UserVariant.withSessionAndMostRecentProgress:
        return UserWithSessionAndMostRecentProgress.fromJson(json);
    }
  }

  @override
  Map<String, dynamic> toJson(User object) => object.toJson();
}
