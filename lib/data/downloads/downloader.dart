import 'package:background_downloader/background_downloader.dart';

/// What [downloader] keeps about paused tasks. Ours, so they can be told
/// from the running ones: the downloader lists both alike.
final downloaderStorage = LocalStorePersistentStorage();

/// The one downloader of the app. Always use this, not `FileDownloader()`:
/// only the first call of that can be given the storage.
final downloader = FileDownloader(persistentStorage: downloaderStorage);
