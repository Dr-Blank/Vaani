import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:vaani/settings/constants.dart';

final imageCacheManager = _cacheManager(
  'image_cache',
  stalePeriod: const Duration(days: 365 * 10),
);

final apiResponseCacheManager = _cacheManager(
  'api_response_cache',
  stalePeriod: const Duration(days: 7),
);

CacheManager _cacheManager(String name, {required Duration stalePeriod}) {
  final key = '${AppMetadata.appNameLowerCase}_$name';
  return CacheManager(
    Config(
      key,
      stalePeriod: stalePeriod,
      // Without a name every repo writes `null.json` and they race on it.
      repo: JsonCacheInfoRepository(databaseName: key),
      maxNrOfCacheObjects: 1000,
    ),
  );
}
