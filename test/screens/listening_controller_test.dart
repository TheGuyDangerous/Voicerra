import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/texts/text_library.dart';

import '../helpers/fake_engine.dart';
import '../helpers/fake_microphone.dart';
import '../helpers/fake_texts.dart';

class SlowMicrophone extends FakeMicrophone {
  final Completer<void> closed = Completer();

  @override
  Future<void> stop() => closed.future;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeEngine engine;
  late FakeTexts texts;
  late SlowMicrophone microphone;
  late ListeningController controller;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    engine = FakeEngine();
    texts = FakeTexts();
    microphone = SlowMicrophone();
    controller = ListeningController(
      engine: engine,
      microphone: microphone,
      library: TextLibrary(texts),
    );
  });

  test('a quick new start does not end the new talk', () async {
    await controller.start();
    engine.finishPiece('The first talk.');
    final firstSession = engine.session;
    await pumpEventQueue();
    final stopped = controller.stop();
    await controller.start();
    engine.finishPiece('The second talk.');
    final last = engine.sent.length;
    microphone.closed.complete();
    await stopped;

    expect(controller.isOn, isTrue);
    expect(engine.sent.skip(last).single, (1, SpeechAction.finish));
    firstSession.take(const SpeechReply(1));
    await pumpEventQueue();
    expect(controller.isOn, isTrue);
    expect(texts.saved, hasLength(2));
  });

  test('a new language goes on in the same text', () async {
    await controller.start();
    engine.finishPiece('One.', second: 60);
    await pumpEventQueue();
    await controller.restart();
    engine.finishPiece('Two.', second: 5);
    await pumpEventQueue();

    final (text, pieces) = texts.saved.values.single;
    expect(pieces.last.end, const Duration(seconds: 65));
    expect(text.length, const Duration(seconds: 65));
  });

  test('an unfinished sentence is saved when listening stops', () async {
    await controller.start();
    engine.write('An unfinished');
    await pumpEventQueue();
    controller.stop().ignore();
    await pumpEventQueue();

    expect(texts.saved.values.single.$1.opening, 'An unfinished');
  });
}
