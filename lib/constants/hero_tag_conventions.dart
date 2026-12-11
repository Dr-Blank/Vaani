class HeroTagPrefixes {
  static const String heroTagPrefix = 'hero_tag_';

  /// The hero tag for the book cover
  static const String bookCover = 'book_cover_';
  static const String bookCoverSkeleton = 'book_cover_skeleton_';
  static const String authorAvatar = 'author_avatar_';
  static const String authorAvatarSkeleton = 'author_avatar_skeleton_';
  static const String authorName = 'author_name_';
  static const String bookTitle = 'book_title_';
  static const String narratorName = 'narrator_name_';
  static const String libraryItemPlayButton = 'library_item_play_button_';

  /// A series' stack of covers, by series id.
  static const String seriesCovers = 'series_covers_';

  /// A narrator's avatar, by name (narrators have no id).
  static const String narratorAvatar = 'narrator_avatar_';

  /// A genre's or tag's icon, followed by the kind and the name, e.g.
  /// `filter_icon_genre/Fantasy`.
  static const String filterIcon = 'filter_icon_';
}
