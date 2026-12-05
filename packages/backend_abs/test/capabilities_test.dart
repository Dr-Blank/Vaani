import 'package:backend_abs/backend_abs.dart';
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  group('capability table', () {
    test('has a row for every capability', () {
      expect(absCapabilitySince.keys, unorderedEquals(Capability.values));
    });

    for (final MapEntry(key: capability, value: since)
        in absCapabilitySince.entries) {
      test('${capability.name} from $since', () {
        final before = since.patch > 0
            ? AbsVersion(since.major, since.minor, since.patch - 1)
            : AbsVersion(since.major, since.minor, 0, 'beta');

        expect(absCapabilities(since), contains(capability));
        expect(absCapabilities(before), isNot(contains(capability)));
      });
    }

    test('the oldest supported server has every capability', () {
      expect(absCapabilities(minimumAbsVersion), Capability.values.toSet());
    });
  });

  group('AbsVersion', () {
    test('a pre-release sorts before its release and after older releases', () {
      final beta = AbsVersion.parse('3.0.0-beta');

      expect(beta < AbsVersion.parse('3.0.0'), isTrue);
      expect(beta >= AbsVersion.parse('2.38.0'), isTrue);
    });

    test('compares numerically, not as text', () {
      expect(AbsVersion.parse('2.9.0') < AbsVersion.parse('2.26.0'), isTrue);
    });
  });

  group('checkAbsVersion', () {
    test('accepts the minimum and newer', () {
      expect(checkAbsVersion('2.26.0'), minimumAbsVersion);
      expect(checkAbsVersion('3.0.0-beta'), AbsVersion(3, 0, 0, 'beta'));
    });

    test('rejects older servers', () {
      expect(
        () => checkAbsVersion('2.25.1'),
        throwsA(
          isA<TooOldException>()
              .having((e) => e.version, 'version', '2.25.1')
              .having((e) => e.minimum, 'minimum', '2.26.0'),
        ),
      );
    });

    test('rejects a missing or unreadable version', () {
      expect(() => checkAbsVersion(null), throwsA(isA<TooOldException>()));
      expect(() => checkAbsVersion('dev'), throwsA(isA<TooOldException>()));
    });

    test('rejects a version with trailing junk', () {
      for (final version in ['2.26.0junk', '2.26.0-', '2.26.0-beta junk']) {
        expect(
          () => checkAbsVersion(version),
          throwsA(isA<TooOldException>()),
          reason: version,
        );
      }
    });
  });
}
