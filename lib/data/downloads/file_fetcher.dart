import 'package:background_downloader/background_downloader.dart';

/// Fetches one file to disk.
abstract interface class FileFetcher {
  /// Completes once the whole file is at [path]. Tasks in the same [group]
  /// can be cancelled together. Throws [FetchException] on failure.
  Future<void> fetch({
    required Uri uri,
    required Map<String, String> headers,
    required String path,
    required String group,
    void Function(double progress)? onProgress,
  });

  Future<void> cancel(String group);
}

class FetchException implements Exception {
  const FetchException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      'FetchException($message${statusCode == null ? '' : ', $statusCode'})';
}

/// Downloads through `background_downloader`, so a download goes on while
/// the app is in the background. Retries are left to the caller, which
/// fetches fresh headers for each try.
class BackgroundFileFetcher implements FileFetcher {
  BackgroundFileFetcher({bool Function()? requiresWiFi})
    : _requiresWiFi = requiresWiFi ?? (() => false);

  /// Read for each file, so a changed setting applies to the next one.
  final bool Function() _requiresWiFi;

  @override
  Future<void> fetch({
    required Uri uri,
    required Map<String, String> headers,
    required String path,
    required String group,
    void Function(double progress)? onProgress,
  }) async {
    final (baseDirectory, directory, filename) = await Task.split(
      filePath: path,
    );
    final result = await FileDownloader().download(
      DownloadTask(
        url: uri.toString(),
        headers: headers,
        baseDirectory: baseDirectory,
        directory: directory,
        filename: filename,
        group: group,
        requiresWiFi: _requiresWiFi(),
        updates: Updates.statusAndProgress,
      ),
      onProgress: onProgress,
    );
    if (result.status != TaskStatus.complete) {
      throw FetchException(
        result.exception?.description ?? result.status.name,
        statusCode: result.responseStatusCode,
      );
    }
  }

  @override
  Future<void> cancel(String group) => FileDownloader().cancelAll(group: group);
}
