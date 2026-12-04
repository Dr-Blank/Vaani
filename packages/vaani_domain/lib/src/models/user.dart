import 'package:freezed_annotation/freezed_annotation.dart';

import '../ids.dart';

part 'user.freezed.dart';
part 'user.g.dart';

enum UserType { root, admin, user, guest }

@freezed
abstract class UserPermissions with _$UserPermissions {
  const factory UserPermissions({
    @Default(false) bool download,
    @Default(false) bool update,
    @Default(false) bool delete,
    @Default(false) bool upload,
    @Default(false) bool accessExplicitContent,
    @Default(true) bool accessAllLibraries,
    @Default(true) bool accessAllTags,
  }) = _UserPermissions;

  factory UserPermissions.fromJson(Map<String, dynamic> json) =>
      _$UserPermissionsFromJson(json);
}

/// The signed-in user. The id is the server's; Vaani's own key for the
/// account is [AccountId], kept by the account store.
@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String username,
    required UserType type,
    @Default(UserPermissions()) UserPermissions permissions,

    /// Only read when [UserPermissions.accessAllLibraries] is false.
    @Default([]) List<LibraryId> libraryIds,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
