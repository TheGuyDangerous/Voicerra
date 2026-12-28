import 'dart:isolate';

import 'package:voicerra/models/voice_kind.dart';

class VoiceSetup {
  final SendPort replies;
  final VoiceKind kind;
  final String folder;
  final String? library;
  final String onnxLibrary;

  const VoiceSetup({
    required this.replies,
    required this.kind,
    required this.folder,
    required this.library,
    required this.onnxLibrary,
  });
}
