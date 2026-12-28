import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/screens/home/listening_controller.dart';

import '../helpers/fake_engine.dart';
import '../helpers/fake_microphone.dart';

class SlowMicrophone extends FakeMicrophone {
  final Completer<void> closed = Completer();

  @override
  Future<void> stop() => closed.future;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeEngine engine;
  late SlowMicrophone microphone;
  late ListeningController controller;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    engine = FakeEngine();
    microphone = SlowMicrophone();
    controller = ListeningController(
      engine: engine,
      microphone: microphone,
      onFailed: () {},
    );
  });

  test('a quick new start does not end the new talk', () async {
    await controller.start();
    final stopped = controller.stop();
    await controller.start();
    final last = engine.sent.length;
    microphone.closed.complete();
    await stopped;

    expect(controller.isOn, isTrue);
    expect(engine.sent.skip(last).single.$2, SpeechAction.finish);
    expect(engine.sent.skip(last).single.$1, 1);
  });

  test('an unfinished sentence is saved when listening stops', () async {
    await controller.start();
    engine.write('An unfinished');
    await pumpEventQueue();
    controller.stop().ignore();
    await pumpEventQueue();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('home_transcript'), ['An unfinished']);
  });
}
