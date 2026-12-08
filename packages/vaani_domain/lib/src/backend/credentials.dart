import 'package:freezed_annotation/freezed_annotation.dart';

part 'credentials.freezed.dart';
part 'credentials.g.dart';

/// What a backend signs in with. The app stores it per account and hands it
/// back when it opens the backend again.
@freezed
sealed class Credentials with _$Credentials {
  /// Short-lived access token renewed with [refreshToken]
  /// ([Capability.refreshTokens]). The backend renews both; it reports the new
  /// pair through [CredentialsChanged].
  const factory Credentials.tokens({
    required String accessToken,
    required String refreshToken,
  }) = TokenCredentials;

  /// Long-lived key made on the server. Can't be renewed.
  const factory Credentials.apiKey(String key) = ApiKeyCredentials;

  factory Credentials.fromJson(Map<String, dynamic> json) =>
      _$CredentialsFromJson(json);

  const Credentials._();

  /// Every value here that must stay out of logs and screens.
  List<String> get secrets => switch (this) {
    TokenCredentials(:final accessToken, :final refreshToken) => [
      accessToken,
      refreshToken,
    ],
    ApiKeyCredentials(:final key) => [key],
  };

  // Error messages and logs print credentials with their surrounding objects.
  @override
  String toString() => switch (this) {
    TokenCredentials() => 'Credentials.tokens(<hidden>)',
    ApiKeyCredentials() => 'Credentials.apiKey(<hidden>)',
  };
}

/// Called when the backend renewed its credentials; store [credentials] in
/// place of the old ones.
typedef CredentialsChanged = void Function(Credentials credentials);
