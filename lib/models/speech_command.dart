import 'dart:typed_data';

import 'package:voicerra/models/speech_choice.dart';

enum SpeechAction { listen, readFile, hear, finish, cancel, close }

class SpeechCommand {
  final SpeechAction action;
  final int session;
  final SpeechChoice choice;
  final String language;
  final String path;
  final Uint8List? audio;

  const SpeechCommand(
    this.action, {
    this.session = 0,
    this.choice = SpeechChoice.nemotron,
    this.language = '',
    this.path = '',
    this.audio,
  });
}
