import 'package:vaani_domain/vaani_domain.dart';

/// The backend of a repository's account, opened on first use. Repositories
/// call this only when they need the server, so their cached data stays
/// readable while the backend can't be opened, e.g. offline.
typedef BackendSource = Future<MediaBackend> Function();
