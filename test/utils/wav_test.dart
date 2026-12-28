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

  test('a file without sizes in its header gets them', () async {
    final bytes = Uint8List.fromList(wavBytes(1000))
      ..fillRange(4, 8, 0)
      ..fillRange(40, 44, 0);
    final file = recording(bytes);

    expect(await repairWav(file, 48000), isTrue);
    expect(file.readAsBytesSync(), wavBytes(1000));
  });
}
