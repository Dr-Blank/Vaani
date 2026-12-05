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

  /// Token saved by Vaani versions before token auth. ABS 2.x still accepts
  /// it; ABS 3 does not.
  const factory Credentials.legacyToken(String token) = LegacyTokenCredentials;

  factory Credentials.fromJson(Map<String, dynamic> json) =>
      _$CredentialsFromJson(json);
}

/// Called when the backend renewed its credentials; store [credentials] in
/// place of the old ones.
typedef CredentialsChanged = void Function(Credentials credentials);
