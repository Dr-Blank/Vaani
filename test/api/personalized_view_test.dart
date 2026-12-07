import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/models/account.dart';
import 'package:vaani_domain/vaani_domain.dart'
    show AccountId, BackendKind, LibraryId;

/// Records the library chosen without switching to it.
class _NoLibraryYet extends ActiveLibrary {
  LibraryId? chosen;

  @override
  LibraryId? build() => null;

  @override
  Future<void> choose(LibraryId? library) async => chosen = library;
}

void main() {
  test('without a chosen library, home stays loading while the server '
      'default is chosen, never empty', () async {
    final library = _NoLibraryYet();
    final container = ProviderContainer.test(
      overrides: [
        activeAccountProvider.overrideWith(
          (ref) => Stream.value(
            Account(
              id: const AccountId('acc'),
              kind: BackendKind.audiobookshelf,
              serverUrl: Uri.parse('https://abs.test'),
              userId: 'u1',
              username: 'ann',
            ),
          ),
        ),
        activeLibraryProvider.overrideWith(() => library),
        authenticatedApiProvider.overrideWithValue(
          AudiobookshelfApi(baseUrl: Uri.parse('https://abs.test')),
        ),
        loginProvider.overrideWith(
          (ref) => LoginResponse(
            user: User.withSessionAndMostRecentProgress(
              id: 'u1',
              username: 'ann',
              type: UserType.user,
              createdAt: DateTime(2024),
            ),
            userDefaultLibraryId: 'lib_default',
            serverSettings: const ServerSettings(),
            source: 'docker',
          ),
        ),
      ],
    );
    container.listen(activeAccountProvider, (_, _) {});
    await pumpEventQueue();
    final states = <AsyncValue<List<Shelf>>>[];
    container.listen(
      personalizedViewProvider,
      (_, next) => states.add(next),
      fireImmediately: true,
    );

    await pumpEventQueue();

    expect(library.chosen, const LibraryId('lib_default'));
    expect(states.where((s) => s.hasValue), isEmpty);
  });
}
