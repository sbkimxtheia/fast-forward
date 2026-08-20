extension DateTimeExtension on DateTime {
  String formatMMDDHHMMSS() {
    final month = this.month.toString().padLeft(2, '0');
    final day = this.day.toString().padLeft(2, '0');
    final hour = this.hour.toString().padLeft(2, '0');
    final minute = this.minute.toString().padLeft(2, '0');
    final second = this.second.toString().padLeft(2, '0');
    return '$month-$day $hour:$minute:$second';
  }
}
