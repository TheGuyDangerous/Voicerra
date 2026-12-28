import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_sessions.dart';

void breakAtTheEnd((SendPort, String, String?) setup) {
  final commands = ReceivePort();
  setup.$1.send(commands.sendPort);
  commands.cast<SpeechCommand>().listen((command) {
    if (command.action == SpeechAction.finish) Isolate.exit();
  });
}

void main() {
  test('a broken engine ends the talk and can be used again', () async {
    final engine = SpeechEngine(folder: () async => '', work: breakAtTheEnd);

    for (int talk = 0; talk < 2; talk++) {
      final session = engine.listen();
      final ending = expectLater(
        session.updates,
        emitsInOrder([emitsError(anything), emitsDone]),
      );
      session.finish();
      await ending;
    }
    await engine.close();
  });

  testWidgets('an engine that says nothing is given up', (tester) async {
    int stuck = 0;
    final sessions = SpeechSessions(onStuck: () => stuck++, onIdle: () {});
    sessions.add(SpeechSession(1, (_) {}));

    await tester.pump(const Duration(minutes: 5));
    expect(stuck, 0);

    sessions.finish(1);
    await tester.pump(const Duration(seconds: 50));
    sessions.take(const SpeechReply(2));
    await tester.pump(const Duration(seconds: 50));
    expect(stuck, 0);

    await tester.pump(const Duration(seconds: 11));
    expect(stuck, 1);
  });
}
