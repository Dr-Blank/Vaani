import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/file_upload.freezed.dart';

@freezed
abstract class FileUpload with _$FileUpload {
  const factory FileUpload({
    required String filename,
    required Stream<List<int>> byteStream,

    /// The size of the file, in bytes.
    required int length,
  }) = _FileUploadDefault;

  const factory FileUpload.fromBytes({
    required String filename,
    required List<int> bytes,
  }) = FileUploadBytes;

  /// Only use in a `dart:io` environment.
  const factory FileUpload.fromPath({
    required String filename,
    required String filePath,
  }) = FileUploadPath;
}
