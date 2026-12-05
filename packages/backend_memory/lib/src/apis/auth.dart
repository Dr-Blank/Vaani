part of '../memory_backend.dart';

final class _Auth implements AuthApi {
  _Auth(this._b);
  final MemoryBackend _b;

  @override
  User get currentUser => _b._user;

  @override
  Future<User> refreshUser() => _b._call(() => _b._user);

  @override
  Future<Map<String, String>> requestHeaders() =>
      _b._call(() => const {'Authorization': 'Bearer memory'});

  @override
  Future<void> logout() => _b._call(() => _b._signedOut = true);
}

final class _Events implements EventsApi {
  _Events(this._b);
  final MemoryBackend _b;

  @override
  Stream<BackendEvent> get events => _b._events.stream;
}

final class _Admin implements AdminApi {
  _Admin(this._b);
  final MemoryBackend _b;

  @override
  Future<void> scanLibrary(LibraryId library) => _b._call(() {
    _b._needAdmin();
    _b._library(library);
  });
}
