import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'account.freezed.dart';
part 'account.g.dart';

/// Who is signed in where. Holds no secrets: credentials are stored apart, so
/// renewing a token never changes an [Account].
@freezed
abstract class Account with _$Account {
  const factory Account({
    required AccountId id,
    required BackendKind kind,
    required Uri serverUrl,
    required String userId,
    required String username,
    LibraryId? activeLibraryId,

    /// Goes up on every sign-in or import, never on token renewal: a backend
    /// opened with older credentials must be reopened.
    @Default(0) int signInGeneration,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
}

/// What opening a backend depends on. Changing anything else on an account,
/// such as its library, must not reopen the backend.
typedef BackendIdentity = ({
  AccountId id,
  BackendKind kind,
  Uri serverUrl,
  int signInGeneration,
});

extension AccountIdentity on Account {
  BackendIdentity get identity => (
    id: id,
    kind: kind,
    serverUrl: serverUrl,
    signInGeneration: signInGeneration,
  );
}

/// Accounts as written to a backup file. Without credentials, each account
/// asks the user to sign in again.
@freezed
abstract class AccountsBackup with _$AccountsBackup {
  const factory AccountsBackup({
    @Default([]) List<AccountBackup> accounts,
    AccountId? activeAccountId,
  }) = _AccountsBackup;

  factory AccountsBackup.fromJson(Map<String, dynamic> json) =>
      _$AccountsBackupFromJson(json);
}

@freezed
abstract class AccountBackup with _$AccountBackup {
  const factory AccountBackup({
    required Account account,
    Credentials? credentials,
  }) = _AccountBackup;

  factory AccountBackup.fromJson(Map<String, dynamic> json) =>
      _$AccountBackupFromJson(json);
}
