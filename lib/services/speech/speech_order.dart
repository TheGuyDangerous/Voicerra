import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

SpeechCommand speechOrder(
  SpeechAction action,
  int session, {
  required String language,
  required String path,
}) {
  final settings = SpeechSettings.instance;
  return SpeechCommand(
    action,
    session: session,
    choice: settings.choice,
    language: settings.codeFor(language),
    path: path,
  );
}
