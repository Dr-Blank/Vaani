import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

import 'fixtures.dart';

typedef Json = Map<String, dynamic>;

/// Decoders for every name in [persisted].
final decoders = <String, Object Function(Json)>{
  'ServerInfo': ServerInfo.fromJson,
  'User': User.fromJson,
  'Library': Library.fromJson,
  'LibraryFilterValues': LibraryFilterValues.fromJson,
  'Progress': Progress.fromJson,
  'BookDetail': ItemDetail.fromJson,
  'PodcastDetail': ItemDetail.fromJson,
  'AuthorDetail': AuthorDetail.fromJson,
  'Collection': Collection.fromJson,
  'Playlist': Playlist.fromJson,
  'Bookmark': Bookmark.fromJson,
  'Shelf': Shelf.fromJson,
  'SearchResults': SearchResults.fromJson,
  'PlaybackSession': PlaybackSession.fromJson,
  'DownloadFile': DownloadFile.fromJson,
  'ListeningStats': ListeningStats.fromJson,
  'PlaybackClient': PlaybackClient.fromJson,
  'TokenCredentials': Credentials.fromJson,
  'ApiKeyCredentials': Credentials.fromJson,
};

Json encode(Object model) =>
    jsonDecode(jsonEncode((model as dynamic).toJson())) as Json;

/// Every key and value in [saved] must still be in [actual]. New keys in
/// [actual] are fine: they are fields added since the snapshot was written.
void expectKeeps(Object? actual, Object? saved, String path) {
  if (saved is Map) {
    expect(actual, isA<Map>(), reason: path);
    for (final MapEntry(:key, :value) in saved.entries) {
      expect((actual as Map).containsKey(key), true, reason: '$path.$key gone');
      expectKeeps(actual[key], value, '$path.$key');
    }
  } else if (saved is List) {
    expect(actual, isA<List>(), reason: path);
    expect((actual as List).length, saved.length, reason: path);
    for (var i = 0; i < saved.length; i++) {
      expectKeeps(actual[i], saved[i], '$path[$i]');
    }
  } else {
    expect(actual, saved, reason: path);
  }
}

// Catches format changes to persisted models. While Vaani is in beta a
// breaking change is allowed: update v1.json with it, no migration.
void main() {
  final saved =
      jsonDecode(File('test/snapshots/v1.json').readAsStringSync()) as Json;

  test('every persisted model has a decoder and a saved snapshot', () {
    expect(decoders.keys.toSet(), persisted.keys.toSet());
    expect(saved.keys.toSet(), containsAll(persisted.keys));
  });

  for (final MapEntry(:key, :value) in saved.entries) {
    test('$key from v1 still decodes and keeps every value', () {
      final model = decoders[key]!(value as Json);
      expectKeeps(encode(model), value, key);
    });
  }

  test('current encoding matches v1 for every field v1 has', () {
    for (final MapEntry(:key, :value) in persisted.entries) {
      expectKeeps(encode(value), saved[key], key);
    }
  });
}
