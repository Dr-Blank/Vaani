import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;

// bool kReleaseMode = true;

extension ObfuscateString on String {
  String obfuscate() {
    if (!kReleaseMode) {
      return this;
    }
    return 'obfuscated';
  }
}

extension ObfuscateURI on Uri {
  /// keeps everything except the base url for security reasons
  Uri obfuscate() {
    if (!kReleaseMode) {
      return this;
    }

    // do not obfuscate the local host
    if ([null, 'localhost'].contains(host)) {
      return this;
    }

    // do not obfuscate file urls
    if (scheme == 'file') {
      return this;
    }

    return replace(
      userInfo: userInfo == '' ? '' : 'userInfoObfuscated',
      host: 'hostObfuscated',
      queryParameters: queryParameters.isEmpty
          ? null
          : {
              for (final MapEntry(:key, :value) in queryParametersAll.entries)
                key: _isTokenKey(key) ? 'tokenObfuscated' : value,
            },
    );
  }
}

bool _isTokenKey(String key) => key.toLowerCase().contains('token');

extension ObfuscateRequest on http.BaseRequest {
  http.BaseRequest obfuscate() {
    if (!kReleaseMode) {
      return this;
    }
    return http.Request(method, url.obfuscate());
  }
}

extension ObfuscateResponse on http.Response {
  http.Response obfuscate() {
    if (!kReleaseMode) {
      return this;
    }
    return http.Response(
      obfuscateBody(),
      statusCode,
      headers: headers,
      request: request?.obfuscate(),
    );
  }

  String obfuscateBody() {
    if (!kReleaseMode) {
      return body;
    }
    return body
        .replaceAll(
          RegExp(
            r'(\b\w+@\w+\.\w+\b)|'
            r'(\b\d{3}-\d{3}-\d{4}\b)|'
            r'(\bhttps?://\S+\b)',
          ),
          'obfuscated',
        )
        .replaceAllMapped(
          // Matches token, accessToken, refreshToken, etc.
          RegExp(r'"(\w*token)"\s*:\s*"[^"]+"', caseSensitive: false),
          (m) => '"${m[1]}": "tokenObfuscated"',
        );
  }
}

extension ObfuscateLoginResponse on shelfsdk.LoginResponse {
  shelfsdk.LoginResponse obfuscate() {
    if (!kReleaseMode) {
      return this;
    }
    return copyWith(user: user.obfuscate());
  }
}

extension ObfuscateUser on shelfsdk.User {
  shelfsdk.User obfuscate() {
    if (!kReleaseMode) {
      return this;
    }
    return shelfsdk.User.fromJson(toJson()..['token'] = 'tokenObfuscated');
  }
}
