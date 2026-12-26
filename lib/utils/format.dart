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

String formatRecordedAt(DateTime time, DateTime now) {
  final isToday = DateUtils.isSameDay(time, now);
  return isToday ? DateFormat.Hm().format(time) : DateFormat.yMd().format(time);
}
