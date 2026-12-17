import '../json/readers.dart';
import 'item.dart';

extension type const Library(JsonMap _j) {
  String get id => _j.id('id');
  String get name => _j.str('name') ?? '';
  MediaType get mediaType =>
      _j.enumOr('mediaType', MediaType.values, MediaType.unknown);
  String? get icon => _j.str('icon');
  int get displayOrder => _j.int_('displayOrder') ?? 0;
  bool get hideSingleBookSeries =>
      _j.objOrNull('settings')?.bool_('hideSingleBookSeries') ?? false;
  JsonMap get raw => _j;
}

/// `GET /api/libraries/:id?include=filterdata`.
extension type const LibraryResponse(JsonMap _j) {
  Library get library => Library(_j.obj('library'));

  /// Present when asked for with `include=filterdata`.
  FilterData? get filterData => switch (_j.objOrNull('filterdata')) {
    final f? => FilterData(f),
    null => null,
  };
  JsonMap get raw => _j;
}

/// The values a library's items can be filtered by.
extension type const FilterData(JsonMap _j) {
  List<NamedEntity> get authors => _j.list('authors', NamedEntity.new);
  List<NamedEntity> get series => _j.list('series', NamedEntity.new);
  List<String> get narrators => _j.strList('narrators');
  List<String> get genres => _j.strList('genres');
  List<String> get tags => _j.strList('tags');
  List<String> get languages => _j.strList('languages');
  List<String> get publishers => _j.strList('publishers');
  JsonMap get raw => _j;
}

/// `{id, name}` as filter data lists authors and series.
extension type const NamedEntity(JsonMap _j) {
  String get id => _j.id('id');
  String get name => _j.str('name') ?? '';
  JsonMap get raw => _j;
}
