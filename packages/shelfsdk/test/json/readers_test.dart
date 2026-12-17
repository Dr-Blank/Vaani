import 'package:shelfsdk/shelfsdk.dart';
import 'package:test/test.dart';

enum Kind { book, podcast, unknown }

void main() {
  late List<DriftEvent> events;

  setUp(() {
    events = [];
    JsonDrift.reporter = events.add;
  });
  tearDown(() => JsonDrift.reporter = JsonDrift.logDrift);

  JsonMap j(Map<String, Object?> m) => Map<String, Object?>.of(m);

  group('str', () {
    test('present', () => expect(j({'a': 'x'}).str('a'), 'x'));
    test('missing and null are silent', () {
      expect(j({}).str('a'), isNull);
      expect(j({'a': null}).str('a'), isNull);
      expect(events, isEmpty);
    });
    test('wrong type gives null and reports', () {
      expect(j({'a': 3}).str('a'), isNull);
      expect(events.single.key, 'a');
      expect(events.single.expected, 'String');
      expect(events.single.actual, 3);
    });
  });

  group('int_', () {
    test('int, whole double, numeric string', () {
      expect(j({'a': 4}).int_('a'), 4);
      expect(j({'a': 4.0}).int_('a'), 4);
      expect(j({'a': ' 12 '}).int_('a'), 12);
      expect(events, isEmpty);
    });
    test('fraction is truncated', () => expect(j({'a': 4.7}).int_('a'), 4));
    test('missing and null are silent', () {
      expect(j({}).int_('a'), isNull);
      expect(j({'a': null}).int_('a'), isNull);
      expect(events, isEmpty);
    });
    test('wrong type reports', () {
      expect(j({'a': 'abc'}).int_('a'), isNull);
      expect(j({'a': true}).int_('a'), isNull);
      expect(events, hasLength(2));
    });
  });

  group('double_', () {
    test('number and numeric string', () {
      expect(j({'a': 2}).double_('a'), 2.0);
      expect(j({'a': '2.5'}).double_('a'), 2.5);
    });
    test('missing silent, wrong type reports', () {
      expect(j({}).double_('a'), isNull);
      expect(
        j({
          'a': [1],
        }).double_('a'),
        isNull,
      );
      expect(events, hasLength(1));
    });
  });

  group('bool_', () {
    test('bools, 0/1 and their strings', () {
      expect(j({'a': true}).bool_('a'), isTrue);
      expect(j({'a': 1}).bool_('a'), isTrue);
      expect(j({'a': '1'}).bool_('a'), isTrue);
      expect(j({'a': 'true'}).bool_('a'), isTrue);
      expect(j({'a': 0}).bool_('a'), isFalse);
      expect(j({'a': 'false'}).bool_('a'), isFalse);
      expect(events, isEmpty);
    });
    test('missing silent, other values report', () {
      expect(j({'a': null}).bool_('a'), isNull);
      expect(j({'a': 2}).bool_('a'), isNull);
      expect(j({'a': 'yes'}).bool_('a'), isNull);
      expect(events, hasLength(2));
    });
  });

  test('dateMs reads epoch ms as number or string', () {
    final t = DateTime.fromMillisecondsSinceEpoch(1700000000000);
    expect(j({'a': 1700000000000}).dateMs('a'), t);
    expect(j({'a': '1700000000000'}).dateMs('a'), t);
    expect(j({}).dateMs('a'), isNull);
    expect(j({'a': 'soon'}).dateMs('a'), isNull);
    expect(events, hasLength(1));
  });

  group('dateLoose', () {
    test('epoch ms, ISO, RSS and a bare year', () {
      expect(
        j({'a': 1700000000000}).dateLoose('a'),
        DateTime.fromMillisecondsSinceEpoch(1700000000000),
      );
      expect(
        j({'a': '2024-01-02T03:04:05Z'}).dateLoose('a'),
        DateTime.utc(2024, 1, 2, 3, 4, 5),
      );
      expect(
        j({'a': 'Tue, 2 Jan 2024 10:00:00 +0100'}).dateLoose('a'),
        DateTime.utc(2024, 1, 2, 9),
      );
      expect(j({'a': '2019'}).dateLoose('a'), DateTime(2019));
      expect(events, isEmpty);
    });
    test('missing and blank are silent, unreadable text reports', () {
      expect(j({}).dateLoose('a'), isNull);
      expect(j({'a': '  '}).dateLoose('a'), isNull);
      expect(events, isEmpty);
      expect(j({'a': 'someday'}).dateLoose('a'), isNull);
      expect(j({'a': true}).dateLoose('a'), isNull);
      expect(events, hasLength(2));
    });
  });

  test('durationSec keeps fractions to the microsecond', () {
    expect(
      j({'a': 1.5}).durationSec('a'),
      const Duration(seconds: 1, milliseconds: 500),
    );
    expect(j({'a': 3}).durationSec('a'), const Duration(seconds: 3));
    expect(j({}).durationSec('a'), isNull);
  });

  group('obj', () {
    test('present nested object', () {
      expect(
        j({
          'm': {'x': 'y'},
        }).obj('m').str('x'),
        'y',
      );
    });
    test('missing is reported and reads as empty', () {
      final m = j({}).obj('m');
      expect(m, isEmpty);
      expect(events.single.expected, 'object');
    });
    test('drift inside reports the full path', () {
      final root = j({
        'media': {
          'metadata': {'title': 5},
        },
      }).at('item');
      root.obj('media').obj('metadata').str('title');
      expect(events.single.location, 'item.media.metadata.title');
    });
  });

  group('objOrNull', () {
    test('missing and null are silent', () {
      expect(j({}).objOrNull('m'), isNull);
      expect(j({'m': null}).objOrNull('m'), isNull);
      expect(events, isEmpty);
    });
    test('wrong type reports', () {
      expect(j({'m': 'x'}).objOrNull('m'), isNull);
      expect(events, hasLength(1));
    });
  });

  group('list', () {
    String readId(JsonMap e) => e.id('id');

    test('reads each object', () {
      expect(
        j({
          'l': [
            {'id': 'a'},
            {'id': 'b'},
          ],
        }).list('l', readId),
        ['a', 'b'],
      );
    });
    test('missing and null give an empty list silently', () {
      expect(j({}).list('l', readId), isEmpty);
      expect(j({'l': null}).list('l', readId), isEmpty);
      expect(events, isEmpty);
    });
    test('skips and reports non-objects and entries without id', () {
      final ids = j({
        'l': [
          {'id': 'a'},
          'junk',
          {'name': 'no id'},
          {'id': 'b'},
        ],
      }).at('root').list('l', readId);
      expect(ids, ['a', 'b']);
      expect(events.map((e) => e.location), ['root.l[1]', 'root.l[2]']);
    });
    test('entries know their path', () {
      j({
        'l': [
          {'id': 'a', 'n': 1},
        ],
      }).at('r').list('l', (e) => e.str('n'));
      expect(events.single.location, 'r.l[0].n');
    });
    test('wrong type reports', () {
      expect(j({'l': 'x'}).list('l', readId), isEmpty);
      expect(events, hasLength(1));
    });
  });

  test('strList skips and reports non-strings', () {
    expect(
      j({
        'l': ['a', 1, 'b'],
      }).strList('l'),
      ['a', 'b'],
    );
    expect(events.single.key, 'l[1]');
    expect(j({}).strList('l'), isEmpty);
  });

  group('enumOr', () {
    test('known value', () {
      expect(
        j({'k': 'podcast'}).enumOr('k', Kind.values, Kind.unknown),
        Kind.podcast,
      );
    });
    test('missing gives fallback silently', () {
      expect(j({}).enumOr('k', Kind.values, Kind.unknown), Kind.unknown);
      expect(events, isEmpty);
    });
    test('unknown value gives fallback and reports', () {
      expect(
        j({'k': 'ebook'}).enumOr('k', Kind.values, Kind.unknown),
        Kind.unknown,
      );
      expect(events.single.expected, 'Kind');
    });
  });

  group('id', () {
    test('string or number', () {
      expect(j({'id': 'li_1'}).id('id'), 'li_1');
      expect(j({'id': 7}).id('id'), '7');
    });
    test('missing, empty or wrong type throws with location', () {
      for (final bad in [
        <String, Object?>{},
        {'id': ''},
        {'id': true},
      ]) {
        expect(
          () => j(bad).at('item').id('id'),
          throwsA(
            isA<AbsParseException>().having(
              (e) => e.location,
              'location',
              'item.id',
            ),
          ),
        );
      }
    });
  });

  group('values that would throw are reported, not thrown', () {
    test('non-finite or overflowing numbers', () {
      expect(j({'a': 'Infinity'}).int_('a'), isNull);
      expect(j({'a': '1e400'}).int_('a'), isNull);
      expect(j({'a': double.nan}).int_('a'), isNull);
      expect(j({'a': 'NaN'}).double_('a'), isNull);
      expect(j({'a': '-Infinity'}).double_('a'), isNull);
      expect(j({'a': 'NaN'}).durationSec('a'), isNull);
      expect(events, hasLength(6));
    });
    test('a date outside the representable range', () {
      expect(j({'a': 9000000000000000}).dateMs('a'), isNull);
      expect(events, hasLength(1));
    });
  });

  test('id gives a whole double the same id as the int', () {
    expect(j({'id': 12.0}).id('id'), '12');
  });

  test('a blank id throws', () {
    expect(() => j({'id': '  '}).id('id'), throwsA(isA<AbsParseException>()));
  });

  test('a throwing reporter makes drift fail loudly', () {
    JsonDrift.reporter = (e) => throw StateError('$e');
    expect(() => j({'a': 1}).str('a'), throwsStateError);
  });
}
