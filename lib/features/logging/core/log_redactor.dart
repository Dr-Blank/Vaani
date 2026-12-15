import 'package:vaani/data/models/account.dart';

/// Hides secrets and, with [hideIdentity], who the user is and which server
/// they use, from log text. Logs are shared in bug reports.
///
/// Values of known accounts become numbered tags (`<host-1>`, `<user-1>`) so
/// a log still tells accounts apart. A number stays with its value for the
/// whole run, even after the account is gone.
class LogRedactor {
  LogRedactor({required this.hideIdentity});

  /// Whether server addresses, usernames, user ids and emails are hidden.
  /// Secrets are hidden either way.
  final bool hideIdentity;

  static const token = '<token>';

  final _hosts = <String, String>{};
  final _users = <String, String>{};
  final _secrets = <String>{};
  RegExp? _identityPattern;
  RegExp? _secretPattern;

  /// Starts hiding the server, username and user id of each of [accounts].
  void addAccounts(Iterable<Account> accounts) {
    for (final account in accounts) {
      _addHost(account.serverUrl);
      final user = _users[account.userId.toLowerCase()] ??=
          '<user-${++_userCount}>';
      if (account.username.length >= _minUsernameLength) {
        _users.putIfAbsent(account.username.toLowerCase(), () => user);
      }
    }
    _identityPattern = _literals(_hosts.keys.followedBy(_users.keys));
  }

  var _userCount = 0;

  /// Starts hiding the address of a server not signed into yet.
  void addServer(Uri url) {
    _addHost(url);
    _identityPattern = _literals(_hosts.keys.followedBy(_users.keys));
  }

  /// Starts hiding [secrets], such as tokens renewed since the last call.
  void addSecrets(Iterable<String> secrets) {
    final before = _secrets.length;
    _secrets.addAll(secrets.where((s) => s.length >= _minSecretLength));
    if (_secrets.length != before) {
      _secretPattern = _literals(_secrets, bounded: false);
    }
  }

  void _addHost(Uri url) {
    if (url.host.isEmpty) return;
    _hosts.putIfAbsent(
      url.host.toLowerCase(),
      () => '<host-${_hosts.length + 1}>',
    );
  }

  String redact(String text) {
    var out = text;
    if (_secretPattern case final pattern?) {
      out = out.replaceAll(pattern, token);
    }
    for (final (pattern, replace) in _secretShapes) {
      out = out.replaceAllMapped(pattern, replace);
    }
    if (!hideIdentity) return out;
    out = out.replaceAll(_email, '<email>');
    if (_identityPattern case final pattern?) {
      out = out.replaceAllMapped(
        pattern,
        (m) => _hosts[m[0]!.toLowerCase()] ?? _users[m[0]!.toLowerCase()]!,
      );
    }
    return out.replaceAllMapped(_urlHost, (m) {
      final host = m[3]!;
      if (m[1]!.toLowerCase() == 'vaani' || _localHosts.contains(host)) {
        return m[0]!;
      }
      return '${m[1]}://${m[2] ?? ''}<host>';
    });
  }

  /// Shorter usernames are common words, and say little about who it is.
  static const _minUsernameLength = 3;
  static const _minSecretLength = 8;

  /// One pass over all [values], longest first so a value inside another
  /// can't split it. [bounded] values match only as whole words, never
  /// inside a tag already put in.
  static RegExp? _literals(Iterable<String> values, {bool bounded = true}) {
    if (values.isEmpty) return null;
    final sorted = values.toList()..sort((a, b) => b.length - a.length);
    final alternation = sorted.map(RegExp.escape).join('|');
    return RegExp(
      bounded ? '(?<![\\w<])(?:$alternation)(?![\\w>])' : alternation,
      caseSensitive: !bounded,
    );
  }

  static const _secretKey = r'[\w-]*(?:token|api[-_]?key|password|secret)';

