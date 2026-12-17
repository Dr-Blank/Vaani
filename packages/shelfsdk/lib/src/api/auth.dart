import '../views/server.dart';
import 'client.dart';

/// Server status, sign-in and sign-out.
final class AuthArea extends Area {
  const AuthArea(super.client);

  /// `GET /status`: needs no sign-in.
  Future<ServerStatus> status() async => ServerStatus(
    await client.object('GET', 'status', label: 'status', auth: false),
  );

  /// Signs in and keeps the returned tokens for every later call.
  Future<LoginResponse> login(String username, String password) async {
    final response = LoginResponse(
      await client.object(
        'POST',
        'login',
        label: 'login',
        body: {'username': username, 'password': password},
        headers: {'x-return-tokens': 'true'},
        auth: false,
      ),
    );
    _keepTokens(response);
    return response;
  }

  /// `POST /api/authorize`: the signed-in user, by token.
  Future<LoginResponse> authorize() async => LoginResponse(
    await client.object('POST', 'api/authorize', label: 'authorize'),
  );

  /// Ends the session on the server; the refresh token is revoked.
  Future<void> logout() => client.send(
    'POST',
    'logout',
    headers: {'x-refresh-token': ?client.http.refreshToken},
  );

  void _keepTokens(LoginResponse response) {
    final user = response.user;
    final access = user.accessToken ?? user.legacyToken;
    if (access != null) client.http.setTokens(access, user.refreshToken);
  }
}
