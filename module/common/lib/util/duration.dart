extension DurationExtension on Duration {

  String formatAuto() {
    if (inDays > 0) {
      return formatDDHHMMSS();
    } else {
      return formatHHMMSS();
    }
  }

  String formatHHMMSS() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(inHours);
    final minutes = twoDigits(inMinutes.remainder(60));
    final seconds = twoDigits(inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  String formatDDHHMMSS() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final days = inDays;
    final hours = twoDigits(inHours.remainder(24));
    final minutes = twoDigits(inMinutes.remainder(60));
    final seconds = twoDigits(inSeconds.remainder(60));
    return '$days:$hours:$minutes:$seconds';
  }
}
