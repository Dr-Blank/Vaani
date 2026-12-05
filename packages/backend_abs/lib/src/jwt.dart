import 'dart:convert';

/// The `exp` claim of a JWT, or null when [token] is not a JWT or has none
/// (API keys may never expire).
DateTime? jwtExpiry(String token) {
  final parts = token.split('.');
  if (parts.length != 3) return null;
  try {
    final payload = json.decode(
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
    );
    if (payload case {'exp': final num exp}) {
      return DateTime.fromMillisecondsSinceEpoch(
        (exp * 1000).toInt(),
        isUtc: true,
      );
    }
  } on FormatException {
    return null;
  }
  return null;
}
