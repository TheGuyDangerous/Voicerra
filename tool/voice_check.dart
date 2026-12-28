import 'dart:io';

import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/voice_engine.dart';
import 'package:voicerra/services/voice/wav_writer.dart';

Future<void> main(List<String> arguments) async {
  final [kind, folder, library, onnx, output, language, sample, ...texts] =
      arguments;
  final engine = VoiceEngine(
    folderOf: (_) async => folder,
    library: library,
    onnxLibrary: onnx,
  );
  final voice = sample == '-'
      ? readyVoices.first
      : Voice(id: 'own', name: 'Own', about: '', samplePath: sample);
  for (final (index, text) in texts.indexed) {
    final clock = Stopwatch()..start();
    final line = VoiceLine(text: text, language: language, voice: voice);
    final sound = await engine.read(VoiceKind.values.byName(kind), line);
    final file = await WavWriter.open('$output-$index.wav', sound.rate);
    await file.add(sound.samples);
    await file.close();
    stderr.writeln(
      '${sound.length} in ${clock.elapsed} '
      'memory ${ProcessInfo.currentRss ~/ 1000000} MB '
      'peak ${ProcessInfo.maxRss ~/ 1000000} MB',
    );
  }
  await engine.close();
}
