String formatHour(int hour) { // for convert hour to PM or AM
  final h = hour % 24;
  if (h == 0) return '12 AM';
  if (h < 12) return '$h AM';
  if (h == 12) return '12 PM';
  return '${h - 12} PM';
}