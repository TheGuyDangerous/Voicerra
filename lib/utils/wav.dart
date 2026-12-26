import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/models/wav_header.dart';

const int _partSeconds = 55;
const int _partBytes = 7 * 1024 * 1024;

Stream<Uint8List> splitWav(File recording) async* {
  final file = await recording.open();
  try {
    final header = await WavHeader.read(file);
    final frameSize = max(1, header.frameSize);
    final wanted = min(header.byteRate * _partSeconds, _partBytes);
    final partLength = max(1, wanted ~/ frameSize) * frameSize;
    int done = 0;
    while (done < header.audioLength) {
      await file.setPosition(header.audioStart + done);
      final audio = await file.read(min(partLength, header.audioLength - done));
      if (audio.isEmpty) return;
      done += audio.length;
      final part = BytesBuilder()
        ..add(WavHeader.build(header.format, audio.length))
        ..add(audio);
      yield part.takeBytes();
    }
  } finally {
    await file.close();
  }
}

Future<bool> repairWav(File recording, int sampleRate) async {
  final file = await recording.open(mode: FileMode.append);
  try {
    final length = await file.length();
    await file.setPosition(0);
    if (length > 44 && await file.readByte() != 'R'.codeUnitAt(0)) {
      final format = WavHeader.pcmFormat(sampleRate);
      await file.setPosition(0);
      await file.writeFrom(WavHeader.build(format, length - 44));
    }
    final header = await WavHeader.read(file);
    await file.setPosition(4);
    await file.writeFrom(
      WavHeader.sizeField(header.audioStart + header.audioLength - 8),
    );
    await file.setPosition(header.audioStart - 4);
    await file.writeFrom(WavHeader.sizeField(header.audioLength));
    return header.audioLength > 0;
  } on FormatException {
    return false;
  } finally {
    await file.close();
  }
}
