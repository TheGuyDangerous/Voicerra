import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';
import 'package:voicerra/utils/files.dart';

class FileController with ChangeNotifier {
  final SpeechEngine engine;
  final TextLibrary library;
  final SoundFile Function(String path) openSound;
  FileTranscriber? job;

  FileController({
    required this.engine,
    required this.library,
    this.openSound = SoundFile.new,
  });

  bool get isBusy => job?.isRunning ?? false;

  FileTranscriber start(File file) {
    final isWav = p.extension(file.path).toLowerCase() == '.wav';
    final next = FileTranscriber(
      engine: engine,
      writer: TextWriter(
        library,
        title: isWav
            ? p.basenameWithoutExtension(file.path)
            : p.basename(file.path),
      ),
      sound: openSound(file.path),
    );
    next.addListener(notifyListeners);
    next.run().whenComplete(forgetPickedFiles);
    return job = next;
  }

  @override
  void dispose() {
    job?.removeListener(notifyListeners);
    job?.stop();
    super.dispose();
  }
}
