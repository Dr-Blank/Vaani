import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

void main() {
  test('printed credentials show no secret', () {
    const tokens = Credentials.tokens(
      accessToken: 'access-secret',
      refreshToken: 'refresh-secret',
    );
    const key = Credentials.apiKey('key-secret');

    for (final text in [
      '$tokens',
      '$key',
      '${[tokens, key]}',
    ]) {
      expect(text, isNot(contains('secret')));
    }
    expect('$tokens', 'Credentials.tokens(<hidden>)');
  });

  test('secrets lists every token and key', () {
    expect(
      const Credentials.tokens(accessToken: 'a', refreshToken: 'r').secrets,
      ['a', 'r'],
    );
    expect(const Credentials.apiKey('k').secrets, ['k']);
  });

  test('equality and JSON still cover the secrets', () {
    const tokens = Credentials.tokens(accessToken: 'a', refreshToken: 'r');
    expect(
      tokens,
      const Credentials.tokens(accessToken: 'a', refreshToken: 'r'),
    );
    expect(
      tokens,
      isNot(const Credentials.tokens(accessToken: 'a', refreshToken: 'x')),
    );
    expect(Credentials.fromJson(tokens.toJson()), tokens);
  });
}
