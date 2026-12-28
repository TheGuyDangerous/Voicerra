import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

String formatFileSize(int bytes) {
  const units = ['B', 'KB', 'MB', 'GB'];
  double size = bytes.toDouble();
  int unit = 0;
  while (size >= 1024 && unit < units.length - 1) {
    size /= 1024;
    unit++;
  }
  return '${size.toStringAsFixed(unit == 0 ? 0 : 1)} ${units[unit]}';
}

String formatDuration(Duration duration) {
  return duration.toString().split('.').first.padLeft(8, '0');
}

String formatTime(Duration time) {
  final seconds = '${time.inSeconds % 60}'.padLeft(2, '0');
  if (time.inHours == 0) return '${time.inMinutes}:$seconds';
  final minutes = '${time.inMinutes % 60}'.padLeft(2, '0');
  return '${time.inHours}:$minutes:$seconds';
}

String formatRecordedAt(DateTime time, DateTime now) {
  final isToday = DateUtils.isSameDay(time, now);
  return isToday ? DateFormat.Hm().format(time) : DateFormat.yMd().format(time);
}

String formatDay(DateTime time, DateTime now) {
  if (DateUtils.isSameDay(time, now)) return 'Today';
  final yesterday = DateUtils.addDaysToDate(now, -1);
  if (DateUtils.isSameDay(time, yesterday)) return 'Yesterday';
  final isThisYear = time.year == now.year;
  return DateFormat(isThisYear ? 'd MMMM' : 'd MMMM y').format(time);
}

String formatWhen(DateTime time, DateTime now) {
  final isToday = DateUtils.isSameDay(time, now);
  return isToday ? DateFormat.Hm().format(time) : formatDay(time, now);
}

String formatLength(Duration length) {
  if (length.inMinutes == 0) return _count(length.inSeconds, 'second');
  if (length.inHours == 0) return _count(length.inMinutes, 'minute');
  final minutes = length.inMinutes % 60;
  final hours = _count(length.inHours, 'hour');
  return minutes == 0 ? hours : '$hours ${_count(minutes, 'minute')}';
}

String _count(int count, String unit) => '$count $unit${count == 1 ? '' : 's'}';

String formatSpokenAt(DateTime time, DateTime now) =>
    '${formatDay(time, now)} ${DateFormat.Hm().format(time)}';
