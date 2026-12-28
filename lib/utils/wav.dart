import 'dart:io';

import 'package:voicerra/models/wav_header.dart';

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
