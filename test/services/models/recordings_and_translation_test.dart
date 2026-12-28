import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

import '../../helpers/fake_translator.dart';

void endWhenAsked((SendPort, String, String?) setup) {
  final commands = ReceivePort();
  setup.$1.send(commands.sendPort);
  commands.cast<SpeechCommand>().listen((command) {
    if (command.action == SpeechAction.finish) {
      setup.$1.send(SpeechReply(command.session));
    }
    if (command.action == SpeechAction.close) commands.close();
  });
}

void main() {
  test('a translation waits for all recordings and makes room again', () async {
    ModelTurn.instance = ModelTurn();
    final models = <FakeTranslator>[];
    final speech = SpeechEngine(folder: () async => '', run: endWhenAsked);
    final translation = TranslationEngine(
      file: () async => '',
      load: (_) async {
        models.add(FakeTranslator());
        return models.last;
      },
    );
    addTearDown(translation.close);
    addTearDown(speech.close);
    Future<String?> translate(String text) =>
        translation.translate(text, language: 'Hindi', stop: TranslationStop());

    final recording = speech.transcribe('talk.wav');
    final words = translate('One.');
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect((models.length, translation.isWaiting.value), (0, true));

    recording.finish();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final second = speech.transcribe('next.wav');
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(models, isEmpty);
    second.finish();
    expect(await words, 'Hindi: One.');
    expect((models.length, translation.isWaiting.value), (1, false));

    final talk = speech.listen();
    final ending = expectLater(talk.updates, emitsDone);
    final next = translate('Two.');
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect((models.length, models.single.isClosed), (1, true));

    talk.finish();
    await ending;
    expect(await next, 'Hindi: Two.');
    expect(models, hasLength(2));
  });
}
