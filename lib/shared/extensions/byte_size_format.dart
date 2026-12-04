extension ByteSizeFormat on int {
  /// formats a size in bytes with the largest unit that keeps it above 1
  ///
  /// uses 1024 steps, so a 512 MiB file shows as `512 MB`
  /// whole numbers below a gigabyte: `512 B`, `12 KB`, `460 MB`
  /// one decimal from a gigabyte up, dropped when it is zero: `1.4 GB`, `2 GB`
  String get readableFileSize {
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    var size = toDouble();
    var unit = 0;
    while (size >= 1024 && unit < units.length - 1) {
      size /= 1024;
      unit++;
    }
    if (unit < 3) {
      return '${size.floor()} ${units[unit]}';
    }
    final rounded = (size * 10).round() / 10;
    final text = rounded == rounded.roundToDouble()
        ? rounded.toInt().toString()
        : rounded.toStringAsFixed(1);
    return '$text ${units[unit]}';
  }
}
