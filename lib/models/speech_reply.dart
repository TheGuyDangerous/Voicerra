import 'package:voicerra/models/speech_update.dart';

class SpeechReply {
  final int session;
  final SpeechUpdate? update;
  final Duration? total;
  final String? error;

  const SpeechReply(this.session, {this.update, this.total, this.error});
}
