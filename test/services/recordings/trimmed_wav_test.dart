import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/recordings/trimmed_wav.dart';

import '../../helpers/wav_bytes.dart';

void main() {
  late Directory folder;
  late File source;
  late File target;

  setUp(() {
    folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    source = File('${folder.path}/long.wav')
      ..writeAsBytesSync(wavBytes(960000));
    target = File('${folder.path}/short.wav');
  });

  Future<void> trim(int start, int end) => writeTrimmedWav(
    source.path,
    target.path,
    start: Duration(seconds: start),
    end: Duration(seconds: end),
  );

  test('keeps only the audio between start and end', () async {
    await trim(2, 9);

    final header = await readHeader(target);
    expect(header.audioLength, 7 * 96000);
    expect(header.sampleRate, 48000);
    final audio = target.readAsBytesSync().sublist(header.audioStart);
    expect(
      audio,
      source.readAsBytesSync().sublist(44 + 2 * 96000, 44 + 864000),
    );
  });

  test('an end after the audio is the end of the audio', () async {
    await trim(8, 60);

    expect((await readHeader(target)).audioLength, 2 * 96000);
  });

  test('leaves nothing behind when nothing is left to keep', () async {
    await expectLater(trim(5, 5), throwsA(anything));

    expect(target.existsSync(), isFalse);
    expect(source.lengthSync(), 960044);
  });
}
