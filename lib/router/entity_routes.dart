part of 'router.dart';

/// Names of the pages that browse a library by its people and topics.
/// go_router pushes a page into the tab on screen, whichever tab declares
/// the route, so one copy serves every tab.
abstract final class EntityRoutes {
  static const author = 'author';
  static const series = 'series';
  static const narrator = 'narrator';
  static const genre = 'genre';
  static const tag = 'tag';
  static const genres = 'genres';
  static const tags = 'tags';
}

List<GoRoute> _entityRoutes() {
  GoRoute route(
    String path,
    String name,
    Widget Function(GoRouterState) page,
  ) => GoRoute(
    path: path,
    name: name,
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: page(state),
    ),
  );
  String param(GoRouterState state, String name) => state.pathParameters[name]!;
  return [
    route(
      'author/:id',
      EntityRoutes.author,
      (s) => AuthorPage(
        id: AuthorId(param(s, 'id')),
        author: s.extra is Author ? s.extra! as Author : null,
        name: s.extra is String ? s.extra! as String : null,
      ),
    ),
    route(
      'series/:id',
      EntityRoutes.series,
      (s) => switch (s.extra) {
        SeriesDetail(:final series, :final books) => SeriesPage(
          id: SeriesId(param(s, 'id')),
          series: series,
          books: books,
        ),
        final extra => SeriesPage(
          id: SeriesId(param(s, 'id')),
          series: extra is Series ? extra : null,
          name: extra is String ? extra : null,
        ),
      },
    ),
    for (final (name, kind) in [
      (EntityRoutes.narrator, FilterKind.narrator),
      (EntityRoutes.genre, FilterKind.genre),
      (EntityRoutes.tag, FilterKind.tag),
    ])
      route(
        '$name/:name',
        name,
        (s) => FilteredBooksPage(kind: kind, name: param(s, 'name')),
      ),
    route(
      EntityRoutes.genres,
      EntityRoutes.genres,
      (_) => const NamesListPage(kind: FilterKind.genre),
    ),
    route(
      EntityRoutes.tags,
      EntityRoutes.tags,
      (_) => const NamesListPage(kind: FilterKind.tag),
    ),
  ];
}

/// Opens items and the pages that browse by people and topics, in the tab
/// on screen.
extension EntityNavigation on BuildContext {
  /// The item page. [book] shows at once while the item loads.
  void openItem(ItemId id, {BookSummary? book, String heroTagSuffix = ''}) =>
      pushNamed(
        Routes.libraryItem.name,
        pathParameters: {Routes.libraryItem.pathParamName!: id.value},
        extra: LibraryItemExtras(book: book, heroTagSuffix: heroTagSuffix),
      );

  /// The author page; [author] or [name] shows at once while it loads. An
  /// author without an id (some servers) has no page, so nothing happens.
  void openAuthor({AuthorId? id, Author? author, String? name}) {
    final authorId = id ?? author?.id;
    if (authorId == null) return;
    pushNamed(
      EntityRoutes.author,
      pathParameters: {'id': authorId.value},
      extra: author ?? name,
    );
  }

  /// The series page; [series] or [name] shows at once while it loads, and
  /// [books] let its covers be there for the hero to land on.
  void openSeries({
    SeriesId? id,
    Series? series,
    String? name,
    List<BookSummary>? books,
  }) {
    final seriesId = id ?? series?.id;
    if (seriesId == null) return;
    pushNamed(
      EntityRoutes.series,
      pathParameters: {'id': seriesId.value},
      extra: series != null && books != null
          ? SeriesDetail(series: series, books: books)
          : series ?? name,
    );
  }

  void openNarrator(String name) =>
      pushNamed(EntityRoutes.narrator, pathParameters: {'name': name});

  void openGenre(String name) =>
      pushNamed(EntityRoutes.genre, pathParameters: {'name': name});

  void openTag(String name) =>
      pushNamed(EntityRoutes.tag, pathParameters: {'name': name});

  void openGenres() => pushNamed(EntityRoutes.genres);

  void openTags() => pushNamed(EntityRoutes.tags);
}
