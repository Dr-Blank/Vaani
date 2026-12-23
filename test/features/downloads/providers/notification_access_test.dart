import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/app/providers.dart';
import 'package:vaani/data/repositories/download_repository.dart';
import 'package:vaani/features/downloads/providers/downloads.dart';
import 'package:vaani/features/downloads/providers/notification_access.dart';
import 'package:vaani/features/item_viewer/providers/item_detail_provider.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

import '../../../data/fakes.dart';
import '../../../data/seed.dart';

class _Repository implements DownloadRepository {
  final queued = <ItemId>[];

  @override
  Future<void> enqueue(ItemDetail item, {EpisodeId? episode}) async =>
      queued.add(item.summary.id);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Item extends ItemDetails {
  @override
  Stream<ItemDetail> build(ItemId id) => Stream.value(betaDetail);
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late FakeNotificationPermission permission;
  late _Repository repository;
  late ProviderContainer container;

  setUp(() {
    permission = FakeNotificationPermission();
    repository = _Repository();
    final db = memoryDatabase();
    addTearDown(db.close);
    container = ProviderContainer.test(
      overrides: [
        vaaniDatabaseProvider.overrideWithValue(db),
        storedAppSettingsProvider.overrideWithValue(const model.AppSettings()),
        notificationPermissionProvider.overrideWithValue(permission),
        downloadRepositoryProvider.overrideWith((ref) async => repository),
        itemDetailsProvider.overrideWith2((_) => _Item()),
      ],
    );
  });

  NotificationAccess access() =>
      container.read(notificationAccessProvider.notifier);

  Future<void> download() async {
    await downloadItem(container, beta);
    await pumpEventQueue();
  }

  test('the first download asks, later ones do not', () async {
    await download();
    await download();

    expect(permission.dialogs, 1);
    expect(repository.queued, [beta, beta], reason: 'refused, still queued');
  });

  test('a download asks again after a refusal at sign-in: twice in all, never '
      'a third time', () async {
    expect(await access().shouldExplain(), isTrue);
    await access().answerAtSignIn(ask: true);
    expect(await access().shouldExplain(), isFalse);

    await download();
    await download();

    expect(permission.dialogs, 2);
  });

  test('allowed at sign-in, a download asks nothing', () async {
    permission.answers.add(true);
    await access().answerAtSignIn(ask: true);

    await download();

    expect(permission.dialogs, 1);
  });

  test('"Not now" at sign-in asks nothing and is not shown again', () async {
    await access().answerAtSignIn(ask: false);

    expect(permission.dialogs, 0);
    expect(await access().shouldExplain(), isFalse);
  });

  test('already allowed, nothing is explained or asked', () async {
    permission.granted = true;

    expect(await access().shouldExplain(), isFalse);
    await download();
    expect(permission.dialogs, 0);
  });

  test('allowing it in the system settings is noticed on return', () async {
    container.listen(notificationAccessProvider, (_, _) {});
    expect(await container.read(notificationAccessProvider.future), isFalse);

    permission.granted = true;
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      binding.handleAppLifecycleStateChanged(state);
    }
    await pumpEventQueue();

    expect(await container.read(notificationAccessProvider.future), isTrue);
  });
}
