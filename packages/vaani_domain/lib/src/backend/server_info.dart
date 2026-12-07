import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_info.freezed.dart';
part 'server_info.g.dart';

enum BackendKind { audiobookshelf, memory }

enum AuthMethod { password, oidc, apiKey }

/// Fine-grained features inside an API that some servers or versions lack.
/// The UI reads these, never version numbers.
enum Capability {
  /// Long-lived API keys as a login method.
  apiKeyLogin,

  /// Short access tokens renewed with a refresh token.
  refreshTokens,

  /// Browsing can show a series as one entry.
  collapseSeries,

  /// Several progress updates in one request.
  batchProgressUpdate,

  /// Uploading sessions listened to offline.
  offlineSessionSync,

  /// Removing an item from "continue listening" without changing progress.
  hideFromContinueListening,

  /// Reading position for ebooks.
  ebookProgress,
}

@freezed
abstract class ServerInfo with _$ServerInfo {
  const factory ServerInfo({
    required BackendKind backendKind,
    required Uri url,

    /// Semver as the server reports it.
    required String version,
    String? name,
    @Default({}) Set<AuthMethod> authMethods,

    /// Label the server's admin set for the [AuthMethod.oidc] button, such
    /// as the identity provider's name.
    String? oidcButtonText,
    @Default({}) Set<Capability> capabilities,
  }) = _ServerInfo;

  factory ServerInfo.fromJson(Map<String, dynamic> json) =>
      _$ServerInfoFromJson(json);
}
