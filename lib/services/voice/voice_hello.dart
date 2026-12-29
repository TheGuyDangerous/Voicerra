import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/sound_writer.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

const String _hello = 'Hello, this is how your text will sound.';

Future<File> readyHello(Voice voice) async {
  final folder = await getTemporaryDirectory();
  final file = File(p.join(folder.path, 'hello-${voice.id}.m4a'));
  if (file.existsSync()) return file;
  final sound = await rootBundle.load('assets/hello/${voice.id}.m4a');
  final part = File('${file.path}.part');
  await part.writeAsBytes(Uint8List.sublistView(sound));
  return part.rename(file.path);
}

Future<File> ownHello(VoiceEngine engine, Voice voice) async {
  const kind = VoiceKind.english;
  final folder = await getTemporaryDirectory();
  final file = File(p.join(folder.path, 'hello-${voice.id}-whole-sample.wav'));
  if (file.existsSync()) return file;
  final line = VoiceLine(text: _hello, language: 'en', voice: voice);
  final writer = SoundWriter('${file.path}.part');
  await writer.add(await engine.read(kind, line));
  await writer.finish(const []);
  return File(writer.path).rename(file.path);
}
