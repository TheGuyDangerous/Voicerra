import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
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
  const store = MadeAudioStore();
  final end = wantedEnd > audio.length ? audio.length : wantedEnd;
  final path = await store.newPath();
  final folder = await getTemporaryDirectory();
  final part = File(p.join(folder.path, p.basename(path)));
  await writeTrimmedWav(audio.path, part.path, start: start, end: end);
  final file = await part.open(mode: FileMode.append);
  final MadeAudio next;
  try {
    final header = await WavHeader.read(file);
    final bytes = header.audioLength;
    next = audio.trimmed(start, end, path: path, bytes: bytes);
    await writeWavTags(file, audioTags(next));
    await file.flush();
  } finally {
    await file.close();
  }
  await part.rename(path);
  await store.save(next);
  await store.delete(audio);
  return next;
}
