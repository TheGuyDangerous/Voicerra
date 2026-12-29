import 'dart:typed_data';

import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

class FakeVoice extends VoiceEngine {
  final List<(VoiceKind, VoiceLine)> lines = [];
  Future<void> Function()? onRead;

  @override
  bool isLoaded;

  FakeVoice({this.isLoaded = true}) : super(folderOf: (_) async => '');

  @override
  Future<Sound> read(VoiceKind kind, VoiceLine line) async {
    lines.add((kind, line));
    await onRead?.call();
    return Sound(Float32List(24000)..fillRange(0, 24000, 0.2), 24000);
  }
}
