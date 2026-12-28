import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';

class FakeEngine extends SpeechEngine {
  final List<(int, SpeechAction)> sent = [];
  final List<String> languages = [];
  late SpeechSession session;
  Duration total = Duration.zero;

  int _lastId = 0;

  List<SpeechAction> get actions => [for (final (_, action) in sent) action];

  FakeEngine() : super(folder: () async => '');

  @override
  SpeechSession listen({String language = ''}) {
    languages.add(language);
    return _open(SpeechAction.listen);
  }

  @override
  SpeechSession transcribe(String path, {String language = ''}) {
    languages.add(language);
    return _open(SpeechAction.readFile);
  }

  void write(String text, {int second = 0, String language = ''}) {
    final update = SpeechUpdate(
      position: Duration(seconds: second),
      text: text,
      language: language,
    );
    session.take(SpeechReply(1, update: update, total: total));
  }

  void finishPiece(String text, {int second = 0, String language = ''}) {
    final end = Duration(seconds: second);
    final piece = SpeechPiece(
      text: text,
      start: Duration.zero,
      end: end,
      language: language,
    );
    final update = SpeechUpdate(position: end, pieces: [piece]);
    session.take(SpeechReply(1, update: update, total: total));
  }

  void fail(String error) => session.take(SpeechReply(1, error: error));

  void end() => session.take(const SpeechReply(1));

  SpeechSession _open(SpeechAction action) {
    final id = ++_lastId;
    sent.add((id, action));
    return session = SpeechSession(id, (command) {
      sent.add((command.session, command.action));
      if (command.action == SpeechAction.cancel) end();
    });
  }
}
