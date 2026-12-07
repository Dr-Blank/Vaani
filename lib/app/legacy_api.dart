import 'package:backend_abs/backend_abs.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shelfsdk/audiobookshelf_api.dart';
import 'package:vaani/app/providers.dart';

part 'legacy_api.g.dart';

/// The shelfsdk client of the active account, for features that still call
/// shelfsdk. It is the open backend's own client, so tokens are renewed in
/// one place. While the backend opens or can't be reached, a client without
/// a token stands in; its requests fail as any offline request does.
@Riverpod(keepAlive: true)
AudiobookshelfApi legacyApi(Ref ref) {
  if (ref.watch(backendProvider) case AsyncData(value: final AbsBackend b)) {
    return b.legacyApi;
  }
  final url = ref.watch(
    activeAccountProvider.select((a) => a.value?.serverUrl),
  );
  if (url == null) throw StateError('No active account');
  final api = AudiobookshelfApi(baseUrl: url);
  ref.onDispose(api.dispose);
  return api;
}
