import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/format.dart';

void main() {
  test('file sizes use the largest whole unit', () {
    expect(formatFileSize(0), '0 B');
    expect(formatFileSize(512), '512 B');
    expect(formatFileSize(1024), '1.0 KB');
    expect(formatFileSize(5 * 1024 * 1024), '5.0 MB');
    expect(formatFileSize(3 * 1024 * 1024 * 1024), '3.0 GB');
  });

  test('durations are padded and drop fractions', () {
    const duration = Duration(minutes: 3, seconds: 7, milliseconds: 900);

    expect(formatDuration(duration), '00:03:07');
    expect(formatDuration(const Duration(hours: 12, minutes: 1)), '12:01:00');
  });

  test('recordings of today show the time, older ones the date', () {
    final now = DateTime(2022, 11, 12, 18);

    expect(formatRecordedAt(DateTime(2022, 11, 12, 9, 5), now), '09:05');
    expect(formatRecordedAt(DateTime(2022, 11, 11, 23), now), '11/11/2022');
  });
}
