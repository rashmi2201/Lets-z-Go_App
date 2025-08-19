String customFormatDate(String fullDate) {
  final parts = fullDate.replaceAll(',', '').split(' ');
  if (parts.length >= 3) {
    final day = parts[1];
    final month = parts[0].substring(0, 3);
    return '$day $month';
  }
  return fullDate;
}