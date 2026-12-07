import 'dart:io';

/// The server URL the user typed, with `https://` added when no scheme is
/// given; null when it can't be a server address.
Uri? parseServerUrl(String input) {
  var text = input.trim();
  if (text.isEmpty) return null;
  if (!hasScheme(text)) text = 'https://$text';
  final url = Uri.tryParse(text);
  if (url == null ||
      !(url.isScheme('http') || url.isScheme('https')) ||
      url.host.isEmpty) {
    return null;
  }
  return url;
}

/// Whether the user typed a scheme such as `http://` into [input].
bool hasScheme(String input) => input.contains('://');

/// Whether signing in to [url] would send the password and token unencrypted
/// past the local network: plain `http` to a host that isn't on the LAN.
bool isPlainHttpOffLan(Uri url) => url.isScheme('http') && !_isLocal(url.host);

bool _isLocal(String host) {
  final name = host.toLowerCase();
  if (name == 'localhost' ||
      !name.contains('.') && !name.contains(':') ||
      name.endsWith('.local') ||
      name.endsWith('.lan') ||
      name.endsWith('.home.arpa') ||
      name.endsWith('.internal')) {
    return true;
  }
  final ip = InternetAddress.tryParse(name);
  if (ip == null) return false;
  final b = ip.rawAddress;
  if (ip.type == InternetAddressType.IPv4) {
    return b[0] == 10 ||
        b[0] == 127 ||
        b[0] == 172 && b[1] >= 16 && b[1] < 32 ||
        b[0] == 192 && b[1] == 168 ||
        b[0] == 169 && b[1] == 254 ||
        // Carrier-grade NAT, used by Tailscale.
        b[0] == 100 && b[1] >= 64 && b[1] < 128;
  }
  return ip.isLoopback ||
      ip.isLinkLocal ||
      // Unique local addresses, fc00::/7.
      (b[0] & 0xfe) == 0xfc;
}
