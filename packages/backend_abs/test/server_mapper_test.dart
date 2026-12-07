import 'package:backend_abs/src/mappers/common.dart';
import 'package:backend_abs/src/mappers/server.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as abs;
import 'package:test/test.dart';
import 'package:vaani_domain/vaani_domain.dart';

ServerInfo _map(Map<String, Object?> authFormData) => mapServerInfo(
  AbsUrls(Uri.parse('https://abs.test')),
  abs.ServerStatusResponse.fromJson({
    'app': 'audiobookshelf',
    'serverVersion': '2.38.0',
    'isInit': true,
    'language': 'en-us',
    'authMethods': ['local', 'openid'],
    'authFormData': authFormData,
  }),
);

void main() {
  test("the admin's OpenID button text is kept", () {
    final server = _map({'authOpenIDButtonText': ' Sign in with Authentik '});

    expect(server.authMethods, contains(AuthMethod.oidc));
    expect(server.oidcButtonText, 'Sign in with Authentik');
  });

  test('a blank or missing button text is null', () {
    expect(_map({'authOpenIDButtonText': '  '}).oidcButtonText, isNull);
    expect(_map({}).oidcButtonText, isNull);
  });
}
