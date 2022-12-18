String zTime(int hour, bool hr24) {
  if (hr24) {
    return '$hour:00'.padLeft(5, '0');
  } else if (hour == 0) {
    return '12 AM';
  } else if (hour < 12) {
    return '$hour AM';
  } else if (hour == 12) {
    return '12 PM';
  } else if (hour < 24) {
    return '${hour - 12} PM';
  }
  return '';
}
