import 'dart:typed_data';

enum SpeechAction { listen, readFile, hear, finish, cancel, close }

class SpeechCommand {
  final SpeechAction action;
  final int session;
  final String language;
  final String path;
  final Uint8List? audio;

  const SpeechCommand(
    this.action, {
    this.session = 0,
    this.language = '',
    this.path = '',
    this.audio,
  });
}
