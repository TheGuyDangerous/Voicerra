import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/unfinished_sentence.dart';
import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/speech_audio.dart';

class SentenceStore {
  static const String _tried = '.tried';
  static const String _again = '.again';

  const SentenceStore();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'listening')).create();
  }

  Future<File> create(UnfinishedSentence sentence, Uint8List sound) async {
    final folder = await _folder();
    final file = File(p.join(folder.path, '${sentence.name}.wav'));
    final header = WavHeader.build(WavHeader.pcmFormat(speechRate), 0);
    return file.writeAsBytes([...header, ...sound]);
  }

  Future<List<File>> takeLost() async {
    final folder = await _folder();
    final lost = <File>[];
    for (final file in folder.listSync().whereType<File>()) {
      if (p.extension(file.path) == _tried) {
        await file.delete();
      } else {
        lost.add(await file.rename('${file.path}$_tried'));
      }
    }
    return lost..sort((a, b) => a.path.compareTo(b.path));
  }

  Future<void> keepForLater(File file) async {
    if (file.path.contains(_again)) {
      await file.delete();
    } else {
      await file.rename('${p.withoutExtension(file.path)}$_again');
    }
  }
}
