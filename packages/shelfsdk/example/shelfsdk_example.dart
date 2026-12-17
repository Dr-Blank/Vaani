import 'package:shelfsdk/shelfsdk.dart';

Future<void> main() async {
  final client = AbsClient(AbsHttp(baseUrl: Uri.https('abs.example.com')));

  try {
    // Signing in keeps the token pair on `client.http` for every later call.
    // Store it to skip signing in next time:
    // `AbsHttp(baseUrl: ..., accessToken: ..., refreshToken: ...)`.
    final login = await client.auth.login('username', 'password');

    final library = await client.libraries.get(
      login.userDefaultLibraryId ?? '',
    );
    print(library.library.name); // e.g. 'Audiobooks'

    // Live events: the socket connects on the first listen.
    final updates = client.socket.itemUpdated.listen(
      (item) => print('changed: ${item.media.metadata.title}'),
    );
    await updates.cancel();
  } on AbsException catch (e) {
    print('failed: $e');
  } finally {
    client.close();
  }
}
