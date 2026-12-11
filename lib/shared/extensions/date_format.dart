const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

extension ShortDate on DateTime {
  /// `3 Dec` within [now]'s year, `3 Dec 2025` otherwise; in local time.
  String shortDate({DateTime? now}) {
    final local = toLocal();
    final day = '${local.day} ${_months[local.month - 1]}';
    return local.year == (now ?? DateTime.now()).year
        ? day
        : '$day ${local.year}';
  }
}
