import '../ids.dart';
import '../models/progress.dart';
import '../models/user.dart';

/// Something changed on the server, pushed by [EventsApi].
sealed class BackendEvent {
  const BackendEvent();
}

/// Progress changed, usually from another device.
final class ProgressChanged extends BackendEvent {
  const ProgressChanged(this.progress);

  final Progress progress;
}

final class ItemChanged extends BackendEvent {
  const ItemChanged(this.itemId, this.libraryId);

  final ItemId itemId;
  final LibraryId libraryId;
}

final class ItemRemoved extends BackendEvent {
  const ItemRemoved(this.itemId, this.libraryId);

  final ItemId itemId;
  final LibraryId libraryId;
}

/// A library was added, renamed, reordered or removed.
final class LibrariesChanged extends BackendEvent {
  const LibrariesChanged();
}

final class UserChanged extends BackendEvent {
  const UserChanged(this.user);

  final User user;
}
