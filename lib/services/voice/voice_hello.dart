import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/sound_writer.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

const Map<VoiceKind, (String, String)> _hello = {
  VoiceKind.ready: ('en', 'Hello, this is how your text will sound.'),
  VoiceKind.english: ('en', 'Hello, this is how your text will sound.'),
  VoiceKind.hindi: ('hi', 'नमस्ते, आपका लेख ऐसा सुनाई देगा।'),
};

Future<File> voiceHello(VoiceEngine engine, Voice voice, VoiceKind kind) async {
  final folder = await getTemporaryDirectory();
  final file = File(p.join(folder.path, 'hello-${voice.id}-${kind.name}.wav'));
  if (file.existsSync()) return file;
  final (language, text) = _hello[kind]!;
  final line = VoiceLine(text: text, language: language, voice: voice);
  final writer = SoundWriter('${file.path}.part');
  await writer.add(await engine.read(kind, line));
  await writer.finish(const []);
  return File(writer.path).rename(file.path);
}
