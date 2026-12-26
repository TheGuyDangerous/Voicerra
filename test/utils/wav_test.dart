import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/wav.dart';

import '../helpers/wav_bytes.dart';

void main() {
  late Directory folder;

  setUp(() {
    folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
  });

  File recording(List<int> bytes) {
    return File('${folder.path}/Lecture.wav')..writeAsBytesSync(bytes);
  }

  test('a short recording is one part and stays the same', () async {
    final bytes = wavBytes(1000);

    expect(await splitWav(recording(bytes)).toList(), [bytes]);
  });

  test('a long recording is cut into parts of 55 seconds', () async {
    final bytes = wavBytes(120 * 2000, sampleRate: 1000);

    final parts = await splitWav(recording(bytes)).toList();
    final lengths = <int>[];
    for (final part in parts) {
      lengths.add((await headerOf(part, folder)).audioLength);
    }

    expect(lengths, [110000, 110000, 20000]);
    expect(parts.expand((part) => part.skip(44)), bytes.skip(44));
  });

  test('a part stays below the 10 MB that Google allows', () async {
    final bytes = wavBytes(8 * 1024 * 1024, sampleRate: 96000);

    final parts = await splitWav(recording(bytes)).toList();

    expect(parts, hasLength(2));
    expect(parts.first.length * 4 / 3, lessThan(10 * 1000 * 1000));
  });

  test('other files are refused', () {
    final file = recording('OggS and more than twelve bytes'.codeUnits);

    expect(splitWav(file).toList(), throwsFormatException);
  });

  test('a file without sizes in its header gets them', () async {
    final bytes = Uint8List.fromList(wavBytes(1000))
      ..fillRange(4, 8, 0)
      ..fillRange(40, 44, 0);
    final file = recording(bytes);

    expect(await repairWav(file, 48000), isTrue);
    expect(file.readAsBytesSync(), wavBytes(1000));
  });
}
