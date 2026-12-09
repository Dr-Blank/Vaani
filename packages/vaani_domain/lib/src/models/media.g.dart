// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageRef _$ImageRefFromJson(Map<String, dynamic> json) => _ImageRef(
  path: json['path'] as String,
  widthParam: json['widthParam'] as String?,
  formatParam: json['formatParam'] as String?,
  headers:
      (json['headers'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
);

Map<String, dynamic> _$ImageRefToJson(_ImageRef instance) => <String, dynamic>{
  'path': instance.path,
  'widthParam': instance.widthParam,
  'formatParam': instance.formatParam,
  'headers': instance.headers,
};

_AuthorRef _$AuthorRefFromJson(Map<String, dynamic> json) => _AuthorRef(
  id: json['id'] == null ? null : AuthorId.fromJson(json['id'] as String),
  name: json['name'] as String,
);

Map<String, dynamic> _$AuthorRefToJson(_AuthorRef instance) =>
    <String, dynamic>{'id': instance.id?.toJson(), 'name': instance.name};

_SeriesRef _$SeriesRefFromJson(Map<String, dynamic> json) => _SeriesRef(
  id: json['id'] == null ? null : SeriesId.fromJson(json['id'] as String),
  name: json['name'] as String,
  sequence: json['sequence'] as String?,
);

Map<String, dynamic> _$SeriesRefToJson(_SeriesRef instance) =>
    <String, dynamic>{
      'id': instance.id?.toJson(),
      'name': instance.name,
      'sequence': instance.sequence,
    };

_Chapter _$ChapterFromJson(Map<String, dynamic> json) => _Chapter(
  index: (json['index'] as num).toInt(),
  start: Duration(microseconds: (json['start'] as num).toInt()),
  end: Duration(microseconds: (json['end'] as num).toInt()),
  title: json['title'] as String,
);

Map<String, dynamic> _$ChapterToJson(_Chapter instance) => <String, dynamic>{
  'index': instance.index,
  'start': instance.start.inMicroseconds,
  'end': instance.end.inMicroseconds,
  'title': instance.title,
};

_TrackInfo _$TrackInfoFromJson(Map<String, dynamic> json) => _TrackInfo(
  index: (json['index'] as num).toInt(),
  startOffset: Duration(microseconds: (json['startOffset'] as num).toInt()),
  duration: Duration(microseconds: (json['duration'] as num).toInt()),
  mimeType: json['mimeType'] as String?,
  codec: json['codec'] as String?,
  size: (json['size'] as num?)?.toInt(),
  fileName: json['fileName'] as String?,
);

Map<String, dynamic> _$TrackInfoToJson(_TrackInfo instance) =>
    <String, dynamic>{
      'index': instance.index,
      'startOffset': instance.startOffset.inMicroseconds,
      'duration': instance.duration.inMicroseconds,
      'mimeType': instance.mimeType,
      'codec': instance.codec,
      'size': instance.size,
      'fileName': instance.fileName,
    };

_EbookFile _$EbookFileFromJson(Map<String, dynamic> json) => _EbookFile(
  format: json['format'] as String,
  size: (json['size'] as num?)?.toInt(),
  fileName: json['fileName'] as String?,
);

Map<String, dynamic> _$EbookFileToJson(_EbookFile instance) =>
    <String, dynamic>{
      'format': instance.format,
      'size': instance.size,
      'fileName': instance.fileName,
    };

_LibraryFile _$LibraryFileFromJson(Map<String, dynamic> json) => _LibraryFile(
  fileName: json['fileName'] as String,
  fileType: json['fileType'] as String,
  size: (json['size'] as num?)?.toInt(),
);

Map<String, dynamic> _$LibraryFileToJson(_LibraryFile instance) =>
    <String, dynamic>{
      'fileName': instance.fileName,
      'fileType': instance.fileType,
      'size': instance.size,
    };
