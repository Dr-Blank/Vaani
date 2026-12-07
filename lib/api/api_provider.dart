// provider to provide the api instance

import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/app/legacy_api.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani_domain/vaani_domain.dart' show LibraryId;
import 'package:vaani/db/cache_manager.dart';
import 'package:vaani/models/error_response.dart';
import 'package:vaani/shared/extensions/obfuscation.dart';

part 'api_provider.g.dart';

// TODO: workaround for https://github.com/rrousselGit/riverpod/issues/3718
typedef ResponseErrorHandler = void Function(
  Response response, [
  Object? error,
]);

final _logger = Logger('api_provider');

/// The signed-in shelfsdk client of the active account; throws when signed
/// out.
@Riverpod(keepAlive: true)
AudiobookshelfApi authenticatedApi(Ref ref) => ref.watch(legacyApiProvider);

/// fetch the personalized view
@riverpod
class PersonalizedView extends _$PersonalizedView {
  @override
  Stream<List<Shelf>> build() async* {
    final api = ref.watch(authenticatedApiProvider);
    final userId = ref.watch(
      activeAccountProvider.select((a) => a.value?.userId),
    );
    if (userId == null) {
      _logger.warning('no active user');
      yield [];
      return;
    }
    final libraryId = ref.watch(activeLibraryProvider)?.value;
    if (libraryId == null) {
      // set it to default user library by logging in and getting the library id
      final login = await ref.read(loginProvider.future);
      if (login == null) {
        _logger.shout('failed to login, not building personalized view');
        yield [];
        return;
      }
      if (login.userDefaultLibraryId case final id?) {
        // Choosing the library rebuilds this view, so it stays loading
        // until then rather than showing home empty.
        await ref.read(activeLibraryProvider.notifier).choose(LibraryId(id));
        return;
      }
      yield [];
      return;
    }
    // try to find in cache
    final key = 'personalizedView:${libraryId + userId}';
    final cachedRes =
        await apiResponseCacheManager.getFileFromMemory(key) ??
        await apiResponseCacheManager.getFileFromCache(key);
    if (cachedRes != null) {
      _logger.fine('reading from cache: $cachedRes for key: $key');
      try {
        final resJson = jsonDecode(await cachedRes.file.readAsString()) as List;
        final res = [
          for (final item in resJson)
            Shelf.fromJson(item as Map<String, dynamic>),
        ];
        _logger.fine('successfully read from cache key: $key');
        yield res;
      } catch (e) {
        _logger.warning('error reading from cache: $e\n$cachedRes');
      }
    }

    // ! exaggerated delay
    // await Future.delayed(const Duration(seconds: 2));
    final res = await fetchPersonalizedShelves(api, libraryId);
    // debugPrint('personalizedView: ${res!.map((e) => e).toSet()}');
    // save to cache
    if (res != null) {
      final newFile = await apiResponseCacheManager.putFile(
        key,
        utf8.encode(jsonEncode(res)),
        fileExtension: 'json',
        key: key,
      );
      _logger.fine('writing to cache: $newFile');
      yield res;
    } else {
      _logger.warning('failed to fetch personalized view');
      yield [];
    }
  }

  // method to force refresh the view and ignore the cache
  Future<void> forceRefresh() async {
    // clear the cache
    // TODO: find a better way to clear the cache for only personalized view key
    return apiResponseCacheManager.emptyCache();
  }
}

/// Home shelves; a shelf or entry that fails to parse is logged and dropped.
Future<List<Shelf>?> fetchPersonalizedShelves(
  AudiobookshelfApi api,
  String libraryId,
) {
  return api.libraries.getPersonalized(
    libraryId: libraryId,
    onItemError: (json, error) => _logger.warning(
      'Skipping shelf entry ${json['id']}: failed to parse',
      error,
    ),
  );
}

/// fetch continue listening audiobooks
@riverpod
FutureOr<GetUserSessionsResponse> fetchContinueListening(Ref ref) async {
  final api = ref.watch(authenticatedApiProvider);
  final res = await api.me.getSessions();
  // debugPrint(
  //   'fetchContinueListening: ${res.sessions.map((e) => e.libraryItemId).toSet()}',
  // );
  return res!;
}

@riverpod
FutureOr<User> me(Ref ref) async {
  final api = ref.watch(authenticatedApiProvider);
  final errorResponseHandler = ErrorResponseHandler();
  final res = await api.me.getUser(
    responseErrorHandler: errorResponseHandler.storeError,
  );
  if (res == null) {
    _logger.severe(
      'me failed, got response: ${errorResponseHandler.response.obfuscate()}',
    );
    throw StateError('me failed');
  }
  return res;
}

@riverpod
FutureOr<LoginResponse?> login(Ref ref) async {
  final api = ref.watch(authenticatedApiProvider);
  var errorResponseHandler = ErrorResponseHandler();
  _logger.fine('logging in with authenticated api');
  final res = await api.misc.authorize(
    responseErrorHandler: errorResponseHandler.storeError,
  );
  if (res == null) {
    _logger.severe(
      'login failed, got response: ${errorResponseHandler.response.obfuscate()}',
    );
    return null;
  }
  _logger.fine('login response: ${res.obfuscate()}');
  return res;
}
