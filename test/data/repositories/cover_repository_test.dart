import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:backend_memory/backend_memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vaani/data/local/cover_cache.dart';
import 'package:vaani/data/local/database.dart';
import 'package:vaani/data/local/snapshot_store.dart';
import 'package:vaani/data/repositories/cover_repository.dart';
import 'package:vaani/data/repositories/item_repository.dart';
import 'package:vaani_domain/vaani_domain.dart';

import '../fakes.dart';
import '../seed.dart';

class _MemoryCoverCache implements CoverCache {
  final entries = <String, ({Uint8List bytes, DateTime storedAt})>{};

  @override
  Future<({Uint8List bytes, DateTime storedAt})?> read(String key) async =>
      entries[key];

  @override
  Future<void> write(String key, Uint8List bytes) async =>
      entries[key] = (bytes: bytes, storedAt: DateTime.now());

  @override
  Future<void> remove(String key) async => entries.remove(key);

  /// Written on demand, under a temp folder the test deletes.
  Directory? dir;

  @override
  Future<File?> file(String key) async {
    final entry = entries[key];
    if (entry == null) return null;
    dir ??= await Directory.systemTemp.createTemp('covers');
    return File('${dir!.path}/${Uri.encodeComponent(key)}')
      ..writeAsBytesSync(entry.bytes);
  }
}

void main() {
  late VaaniDatabase db;
  late SnapshotStore store;
  late MemoryBackend backend;
  late _MemoryCoverCache cache;
  late List<http.Request> requests;
  late int status;

  /// While set, requests never get an answer.
  var hang = false;

  final served = Uint8List.fromList([1, 2, 3]);
  final old = Uint8List.fromList([9]);

  setUp(() async {
    db = memoryDatabase();
    addTearDown(db.close);
    store = SnapshotStore(db, await addAccount(db));
    backend = MemoryBackend(librarySeed());
    cache = _MemoryCoverCache();
    requests = [];
    status = 200;
    hang = false;
  });

  CoverRepository repository() {
    Future<MediaBackend> source() async => backend;
    return CoverRepository(
      cache,
      source,
      ItemRepository(store, source),
      MockClient((request) async {
        requests.add(request);
        if (hang) await Completer<void>().future;
        if (backend.offline) throw http.ClientException('offline');
        return http.Response.bytes(status == 200 ? served : const [], status);
      }),
    );
  }

  /// Stores [alpha]'s detail as last updated on the server at [updatedAt].
  Future<void> cacheItem(DateTime updatedAt) async {
    final detail = await backend.items.get(alpha) as BookDetail;
    await store.put(
      SnapshotKind.item,
      alpha.value,
      detail.copyWith(book: detail.book.copyWith(updatedAt: updatedAt)),
    );
  }

  group('fileUri', () {
    tearDown(() => cache.dir?.delete(recursive: true));

    test('fetches the cover and gives a local file holding it', () async {
      final uri = await repository().fileUri(alpha);

      expect(uri?.scheme, 'file');
      expect(File.fromUri(uri!).readAsBytesSync(), served);
    });

    test('is null when the item has no cover', () async {
      status = 404;
      expect(await repository().fileUri(alpha), isNull);
    });

    test('is null offline with nothing cached, without throwing', () async {
      backend.offline = true;
      expect(await repository().fileUri(alpha), isNull);
    });

    test('does not wait long for a server that never answers', () async {
      hang = true;
      expect(
        await repository().fileUri(
          alpha,
          wait: const Duration(milliseconds: 50),
        ),
        isNull,
      );
    });
  });

  test('fetches a cover not cached yet, with auth, and keeps it', () async {
    expect(await repository().watch(alpha).toList(), [served]);

    expect(requests.single.headers['Authorization'], 'Bearer memory');
    expect(
      requests.single.url,
      backend.items.cover(alpha).resolve(backend.server.url),
    );
    expect(cache.entries[alpha.value]?.bytes, served);
  });

  test('a cached cover of an unchanged item is not fetched again', () async {
    await cacheItem(DateTime.utc(2020));
    cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));

    expect(await repository().watch(alpha).toList(), [old]);
    expect(requests, isEmpty);
  });

  test('a cached cover with no cached item is not fetched again', () async {
    cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));

    expect(await repository().watch(alpha).toList(), [old]);
    expect(requests, isEmpty);
  });

  test('a cover older than the cached item is shown, then replaced', () async {
    await cacheItem(DateTime.utc(2022));
    cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));

    expect(await repository().watch(alpha).toList(), [old, served]);
  });

  test('offline, a stale cover is kept instead of an error', () async {
    await cacheItem(DateTime.utc(2022));
    cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));
    backend.offline = true;

    expect(await repository().watch(alpha).toList(), [old]);
  });

  test('offline with nothing cached, says why', () {
    backend.offline = true;

    expect(repository().watch(alpha), emitsError(isA<NetworkException>()));
  });

  test('an item without a cover gives empty bytes, not an error', () async {
    status = 404;

    expect(await repository().watch(alpha).toList(), [Uint8List(0)]);
  });

  test(
    'after the server reports a change, the cover is fetched again',
    () async {
      cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));
      final covers = repository();

      await covers.changed(alpha);

      expect(await covers.watch(alpha).toList(), [served]);
    },
  );

  group('photo', () {
    const photo = ImageRef(path: 'api/authors/a1/image');

    test('fetches with auth and keeps it', () async {
      expect(await repository().photo(photo), served);

      expect(requests.single.headers['Authorization'], 'Bearer memory');
      expect(
        requests.single.url,
        photo.resolve(backend.server.url, width: CoverRepository.photoWidth),
      );
    });

    test('a kept photo is not fetched again, even offline', () async {
      await repository().photo(photo);
      requests.clear();
      backend.offline = true;

      expect(await repository().photo(photo), served);
      expect(requests, isEmpty);
    });

    test('does not mix with item covers', () async {
      cache.entries[alpha.value] = (bytes: old, storedAt: DateTime.utc(2021));

      expect(await repository().photo(ImageRef(path: alpha.value)), served);
    });

    test('none on the server gives empty bytes', () async {
      status = 404;

      expect(await repository().photo(photo), Uint8List(0));
    });

    test('a missing photo is not asked for again while the app runs', () async {
      final covers = repository();
      status = 404;
      await covers.photo(photo);
      requests.clear();

      expect(await covers.photo(photo), Uint8List(0));
      expect(requests, isEmpty);
    });

    test(
      'a photo missing once shows after it is added on the server',
      () async {
        status = 404;
        await repository().photo(photo);
        status = 200;

        // next launch: a new repository over the same device cache
        expect(await repository().photo(photo), served);
      },
    );
  });
}
