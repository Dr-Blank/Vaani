/// A server address as the root its paths resolve against: ends in `/`, so
/// a reverse-proxy subpath (`https://host/abs/`) is kept, and has no query or
/// fragment. User info stays: the HTTP client sends it as basic auth.
Uri serverRoot(Uri server) => Uri(
  scheme: server.scheme,
  userInfo: server.userInfo.isEmpty ? null : server.userInfo,
  host: server.host,
  port: server.hasPort ? server.port : null,
  path: server.path.endsWith('/') ? server.path : '${server.path}/',
);

/// [path] (with or without a leading `/`) under [server]'s root.
Uri resolveOnServer(Uri server, String path, [Map<String, String>? query]) {
  final url = serverRoot(server)
      .resolve(path.startsWith('/') ? path.substring(1) : path);
  return query == null || query.isEmpty
      ? url
      : url.replace(queryParameters: {...url.queryParameters, ...query});
}
