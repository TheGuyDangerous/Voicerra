import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/recording_names.dart';

void main() {
  final now = DateTime(2022, 11, 12, 14, 5);

  test('uses the trimmed title', () {
    expect(recordingTitle('  Lecture 1 ', now), 'Lecture 1');
  });

  test('names a recording without a title after its time', () {
    expect(recordingTitle('   ', now), 'Recording_2_05 PM - Sat, 12 Nov, 2022');
  });
}