  /// Query keys whose values are secrets. OpenID `state` and the PKCE
  /// values are single-use, but bind a sign-in until it completes.
  static const _secretQueryKey =
      r'(?:\w*token|api_?key|code|code_verifier|code_challenge|state'
      r'|password|secret)';

  static final _secretShapes = <(RegExp, String Function(Match))>[
    // JWTs: ABS access, refresh and API key tokens.
    (RegExp(r'eyJ[\w-]+\.[\w-]+\.[\w-]+'), (_) => token),
    // Socket.io sign-in frame.
    (RegExp(r'(\["auth",\s*")[^"]*"'), (m) => '${m[1]}$token"'),
    // JSON, also escaped inside an error message (`\"token\":\"…\"`).
    (
      RegExp(
        '(\\\\?")($_secretKey)\\\\?"(\\s*:\\s*)\\\\?"(?:[^"\\\\]|\\\\(?!"))*'
        '\\\\?"',
        caseSensitive: false,
      ),
      (m) => '${m[1]}${m[2]}${m[1]}${m[3]}${m[1]}$token${m[1]}',
    ),
    (
      RegExp(
        '(%22$_secretKey%22%3A%22)(?:(?!%22)[^\\s"])*',
        caseSensitive: false,
      ),
      (m) => '${m[1]}$token',
    ),
    (
      RegExp('([?&]$_secretQueryKey=)[^&\\s#"]+', caseSensitive: false),
      (m) => '${m[1]}$token',
    ),
    // A URL inside another URL's query.
    (
      RegExp(
        '((?:%3F|%26)$_secretQueryKey%3D)(?:(?!%26)[^&\\s#"])+',
        caseSensitive: false,
      ),
      (m) => '${m[1]}$token',
    ),
    (
      RegExp(r'\b(Bearer\s+)[^\s"]+', caseSensitive: false),
      (m) => '${m[1]}$token',
    ),
    (
      RegExp(
        r'\b(Authorization\s*:\s*Basic\s+)[^\s",}]+',
        caseSensitive: false,
      ),
      (m) => '${m[1]}$token',
    ),
    // Headers, also as a printed map (`{x-api-key: …}`).
    (
      RegExp(
        r'\b((?:x-)?api[-_]?key\s*[:=]\s*)[^\s,;}&"]+',
        caseSensitive: false,
      ),
      (m) => '${m[1]}$token',
    ),
    (
      RegExp(r'\b((?:set-)?cookie\s*:\s*)[^\n}]+', caseSensitive: false),
      (m) => '${m[1]}$token',
    ),
    // The ABS session cookie, also from a printed `Cookie`.
    (RegExp(r'\b(connect\.sid=)[^;\s,")]+'), (m) => '${m[1]}$token'),
    // Session ids that open a stream without a token.
    (RegExp(r'(/public/session/|/hls/)[^/\s?#"]+'), (m) => '${m[1]}<session>'),
    // User info in a URL, such as `user:password@`, the password possibly
    // holding a raw `@` or `/`: up to the last `@` before the host.
    (
      RegExp(
        r'''(\w://)[^:/\s<>"@]+:[^\s<>"]*?@(?=[^/\s@<>"']+(?:[/:?#\s"']|$))''',
      ),
      (m) => '${m[1]}$token@',
    ),
    (RegExp(r'(\w://)[^@/\s<>"]+@'), (m) => '${m[1]}$token@'),
  ];

  static final _email = RegExp(r'[\w.+-]+@(?:[\w-]+\.)+[a-zA-Z]{2,}\b');

  /// A URL's scheme and host, an IPv6 host whole with its brackets. User
  /// info was already hidden.
  static final _urlHost = RegExp(
    r'\b([a-zA-Z][\w+.-]*)://(<token>@)?(\[[^\]\s]*\]|[^/\s:?#<>"\x27]+)',
  );

  static const _localHosts = {'localhost', '127.0.0.1', '[::1]'};
}
