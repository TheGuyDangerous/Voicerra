import 'dart:io';
import 'dart:isolate';

import 'package:characters/characters.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/services/voice/audio_tags.dart';
import 'package:voicerra/services/voice/m4a_tags.dart';

class AudioExport {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  static const int _longestTitle = 60;

  const AudioExport();

  Future<File> make(MadeAudio audio, AudioFormat format) async {
    final temporary = await getTemporaryDirectory();
    final folder = Directory(p.join(temporary.path, 'export'));
    await folder.create(recursive: true);
    final target = File(p.join(folder.path, fileName(audio, format)));
    if (format == AudioFormat.wav) return File(audio.path).copy(target.path);
    if (target.existsSync()) await target.delete();
    await _channel.invokeMethod<void>('encodeM4a', {
      'from': audio.path,
      'to': target.path,
    });
    await _tag(target, audio);
    return target;
  }

  String fileName(MadeAudio audio, AudioFormat format) {
    final title = '${audio.title.characters.take(_longestTitle)}'
        .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return '$title (ai-voice).${format.ending}';
  }

  static Future<void> _tag(File file, MadeAudio audio) {
    final tags = audioTags(audio);
    return Isolate.run(() async {
      final bytes = withM4aTags(await file.readAsBytes(), tags);
      await file.writeAsBytes(bytes, flush: true);
    });
  }
}
