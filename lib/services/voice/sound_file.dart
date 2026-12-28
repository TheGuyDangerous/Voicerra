import 'dart:io';

import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/wav_samples.dart';

const Duration _sampleLength = Duration(seconds: 10);

Future<Sound> readSound(String path) async {
  final file = await File(path).open();
  try {
    final header = await WavHeader.read(file);
    await file.setPosition(header.audioStart);
    final audio = await file.read(header.audioLength);
    return Sound(monoSamples(audio, header), header.sampleRate);
  } finally {
    await file.close();
  }
}

Future<Sound> readVoiceSample(String path) async =>
    (await readSound(path)).first(_sampleLength);
