import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';

class FakeEngine extends SpeechEngine {
  final List<SpeechAction> actions = [];
  late SpeechSession session;
  Duration total = Duration.zero;

  FakeEngine() : super(folder: () async => '');

  @override
  SpeechSession listen({String language = ''}) => _open(SpeechAction.listen);

  @override
  SpeechSession transcribe(String path, {String language = ''}) =>
      _open(SpeechAction.readFile);

  void write(String text, {int second = 0}) {
    final update = SpeechUpdate(
      position: Duration(seconds: second),
      text: text,
    );
    session.take(SpeechReply(1, update: update, total: total));
  }

  void finishPiece(String text, {int second = 0}) {
    final end = Duration(seconds: second);
    final piece = SpeechPiece(text: text, start: Duration.zero, end: end);
    final update = SpeechUpdate(position: end, pieces: [piece]);
    session.take(SpeechReply(1, update: update, total: total));
  }

  void fail(String error) => session.take(SpeechReply(1, error: error));

  void end() => session.take(const SpeechReply(1));

  SpeechSession _open(SpeechAction action) {
    actions.add(action);
    return session = SpeechSession(1, (command) {
      actions.add(command.action);
      if (command.action == SpeechAction.cancel) end();
    });
  }
}
