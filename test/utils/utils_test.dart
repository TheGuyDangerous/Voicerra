import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/utils/utils.dart';

void main() {
  group('getFileSize', () {
    test('formats zero and negative sizes as 0 B', () {
      expect(getFileSize(0, 1), '0 B');
      expect(getFileSize(-5, 1), '0 B');
    });

    test('picks the largest whole unit', () {
      expect(getFileSize(512, 0), '512 B');
      expect(getFileSize(1024, 1), '1.0 KB');
      expect(getFileSize(1536, 2), '1.50 KB');
      expect(getFileSize(5 * 1024 * 1024, 1), '5.0 MB');
      expect(getFileSize(3 * 1024 * 1024 * 1024, 0), '3 GB');
    });
  });

  group('durationFormat', () {
    test('pads to HH:MM:SS and drops fractions', () {
      expect(durationFormat(Duration.zero), '00:00:00');
      expect(
        durationFormat(
          const Duration(minutes: 3, seconds: 7, milliseconds: 900),
        ),
        '00:03:07',
      );
      expect(durationFormat(const Duration(hours: 12, minutes: 1)), '12:01:00');
    });
  });

  group('DateHelpers', () {
    test('isToday and isYesterday compare calendar days', () {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(days: 1));
      final lastWeek = now.subtract(const Duration(days: 7));

      expect(now.isToday(), isTrue);
      expect(now.isYesterday(), isFalse);
      expect(yesterday.isYesterday(), isTrue);
      expect(yesterday.isToday(), isFalse);
      expect(lastWeek.isToday(), isFalse);
      expect(lastWeek.isYesterday(), isFalse);
    });
  });

  group('FileExtention.name', () {
    test('is the file name without directory or extension', () {
      expect(File('/data/audios/Meeting notes.wav').name, 'Meeting notes');
      expect(File('/data/audios/temp').name, 'temp');
    });
  });

  group('recordingTitleOrDefault', () {
    final now = DateTime(2022, 11, 12, 14, 5);

    test('uses the trimmed user input when present', () {
      expect(recordingTitleOrDefault('  Lecture 1 ', now), 'Lecture 1');
    });

    test('falls back to a timestamped name for blank input', () {
      expect(
        recordingTitleOrDefault('   ', now),
        'Recording_2_05 PM - Sat, 12 Nov, 2022',
      );
    });

    test('accepts a custom timestamp format', () {
      expect(
        recordingTitleOrDefault('', now, DateFormat('yyyy-MM-dd')),
        'Recording_2022-11-12',
      );
    });
  });

  group('renamedRecordingPath', () {
    test('keeps the directory and adds the extension with a dot', () {
      final original = p.join('data', 'audios', 'temp.wav');

      expect(
        renamedRecordingPath(original, 'Interview', 'wav'),
        p.join('data', 'audios', 'Interview.wav'),
      );
    });
  });
}
