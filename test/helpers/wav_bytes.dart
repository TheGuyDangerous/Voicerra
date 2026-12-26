import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/models/wav_header.dart';

List<int> wavBytes(int audioLength, {int sampleRate = 48000}) {
  final format = WavHeader.pcmFormat(sampleRate);
  return [
    ...WavHeader.build(format, audioLength),
    for (int i = 0; i < audioLength; i++) i % 251,
  ];
}

Future<WavHeader> readHeader(File file) async {
  final opened = await file.open();
  final header = await WavHeader.read(opened);
  await opened.close();
  return header;
}

Future<WavHeader> headerOf(Uint8List bytes, Directory folder) {
  final file = File('${folder.path}/part.wav')..writeAsBytesSync(bytes);
  return readHeader(file);
}
