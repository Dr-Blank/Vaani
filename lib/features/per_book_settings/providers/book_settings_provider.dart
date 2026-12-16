import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/features/per_book_settings/models/book_settings.dart'
    as model;
import 'package:vaani_domain/vaani_domain.dart';

part 'book_settings_provider.g.dart';

final _logger = Logger('BookSettingsProvider');

/// What the user chose for one book of the active account; nothing chosen
/// when signed out or nothing was saved. Kept alive: the play button reads
/// it with no widget listening, which would dispose it mid-load.
@Riverpod(keepAlive: true)
class BookSettings extends _$BookSettings {
  AccountId? _account;

  @override
  Future<model.BookSettings> build(String bookId) async {
    final account = _account = await ref.watch(
      activeAccountProvider.selectAsync((a) => a?.id),
    );
    if (account != null) {
      try {
        final json = await ref
            .read(settingsRepositoryProvider)
            .item(account, ItemId(bookId));
        if (json != null) return model.BookSettings.fromJson(json);
      } catch (e, st) {
        _logger.warning('Settings of $bookId unreadable; using none', e, st);
      }
    }
    return model.BookSettings(bookId: bookId);
  }

  /// Saves [change] applied to the stored choice, once that is read.
  Future<void> edit(
    model.BookSettings Function(model.BookSettings) change,
  ) async => save(change(await future));

  /// Keeps [newSettings] for the account the settings were read for.
  Future<void> save(model.BookSettings newSettings) async {
    if (state.value == newSettings) return;
    state = AsyncData(newSettings);
    final account = _account;
    if (account == null) return;
    try {
      await ref
          .read(settingsRepositoryProvider)
          .saveItem(account, ItemId(bookId), newSettings.toJson());
    } catch (e, st) {
      _logger.severe('Could not save the settings of $bookId', e, st);
    }
  }
}
