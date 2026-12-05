import 'package:vaani_domain/vaani_domain.dart';

/// An ABS server version. A pre-release (`3.0.0-beta`) sorts before its
/// release, as in semver.
final class AbsVersion implements Comparable<AbsVersion> {
  const AbsVersion(this.major, this.minor, this.patch, [this.preRelease]);

  /// Throws [FormatException] when [text] is not `major.minor.patch[-pre]`.
  factory AbsVersion.parse(String text) {
    final match = _pattern.firstMatch(text.trim());
    if (match == null) throw FormatException('not a version', text);
    return AbsVersion(
      int.parse(match[1]!),
      int.parse(match[2]!),
      int.parse(match[3]!),
      match[4],
    );
  }

  static final _pattern = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:-([\w.]+))?$');

  final int major;
  final int minor;
  final int patch;
  final String? preRelease;

  @override
  int compareTo(AbsVersion other) {
    for (final (a, b) in [
      (major, other.major),
      (minor, other.minor),
      (patch, other.patch),
    ]) {
      if (a != b) return a.compareTo(b);
    }
    return switch ((preRelease, other.preRelease)) {
      (null, null) => 0,
      (null, _) => 1,
      (_, null) => -1,
      (final a?, final b?) => a.compareTo(b),
    };
  }

  bool operator <(AbsVersion other) => compareTo(other) < 0;

  bool operator >=(AbsVersion other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) =>
      other is AbsVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch, preRelease);

  @override
  String toString() =>
      '$major.$minor.$patch${preRelease == null ? '' : '-$preRelease'}';
}

/// Oldest ABS Vaani supports (API keys, access + refresh tokens).
const minimumAbsVersion = AbsVersion(2, 26, 0);

/// The first ABS version that has each capability. The one place that maps
/// versions to features; the app reads [Capability], never versions.
const absCapabilitySince = <Capability, AbsVersion>{
  Capability.apiKeyLogin: AbsVersion(2, 26, 0),
  Capability.refreshTokens: AbsVersion(2, 26, 0),
  Capability.collapseSeries: AbsVersion(2, 0, 0),
  Capability.batchProgressUpdate: AbsVersion(2, 0, 0),
  Capability.offlineSessionSync: AbsVersion(2, 0, 0),
  Capability.hideFromContinueListening: AbsVersion(2, 0, 0),
  Capability.ebookProgress: AbsVersion(2, 0, 0),
};

Set<Capability> absCapabilities(AbsVersion version) => {
  for (final MapEntry(key: capability, value: since)
      in absCapabilitySince.entries)
    if (version >= since) capability,
};

/// Throws [TooOldException] for servers below [minimumAbsVersion], and for
/// versions that can't be read.
AbsVersion checkAbsVersion(String? version) {
  final parsed = version == null ? null : _tryParse(version);
  if (parsed == null || parsed < minimumAbsVersion) {
    throw TooOldException(
      version: version ?? 'unknown',
      minimum: '$minimumAbsVersion',
    );
  }
  return parsed;
}

AbsVersion? _tryParse(String text) {
  try {
    return AbsVersion.parse(text);
  } on FormatException {
    return null;
  }
}
