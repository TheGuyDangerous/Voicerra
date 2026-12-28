import 'dart:io';

import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/recording_reader.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

Future<void> main(List<String> arguments) async {
  final [mode, folder, library, ...recordings] = arguments;
  final engine = SpeechEngine(folder: () async => folder, library: library);
  for (final path in recordings) {
    final clock = Stopwatch()..start();
    final updates = mode == 'live'
        ? _speak(engine, File(path))
        : engine.transcribe(path).updates;
    await for (final update in updates) {
      for (final piece in update.pieces) {
        stdout.writeln(
          '$path\t${piece.start}\t${piece.end}\t'
          '${piece.language}\t${piece.text}',
        );
      }
    }
    stderr.writeln(
      '$path ${clock.elapsed} memory ${ProcessInfo.currentRss ~/ 1000000} MB '
      'peak ${ProcessInfo.maxRss ~/ 1000000} MB',
    );
  }
  await engine.close();
}

Stream<SpeechUpdate> _speak(SpeechEngine engine, File recording) async* {
  final session = engine.listen();
  final reader = await RecordingReader.open(recording.path);
  while (true) {
    final samples = await reader.next();
    if (samples == null) break;
    session.hear(pcmOf(samples));
  }
  await reader.close();
  session.finish();
  yield* session.updates;
}
