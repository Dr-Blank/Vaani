/// Ids are opaque strings chosen by the backend. Each kind gets its own type
/// so an item id can't be passed where a library id is expected.
library;

extension type const AccountId(String value) {
  const AccountId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const LibraryId(String value) {
  const LibraryId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const ItemId(String value) {
  const ItemId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const EpisodeId(String value) {
  const EpisodeId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const AuthorId(String value) {
  const AuthorId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const SeriesId(String value) {
  const SeriesId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const CollectionId(String value) {
  const CollectionId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const PlaylistId(String value) {
  const PlaylistId.fromJson(String value) : this(value);

  String toJson() => value;
}

extension type const SessionId(String value) {
  const SessionId.fromJson(String value) : this(value);

  String toJson() => value;
}
