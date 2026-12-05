import 'dart:io';

/// The recorded ABS corpus, shared with shelfsdk.
const fixtureRoot = '../shelfsdk/test/fixtures/abs';

/// `version/fixture` → why shelfsdk can't parse it yet.
const knownParseFailures = {
  '3.0.0-beta/login': 'v3 drops user.token; token auth is phase 0',
  '3.0.0-beta/authorize': 'v3 drops user.token; token auth is phase 0',
  '3.0.0-beta/me': 'v3 drops user.token; token auth is phase 0',
};

List<String> fixtureVersions() => [
  for (final dir in Directory(fixtureRoot).listSync().whereType<Directory>())
    dir.uri.pathSegments.lastWhere((s) => s.isNotEmpty),
]..sort();

/// `(name, file)` per fixture of [version], sorted by name.
List<(String, File)> fixtureFiles(String version) => [
  for (final file in Directory(
    '$fixtureRoot/$version',
  ).listSync().whereType<File>())
    if (file.path.endsWith('.json'))
      (file.uri.pathSegments.last.replaceAll('.json', ''), file),
]..sort((a, b) => a.$1.compareTo(b.$1));

File fixture(String version, String name) =>
    File('$fixtureRoot/$version/$name.json');
