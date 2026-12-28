import 'dart:io';

import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/recordings/trimmed_wav.dart';
import 'package:voicerra/services/voice/audio_tags.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/wav_tags.dart';

Future<MadeAudio> trimMadeAudio(
  MadeAudio audio,
  Duration start,
  Duration wantedEnd,
) async {
  final end = wantedEnd > audio.length ? audio.length : wantedEnd;
  final part = File('${audio.path}.part');
  await writeTrimmedWav(audio.path, part.path, start: start, end: end);
  final file = await part.open(mode: FileMode.append);
  final MadeAudio next;
  try {
    final header = await WavHeader.read(file);
    next = audio.trimmed(start, end, bytes: header.audioLength);
    await writeWavTags(file, audioTags(next));
    await file.flush();
  } finally {
    await file.close();
  }
  await part.rename(audio.path);
  await const MadeAudioStore().save(next);
  return next;
}
