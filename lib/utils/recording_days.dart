import 'package:voicerra/models/recording.dart';
import 'package:voicerra/utils/format.dart';

Map<String, List<Recording>> recordingDays(
  List<Recording> recordings,
  DateTime now,
) {
  final days = <String, List<Recording>>{};
  for (final recording in recordings) {
    final day = formatDay(recording.recordedAt, now);
    days.putIfAbsent(day, () => []).add(recording);
  }
  return days;
}
