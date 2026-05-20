extension DateTimeExtensions on DateTime {
  String get timeDisplay =>
      '${minute.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}';
  bool get isToday {
    final now = DateTime.now();
    return day == now.day && month == now.month && year == now.year;
  }
}

extension DurationExtensions on Duration {
  String get timerDisplay =>
      '${inMinutes.remainder(60).toString().padLeft(2, '0')}:'
      '${inSeconds.remainder(60).toString().padLeft(2, '0')}';
  bool get isExpired => inSeconds <= 0;
}